prompt Creating utility and posting packages

create or replace package pkg_finance as
    procedure post_voucher (
        p_voucher_id in fin_vouchers.voucher_id%type
    );

    procedure auto_reconcile_bank_statement (
        p_bank_account_id in fin_bank_accounts.bank_account_id%type
    );
end pkg_finance;
/

create or replace package body pkg_finance as
    procedure post_voucher (
        p_voucher_id in fin_vouchers.voucher_id%type
    ) is
        l_debit number := 0;
        l_credit number := 0;
    begin
        select nvl(sum(debit_amount), 0), nvl(sum(credit_amount), 0)
          into l_debit, l_credit
          from fin_voucher_lines
         where voucher_id = p_voucher_id;

        if l_debit != l_credit then
            raise_application_error(-20001, 'Voucher is not balanced.');
        end if;

        update fin_vouchers
           set posted_flag = 'Y',
               status_code = 'POSTED'
         where voucher_id = p_voucher_id;
    end post_voucher;

    procedure auto_reconcile_bank_statement (
        p_bank_account_id in fin_bank_accounts.bank_account_id%type
    ) is
    begin
        update fin_bank_statements
           set reconciliation_status = 'REVIEW'
         where bank_account_id = p_bank_account_id
           and reconciliation_status = 'UNMATCHED';
    end auto_reconcile_bank_statement;
end pkg_finance;
/

create or replace package pkg_projects as
    procedure create_project_budget_revision (
        p_budget_id in pm_project_budgets.budget_id%type,
        p_new_budget_id out pm_project_budgets.budget_id%type
    );

    procedure convert_opportunity_to_tender (
        p_opportunity_id in pm_marketing_opportunities.opportunity_id%type,
        p_tender_no in pm_tenders.tender_no%type,
        p_company_id in pm_tenders.company_id%type,
        p_branch_id in pm_tenders.branch_id%type,
        p_tender_id out pm_tenders.tender_id%type
    );

    procedure refresh_site_task_progress (
        p_site_task_id in pm_site_tasks.site_task_id%type
    );

    procedure calculate_tender_scenarios (
        p_tender_id in pm_tenders.tender_id%type,
        p_overhead_percent in number default 0,
        p_risk_percent in number default 0,
        p_markup_percent in number default 0
    );

    procedure convert_won_tender_to_project (
        p_tender_id in pm_tenders.tender_id%type,
        p_project_code in pm_projects.project_code%type,
        p_project_name in pm_projects.project_name%type,
        p_branch_id in pm_projects.branch_id%type,
        p_project_id out pm_projects.project_id%type
    );
end pkg_projects;
/

