prompt Creating Mustaqeem Construction ERP extension packages

create or replace package pkg_workflow as
    procedure initialize_workflow (
        p_workflow_code in wf_approval_transactions.workflow_code%type,
        p_entity_name in wf_approval_transactions.entity_name%type,
        p_entity_pk in wf_approval_transactions.entity_pk%type,
        p_company_id in core_companies.company_id%type,
        p_branch_id in core_branches.branch_id%type default null
    );

    procedure approve_step (
        p_approval_txn_id in wf_approval_transactions.approval_txn_id%type,
        p_approver_user_id in sec_users.user_id%type,
        p_decision in wf_approval_transactions.approval_status%type,
        p_note in wf_approval_transactions.approval_note%type default null
    );
end pkg_workflow;
/

create or replace package body pkg_workflow as
    procedure initialize_workflow (
        p_workflow_code in wf_approval_transactions.workflow_code%type,
        p_entity_name in wf_approval_transactions.entity_name%type,
        p_entity_pk in wf_approval_transactions.entity_pk%type,
        p_company_id in core_companies.company_id%type,
        p_branch_id in core_branches.branch_id%type default null
    ) is
    begin
        insert into wf_approval_transactions (
            workflow_code,
            entity_name,
            entity_pk,
            level_no,
            approver_user_id,
            approval_status
        )
        select
            d.workflow_code,
            d.entity_name,
            p_entity_pk,
            d.level_no,
            (
                select min(sur.user_id)
                from sec_user_roles sur
                join sec_roles sr
                  on sr.role_id = sur.role_id
                where sr.role_code = d.role_code
            ) as approver_user_id,
            'PENDING'
        from wf_approval_definitions d
        where d.workflow_code = p_workflow_code
          and d.entity_name = p_entity_name
          and nvl(d.company_id, p_company_id) = p_company_id
          and (d.branch_id is null or d.branch_id = p_branch_id)
          and d.is_active = 'Y'
          and not exists (
                select 1
                from wf_approval_transactions t
                where t.workflow_code = p_workflow_code
                  and t.entity_name = p_entity_name
                  and t.entity_pk = p_entity_pk
                  and t.level_no = d.level_no
          );
    end initialize_workflow;

    procedure approve_step (
        p_approval_txn_id in wf_approval_transactions.approval_txn_id%type,
        p_approver_user_id in sec_users.user_id%type,
        p_decision in wf_approval_transactions.approval_status%type,
        p_note in wf_approval_transactions.approval_note%type default null
    ) is
    begin
        update wf_approval_transactions
           set approval_status = p_decision,
               approval_note = p_note,
               approval_date = current_timestamp
         where approval_txn_id = p_approval_txn_id
           and approver_user_id = p_approver_user_id;
    end approve_step;
end pkg_workflow;
/

create or replace package pkg_leave as
    procedure submit_leave_request (
        p_leave_request_id in hr_leave_requests.leave_request_id%type
    );

    procedure refresh_leave_balance (
        p_employee_id in hr_leave_balances.employee_id%type,
        p_leave_type_code in hr_leave_balances.leave_type_code%type,
        p_balance_as_of in date
    );
end pkg_leave;
/

create or replace package body pkg_leave as
    procedure submit_leave_request (
        p_leave_request_id in hr_leave_requests.leave_request_id%type
    ) is
    begin
        update hr_leave_requests
           set status_code = 'SUBMITTED'
         where leave_request_id = p_leave_request_id
           and status_code = 'DRAFT';
    end submit_leave_request;

    procedure refresh_leave_balance (
        p_employee_id in hr_leave_balances.employee_id%type,
        p_leave_type_code in hr_leave_balances.leave_type_code%type,
        p_balance_as_of in date
    ) is
        l_opening number := 0;
        l_earned number := 0;
        l_used number := 0;
    begin
        begin
            select opening_balance, earned_days
              into l_opening, l_earned
              from hr_leave_balances
             where employee_id = p_employee_id
               and leave_type_code = p_leave_type_code
               and balance_as_of = p_balance_as_of;
        exception
            when no_data_found then
                l_opening := 0;
                l_earned := 0;
        end;

        select nvl(sum(total_days), 0)
          into l_used
          from hr_leave_requests
         where employee_id = p_employee_id
           and leave_type_code = p_leave_type_code
           and status_code = 'APPROVED'
           and end_date <= p_balance_as_of;

        merge into hr_leave_balances d
        using (
            select p_employee_id employee_id,
                   p_leave_type_code leave_type_code,
                   p_balance_as_of balance_as_of
            from dual
        ) s
        on (d.employee_id = s.employee_id and d.leave_type_code = s.leave_type_code and d.balance_as_of = s.balance_as_of)
        when matched then update set
            d.used_days = l_used,
            d.closing_balance = l_opening + l_earned - l_used
        when not matched then insert (
            employee_id, leave_type_code, balance_as_of, opening_balance, earned_days, used_days, closing_balance
        ) values (
            p_employee_id, p_leave_type_code, p_balance_as_of, l_opening, l_earned, l_used, l_opening + l_earned - l_used
        );
    end refresh_leave_balance;
end pkg_leave;
/

create or replace package pkg_procurement as
    procedure create_purchase_order_from_requisition (
        p_requisition_id in pr_requisition_headers.requisition_id%type,
        p_supplier_party_id in core_parties.party_id%type,
        p_po_no in pr_purchase_orders.po_no%type,
        p_po_id out pr_purchase_orders.po_id%type
    );

    procedure post_goods_receipt (
        p_grn_id in pr_goods_receipt_headers.grn_id%type
    );
end pkg_procurement;
/

create or replace package body pkg_procurement as
    procedure create_purchase_order_from_requisition (
        p_requisition_id in pr_requisition_headers.requisition_id%type,
        p_supplier_party_id in core_parties.party_id%type,
        p_po_no in pr_purchase_orders.po_no%type,
        p_po_id out pr_purchase_orders.po_id%type
    ) is
        l_company_id pr_requisition_headers.company_id%type;
        l_branch_id pr_requisition_headers.branch_id%type;
        l_project_id pr_requisition_headers.project_id%type;
        l_line_no number := 0;
    begin
        select company_id, branch_id, project_id
          into l_company_id, l_branch_id, l_project_id
          from pr_requisition_headers
         where requisition_id = p_requisition_id;

        insert into pr_purchase_orders (
            company_id, branch_id, supplier_party_id, po_no, po_date, project_id, status_code, remarks
        ) values (
            l_company_id, l_branch_id, p_supplier_party_id, p_po_no, trunc(sysdate), l_project_id, 'DRAFT', 'Auto-created from requisition'
        )
        returning po_id into p_po_id;

        for r in (
            select *
            from pr_requisition_lines
            where requisition_id = p_requisition_id
            order by line_no
        ) loop
            l_line_no := l_line_no + 1;
            insert into pr_purchase_order_lines (
                po_id, line_no, item_id, item_description, ordered_qty, unit_rate, line_amount, project_id, cost_code_id
            ) values (
                p_po_id,
                l_line_no,
                r.item_id,
                r.item_description,
                r.requested_qty,
                nvl(r.estimated_rate, 0),
                nvl(r.estimated_amount, nvl(r.requested_qty,0) * nvl(r.estimated_rate,0)),
                r.project_id,
                r.cost_code_id
            );
        end loop;
    end create_purchase_order_from_requisition;

    procedure post_goods_receipt (
        p_grn_id in pr_goods_receipt_headers.grn_id%type
    ) is
        l_warehouse_id pr_goods_receipt_headers.warehouse_id%type;
        l_receipt_date pr_goods_receipt_headers.receipt_date%type;
        l_project_id pr_purchase_orders.project_id%type;
        l_grn_no pr_goods_receipt_headers.grn_no%type;
    begin
        select h.warehouse_id, h.receipt_date, p.project_id, h.grn_no
          into l_warehouse_id, l_receipt_date, l_project_id, l_grn_no
          from pr_goods_receipt_headers h
          left join pr_purchase_orders p
            on p.po_id = h.po_id
         where h.grn_id = p_grn_id;

        insert into inv_transactions (
            txn_date, txn_type, warehouse_id, item_id, project_id, cost_code_id, qty, unit_cost, reference_no, remarks
        )
        select
            l_receipt_date,
            'GRN_RECEIPT',
            l_warehouse_id,
            l.item_id,
            l_project_id,
            pol.cost_code_id,
            l.accepted_qty,
            nvl(l.unit_cost, 0),
            h.grn_no,
            'Posted from GRN'
        from pr_goods_receipt_headers h
        join pr_goods_receipt_lines l
          on l.grn_id = h.grn_id
        left join pr_purchase_order_lines pol
          on pol.po_id = h.po_id
         and pol.item_id = l.item_id
        where h.grn_id = p_grn_id
          and not exists (
                select 1
                  from inv_transactions it
                 where it.reference_no = l_grn_no
                   and it.warehouse_id = l_warehouse_id
                   and it.item_id = l.item_id
          );

        update pr_goods_receipt_headers
           set status_code = 'POSTED'
         where grn_id = p_grn_id;
    end post_goods_receipt;