create or replace package body pkg_projects as
    procedure create_project_budget_revision (
        p_budget_id in pm_project_budgets.budget_id%type,
        p_new_budget_id out pm_project_budgets.budget_id%type
    ) is
        l_project_id pm_project_budgets.project_id%type;
        l_revision_no pm_project_budgets.revision_no%type;
    begin
        select project_id, revision_no
          into l_project_id, l_revision_no
          from pm_project_budgets
         where budget_id = p_budget_id;

        insert into pm_project_budgets (
            project_id,
            revision_no,
            budget_date,
            status_code,
            remarks
        ) values (
            l_project_id,
            l_revision_no + 1,
            trunc(sysdate),
            'DRAFT',
            'Auto-created revision'
        )
        returning budget_id into p_new_budget_id;

        insert into pm_project_budget_lines (
            budget_id,
            cost_code_id,
            activity_id,
            budget_amount,
            budget_qty,
            budget_rate,
            line_type
        )
        select
            p_new_budget_id,
            cost_code_id,
            activity_id,
            budget_amount,
            budget_qty,
            budget_rate,
            line_type
        from pm_project_budget_lines
        where budget_id = p_budget_id;
    end create_project_budget_revision;

    procedure convert_opportunity_to_tender (
        p_opportunity_id in pm_marketing_opportunities.opportunity_id%type,
        p_tender_no in pm_tenders.tender_no%type,
        p_company_id in pm_tenders.company_id%type,
        p_branch_id in pm_tenders.branch_id%type,
        p_tender_id out pm_tenders.tender_id%type
    ) is
        l_existing_count number := 0;
    begin
        select count(*)
          into l_existing_count
          from pm_tenders
         where opportunity_id = p_opportunity_id
           and status_code not in ('CANCELLED');

        if l_existing_count > 0 then
            raise_application_error(-20011, 'Opportunity is already linked to an active tender.');
        end if;

        insert into pm_tenders (
            company_id,
            branch_id,
            opportunity_id,
            tender_no,
            tender_received_date,
            status_code
        ) values (
            p_company_id,
            p_branch_id,
            p_opportunity_id,
            p_tender_no,
            trunc(sysdate),
            'DRAFT'
        )
        returning tender_id into p_tender_id;

        update pm_marketing_opportunities
           set status_code = 'MOVED_TO_TENDERING'
         where opportunity_id = p_opportunity_id;
    end convert_opportunity_to_tender;

    procedure refresh_site_task_progress (
        p_site_task_id in pm_site_tasks.site_task_id%type
    ) is
        l_progress_percent pm_site_tasks.progress_percent%type := 0;
        l_last_progress_date date;
    begin
        select nvl(max(progress_percent), 0),
               max(progress_date)
          into l_progress_percent,
               l_last_progress_date
          from pm_site_task_updates
         where site_task_id = p_site_task_id;

        update pm_site_tasks
           set progress_percent = l_progress_percent,
               status_code = case
                                when l_progress_percent >= 100 then 'COMPLETED'
                                when l_progress_percent > 0 then 'IN_PROGRESS'
                                else status_code
                             end
         where site_task_id = p_site_task_id;
    end refresh_site_task_progress;

    procedure calculate_tender_scenarios (
        p_tender_id in pm_tenders.tender_id%type,
        p_overhead_percent in number default 0,
        p_risk_percent in number default 0,
        p_markup_percent in number default 0
    ) is
        l_selling_amount number := 0;
        l_good_cost number := 0;
        l_middle_cost number := 0;
        l_bad_cost number := 0;

        procedure upsert_analysis (
            p_scenario_code in pm_tender_profit_analysis.scenario_code%type,
            p_direct_cost in number
        ) is
            l_indirect_cost number := 0;
            l_overhead number := 0;
            l_risk number := 0;
            l_submission_value number := 0;
            l_gross_profit number := 0;
            l_gross_profit_pct number := 0;
        begin
            l_indirect_cost := 0;
            l_overhead := round(p_direct_cost * nvl(p_overhead_percent, 0) / 100, 2);
            l_risk := round(p_direct_cost * nvl(p_risk_percent, 0) / 100, 2);
            l_submission_value := round(l_selling_amount * (1 + nvl(p_markup_percent, 0) / 100), 2);
            l_gross_profit := l_submission_value - (p_direct_cost + l_indirect_cost + l_overhead + l_risk);

            if l_submission_value = 0 then
                l_gross_profit_pct := 0;
            else
                l_gross_profit_pct := round((l_gross_profit / l_submission_value) * 100, 4);
            end if;

            merge into pm_tender_profit_analysis a
            using (
                select
                    p_tender_id as tender_id,
                    p_scenario_code as scenario_code
                from dual
            ) s
               on (a.tender_id = s.tender_id and a.scenario_code = s.scenario_code)
            when matched then update set
                direct_cost = p_direct_cost,
                indirect_cost = l_indirect_cost,
                overhead_allocation = l_overhead,
                risk_allowance = l_risk,
                markup_percent = nvl(p_markup_percent, 0),
                tender_submission_value = l_submission_value,
                expected_gross_profit = l_gross_profit,
                expected_gross_profit_percent = l_gross_profit_pct,
                break_even_value = p_direct_cost + l_indirect_cost + l_overhead + l_risk
            when not matched then insert (
                tender_id,
                scenario_code,
                direct_cost,
                indirect_cost,
                overhead_allocation,
                risk_allowance,
                markup_percent,
                tender_submission_value,
                expected_gross_profit,
                expected_gross_profit_percent,
                break_even_value
            ) values (
                p_tender_id,
                p_scenario_code,
                p_direct_cost,
                l_indirect_cost,
                l_overhead,
                l_risk,
                nvl(p_markup_percent, 0),
                l_submission_value,
                l_gross_profit,
                l_gross_profit_pct,
                p_direct_cost + l_indirect_cost + l_overhead + l_risk
            );
        end upsert_analysis;
    begin
        select
            nvl(sum(nvl(selling_amount, 0)), 0),
            nvl(sum(nvl(good_cost_amount, 0)), 0),
            nvl(sum(nvl(middle_cost_amount, 0)), 0),
            nvl(sum(nvl(bad_cost_amount, 0)), 0)
          into
            l_selling_amount,
            l_good_cost,
            l_middle_cost,
            l_bad_cost
          from pm_tender_cost_lines
         where tender_id = p_tender_id;

        upsert_analysis('GOOD', l_good_cost);
        upsert_analysis('MIDDLE', l_middle_cost);
        upsert_analysis('BAD', l_bad_cost);
    end calculate_tender_scenarios;

    procedure convert_won_tender_to_project (
        p_tender_id in pm_tenders.tender_id%type,
        p_project_code in pm_projects.project_code%type,
        p_project_name in pm_projects.project_name%type,
        p_branch_id in pm_projects.branch_id%type,
        p_project_id out pm_projects.project_id%type
    ) is
        l_company_id pm_tenders.company_id%type;
        l_opportunity_id pm_tenders.opportunity_id%type;
        l_project_type pm_marketing_opportunities.project_type%type;
        l_client_party_id pm_marketing_opportunities.client_party_id%type;
        l_consultant_party_id pm_marketing_opportunities.consultant_party_id%type;
        l_city pm_marketing_opportunities.city%type;
        l_submission_value pm_tender_submissions.submitted_value%type;
        l_won_status pm_tenders.status_code%type;
    begin
        select
            t.company_id,
            t.opportunity_id,
            t.status_code,
            o.project_type,
            o.client_party_id,
            o.consultant_party_id,
            o.city
          into
            l_company_id,
            l_opportunity_id,
            l_won_status,
            l_project_type,
            l_client_party_id,
            l_consultant_party_id,
            l_city
          from pm_tenders t
          join pm_marketing_opportunities o
            on o.opportunity_id = t.opportunity_id
         where t.tender_id = p_tender_id;

        if l_won_status != 'WON' then
            raise_application_error(-20021, 'Tender must be in WON status before project conversion.');
        end if;

        select nvl(max(submitted_value), 0)
          into l_submission_value
          from pm_tender_submissions
         where tender_id = p_tender_id
           and submission_status in ('SUBMITTED','ACCEPTED');

        insert into pm_projects (
            company_id,
            branch_id,
            project_code,
            project_name,
            project_type,
            client_party_id,
            consultant_party_id,
            start_date,
            contract_value,
            city,
            status_code
        ) values (
            l_company_id,
            p_branch_id,
            p_project_code,
            p_project_name,
            l_project_type,
            l_client_party_id,
            l_consultant_party_id,
            trunc(sysdate),
            l_submission_value,
            l_city,
            'DRAFT'
        )
        returning project_id into p_project_id;

        update pm_marketing_opportunities
           set status_code = 'WON'
         where opportunity_id = l_opportunity_id;
    end convert_won_tender_to_project;