end pkg_procurement;
/

create or replace package pkg_fin_docs as
    procedure post_ap_invoice (
        p_ap_invoice_id in fin_ap_invoices.ap_invoice_id%type,
        p_voucher_no in fin_vouchers.voucher_no%type
    );

    procedure post_ar_invoice (
        p_ar_invoice_id in fin_ar_invoices.ar_invoice_id%type,
        p_voucher_no in fin_vouchers.voucher_no%type
    );
end pkg_fin_docs;
/

create or replace package body pkg_fin_docs as
    procedure post_ap_invoice (
        p_ap_invoice_id in fin_ap_invoices.ap_invoice_id%type,
        p_voucher_no in fin_vouchers.voucher_no%type
    ) is
        l_company_id fin_ap_invoices.company_id%type;
        l_project_id fin_ap_invoices.project_id%type;
        l_supplier_party_id fin_ap_invoices.supplier_party_id%type;
        l_voucher_id fin_vouchers.voucher_id%type;
        l_line_no number := 0;
        l_total number := 0;
        l_existing number := 0;
    begin
        select count(*)
          into l_existing
          from fin_vouchers
         where voucher_no = p_voucher_no;

        if l_existing > 0 then
            update fin_ap_invoices
               set status_code = 'POSTED'
             where ap_invoice_id = p_ap_invoice_id;
            return;
        end if;

        select company_id, project_id, supplier_party_id
          into l_company_id, l_project_id, l_supplier_party_id
          from fin_ap_invoices
         where ap_invoice_id = p_ap_invoice_id;

        insert into fin_vouchers (
            company_id, voucher_no, voucher_date, voucher_type, status_code, narration, project_id, party_id, posted_flag
        )
        values (
            l_company_id, p_voucher_no, trunc(sysdate), 'APINV', 'APPROVED', 'Auto-created from AP invoice', l_project_id, l_supplier_party_id, 'N'
        )
        returning voucher_id into l_voucher_id;

        for r in (
            select *
            from fin_ap_invoice_lines
            where ap_invoice_id = p_ap_invoice_id
            order by line_no
        ) loop
            l_line_no := l_line_no + 1;
            l_total := l_total + nvl(r.line_amount, 0) + nvl(r.tax_amount, 0);
            insert into fin_voucher_lines (
                voucher_id, line_no, account_id, cost_center_id, cost_code_id, project_id, debit_amount, credit_amount, line_description
            ) values (
                l_voucher_id, l_line_no, r.account_id, r.cost_center_id, r.cost_code_id, r.project_id, nvl(r.line_amount, 0) + nvl(r.tax_amount, 0), 0, r.description
            );
        end loop;

        insert into fin_voucher_lines (
            voucher_id, line_no, account_id, project_id, debit_amount, credit_amount, line_description
        )
        values (
            l_voucher_id, l_line_no + 1,
            (select min(account_id) from fin_account_heads where company_id = l_company_id and posting_allowed = 'Y'),
            l_project_id, 0, l_total, 'AP control balancing line'
        );

        pkg_finance.post_voucher(l_voucher_id);

        update fin_ap_invoices
           set status_code = 'POSTED'
         where ap_invoice_id = p_ap_invoice_id;
    end post_ap_invoice;

    procedure post_ar_invoice (
        p_ar_invoice_id in fin_ar_invoices.ar_invoice_id%type,
        p_voucher_no in fin_vouchers.voucher_no%type
    ) is
        l_company_id fin_ar_invoices.company_id%type;
        l_project_id fin_ar_invoices.project_id%type;
        l_customer_party_id fin_ar_invoices.customer_party_id%type;
        l_voucher_id fin_vouchers.voucher_id%type;
        l_line_no number := 0;
        l_total number := 0;
        l_existing number := 0;
    begin
        select count(*)
          into l_existing
          from fin_vouchers
         where voucher_no = p_voucher_no;

        if l_existing > 0 then
            update fin_ar_invoices
               set status_code = 'POSTED'
             where ar_invoice_id = p_ar_invoice_id;
            return;
        end if;

        select company_id, project_id, customer_party_id
          into l_company_id, l_project_id, l_customer_party_id
          from fin_ar_invoices
         where ar_invoice_id = p_ar_invoice_id;

        insert into fin_vouchers (
            company_id, voucher_no, voucher_date, voucher_type, status_code, narration, project_id, party_id, posted_flag
        )
        values (
            l_company_id, p_voucher_no, trunc(sysdate), 'ARINV', 'APPROVED', 'Auto-created from AR invoice', l_project_id, l_customer_party_id, 'N'
        )
        returning voucher_id into l_voucher_id;

        insert into fin_voucher_lines (
            voucher_id, line_no, account_id, project_id, debit_amount, credit_amount, line_description
        )
        values (
            l_voucher_id, 1,
            (select min(account_id) from fin_account_heads where company_id = l_company_id and posting_allowed = 'Y'),
            l_project_id, 0, 0, 'AR control placeholder'
        );

        for r in (
            select *
            from fin_ar_invoice_lines
            where ar_invoice_id = p_ar_invoice_id
            order by line_no
        ) loop
            l_line_no := l_line_no + 1;
            l_total := l_total + nvl(r.line_amount, 0) + nvl(r.tax_amount, 0);
            insert into fin_voucher_lines (
                voucher_id, line_no, account_id, project_id, debit_amount, credit_amount, line_description
            ) values (
                l_voucher_id, l_line_no + 1, r.account_id, l_project_id, 0, nvl(r.line_amount, 0) + nvl(r.tax_amount, 0), r.description
            );
        end loop;

        update fin_voucher_lines
           set debit_amount = l_total
         where voucher_id = l_voucher_id
           and line_no = 1;

        pkg_finance.post_voucher(l_voucher_id);

        update fin_ar_invoices
           set status_code = 'POSTED'
         where ar_invoice_id = p_ar_invoice_id;
    end post_ar_invoice;