end pkg_projects;
/

create or replace package pkg_hr as
    procedure create_payroll_from_attendance (
        p_company_id in core_companies.company_id%type,
        p_payroll_month in date
    );
end pkg_hr;
/

create or replace package body pkg_hr as
    procedure create_payroll_from_attendance (
        p_company_id in core_companies.company_id%type,
        p_payroll_month in date
    ) is
        l_payroll_run_id hr_payroll_runs.payroll_run_id%type;
    begin
        insert into hr_payroll_runs (
            company_id,
            payroll_month,
            run_type,
            status_code,
            posted_flag
        ) values (
            p_company_id,
            trunc(p_payroll_month, 'MM'),
            'REGULAR',
            'DRAFT',
            'N'
        )
        returning payroll_run_id into l_payroll_run_id;

        insert into hr_payroll_lines (
            payroll_run_id,
            employee_id,
            project_id,
            basic_amount,
            allowance_amount,
            overtime_amount,
            deduction_amount,
            net_amount
        )
        select
            l_payroll_run_id,
            e.employee_id,
            nvl(a.project_id, e.default_project_id),
            e.basic_salary,
            e.housing_allowance + e.transport_allowance + e.other_allowance,
            sum(a.overtime_hours) * 0,
            0,
            e.basic_salary + e.housing_allowance + e.transport_allowance + e.other_allowance
        from hr_employees e
        left join hr_attendance a
          on a.employee_id = e.employee_id
         and trunc(a.attendance_date, 'MM') = trunc(p_payroll_month, 'MM')
        where e.status_code = 'ACTIVE'
        group by
            e.employee_id,
            nvl(a.project_id, e.default_project_id),
            e.basic_salary,
            e.housing_allowance,
            e.transport_allowance,
            e.other_allowance;
    end create_payroll_from_attendance;
end pkg_hr;
/