end pkg_fin_docs;
/

create or replace package pkg_assets_ext as
    procedure calculate_depreciation_run (
        p_company_id in fa_depreciation_runs.company_id%type,
        p_run_period in date,
        p_depreciation_run_id out fa_depreciation_runs.depreciation_run_id%type
    );
end pkg_assets_ext;
/

create or replace package body pkg_assets_ext as
    procedure calculate_depreciation_run (
        p_company_id in fa_depreciation_runs.company_id%type,
        p_run_period in date,
        p_depreciation_run_id out fa_depreciation_runs.depreciation_run_id%type
    ) is
        l_run_id fa_depreciation_runs.depreciation_run_id%type;
        l_exists number := 0;
    begin
        select count(*)
          into l_exists
          from fa_depreciation_runs
         where company_id = p_company_id
           and run_period = trunc(p_run_period, 'MM');

        if l_exists = 0 then
            insert into fa_depreciation_runs (
                company_id, run_period, status_code
            ) values (
                p_company_id, trunc(p_run_period, 'MM'), 'CALCULATED'
            )
            returning depreciation_run_id into l_run_id;
        else
            select depreciation_run_id
              into l_run_id
              from fa_depreciation_runs
             where company_id = p_company_id
               and run_period = trunc(p_run_period, 'MM');

            delete from fa_depreciation_lines
             where depreciation_run_id = l_run_id;

            update fa_depreciation_runs
               set status_code = 'CALCULATED'
             where depreciation_run_id = l_run_id;
        end if;

        insert into fa_depreciation_lines (
            depreciation_run_id, asset_id, opening_net_book_value, depreciation_amount, closing_net_book_value, project_id
        )
        select
            l_run_id,
            a.asset_id,
            a.acquisition_cost,
            round(
                case
                    when nvl(a.useful_life_months, 0) > 0 then a.acquisition_cost / a.useful_life_months
                    else 0
                end, 2
            ) as depreciation_amount,
            a.acquisition_cost - round(
                case
                    when nvl(a.useful_life_months, 0) > 0 then a.acquisition_cost / a.useful_life_months
                    else 0
                end, 2
            ) as closing_net_book_value,
            a.project_id
        from fa_assets a
        join pm_projects p
          on p.project_id = a.project_id
        where p.company_id = p_company_id
          and a.status_code = 'ACTIVE';

        p_depreciation_run_id := l_run_id;
    end calculate_depreciation_run;
end pkg_assets_ext;
/
