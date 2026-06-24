prompt Loading Mustaqeem Construction ERP extension sample data

merge into wf_approval_definitions d
using (
    select 'LEAVE_REQ' workflow_code, 'HR_LEAVE_REQUESTS' entity_name, c.company_id, b.branch_id, 1 level_no, 'HR_MANAGER' role_code, 'Y' is_active
    from core_companies c
    left join core_branches b on b.company_id = c.company_id and b.branch_code = 'RUH'
    where c.company_code = 'MUSTAQEEM'
    union all
    select 'PR_REQ', 'PR_REQUISITION_HEADERS', c.company_id, b.branch_id, 1, 'PROJECT_MANAGER', 'Y'
    from core_companies c
    left join core_branches b on b.company_id = c.company_id and b.branch_code = 'RUH'
    where c.company_code = 'MUSTAQEEM'
) s
on (d.workflow_code = s.workflow_code and d.entity_name = s.entity_name and nvl(d.company_id,-1)=nvl(s.company_id,-1) and nvl(d.branch_id,-1)=nvl(s.branch_id,-1) and d.level_no = s.level_no)
when matched then update set d.role_code = s.role_code, d.is_active = s.is_active
when not matched then insert (
    workflow_code, entity_name, company_id, branch_id, level_no, role_code, is_active
) values (
    s.workflow_code, s.entity_name, s.company_id, s.branch_id, s.level_no, s.role_code, s.is_active
);

merge into hr_leave_balances d
using (
    select e.employee_id, 'ANNUAL' leave_type_code, date '2026-01-01' balance_as_of, 21 opening_balance, 0 earned_days, 0 used_days, 21 closing_balance
    from hr_employees e
    where e.employee_code in ('EMP-001','EMP-002','EMP-003')
) s
on (d.employee_id = s.employee_id and d.leave_type_code = s.leave_type_code and d.balance_as_of = s.balance_as_of)
when matched then update set
    d.opening_balance = s.opening_balance,
    d.earned_days = s.earned_days,
    d.used_days = s.used_days,
    d.closing_balance = s.closing_balance
when not matched then insert (
    employee_id, leave_type_code, balance_as_of, opening_balance, earned_days, used_days, closing_balance
) values (
    s.employee_id, s.leave_type_code, s.balance_as_of, s.opening_balance, s.earned_days, s.used_days, s.closing_balance
);

merge into hr_leave_requests d
using (
    select e.employee_id, 'ANNUAL' leave_type_code, date '2026-06-24' request_date, date '2026-07-10' start_date, date '2026-07-14' end_date, 5 total_days, ce.employee_id covering_employee_id, 'Annual leave request for family travel' remarks, 'APPROVED' status_code
    from hr_employees e
    left join hr_employees ce on ce.employee_code = 'EMP-002'
    where e.employee_code = 'EMP-001'
) s
on (d.employee_id = s.employee_id and d.request_date = s.request_date and d.start_date = s.start_date)
when matched then update set
    d.leave_type_code = s.leave_type_code,
    d.end_date = s.end_date,
    d.total_days = s.total_days,
    d.covering_employee_id = s.covering_employee_id,
    d.remarks = s.remarks,
    d.status_code = s.status_code
when not matched then insert (
    employee_id, leave_type_code, request_date, start_date, end_date, total_days, covering_employee_id, remarks, status_code
) values (
    s.employee_id, s.leave_type_code, s.request_date, s.start_date, s.end_date, s.total_days, s.covering_employee_id, s.remarks, s.status_code
);

begin
    for r in (
        select leave_request_id, employee_id, leave_type_code, end_date
        from hr_leave_requests
        where status_code = 'APPROVED'
    ) loop
        pkg_leave.refresh_leave_balance(r.employee_id, r.leave_type_code, r.end_date);
    end loop;
end;
/

merge into pr_requisition_headers d
using (
    select c.company_id, b.branch_id, p.project_id, 'PR-2026-0001' requisition_no, date '2026-06-24' requisition_date, date '2026-06-27' required_by_date, u.user_id requester_user_id, dept.department_id, 'URGENT' priority_code, 'APPROVED' status_code, 'Urgent material for footing concrete' remarks
    from core_companies c
    join core_branches b on b.company_id = c.company_id and b.branch_code = 'RUH'
    join pm_projects p on p.project_code = 'CP-001'
    join sec_users u on u.username = 'javed.site'
    join core_departments dept on dept.company_id = c.company_id and dept.department_code = 'OPS'
    where c.company_code = 'MUSTAQEEM'
) s
on (d.requisition_no = s.requisition_no)
when matched then update set
    d.company_id = s.company_id,
    d.branch_id = s.branch_id,
    d.project_id = s.project_id,
    d.requisition_date = s.requisition_date,
    d.required_by_date = s.required_by_date,
    d.requester_user_id = s.requester_user_id,
    d.department_id = s.department_id,
    d.priority_code = s.priority_code,
    d.status_code = s.status_code,
    d.remarks = s.remarks
when not matched then insert (
    company_id, branch_id, project_id, requisition_no, requisition_date, required_by_date, requester_user_id, department_id, priority_code, status_code, remarks
) values (
    s.company_id, s.branch_id, s.project_id, s.requisition_no, s.requisition_date, s.required_by_date, s.requester_user_id, s.department_id, s.priority_code, s.status_code, s.remarks
);

merge into pr_requisition_lines d
using (
    select h.requisition_id, 1 line_no, i.item_id, 'Portland Cement for footing work' item_description, 'BAG' uom_code, 200 requested_qty, 18 estimated_rate, 3600 estimated_amount, h.project_id, cc.cost_code_id, 'Concrete pour requirement' remarks
    from pr_requisition_headers h
    join inv_items i on i.item_code = 'ITEM-CEM'
    join core_cost_codes cc on cc.cost_code = 'MAT-001'
    where h.requisition_no = 'PR-2026-0001'
    union all
    select h.requisition_id, 2, i.item_id, 'Steel Rebar 16mm', 'TON', 12 requested_qty, 2550 estimated_rate, 30600 estimated_amount, h.project_id, cc.cost_code_id, 'Foundation steel requirement'
    from pr_requisition_headers h
    join inv_items i on i.item_code = 'ITEM-REB'
    join core_cost_codes cc on cc.cost_code = 'MAT-002'
    where h.requisition_no = 'PR-2026-0001'
) s
on (d.requisition_id = s.requisition_id and d.line_no = s.line_no)
when matched then update set
    d.item_id = s.item_id,
    d.item_description = s.item_description,
    d.uom_code = s.uom_code,
    d.requested_qty = s.requested_qty,
    d.estimated_rate = s.estimated_rate,
    d.estimated_amount = s.estimated_amount,
    d.project_id = s.project_id,
    d.cost_code_id = s.cost_code_id,
    d.remarks = s.remarks
when not matched then insert (
    requisition_id, line_no, item_id, item_description, uom_code, requested_qty, estimated_rate, estimated_amount, project_id, cost_code_id, remarks
) values (
    s.requisition_id, s.line_no, s.item_id, s.item_description, s.uom_code, s.requested_qty, s.estimated_rate, s.estimated_amount, s.project_id, s.cost_code_id, s.remarks
);

declare
    l_po_id pr_purchase_orders.po_id%type;
    l_requisition_id pr_requisition_headers.requisition_id%type;
    l_supplier_party_id core_parties.party_id%type;
begin
    begin
        select po_id into l_po_id from pr_purchase_orders where po_no = 'PO-2026-0001';
    exception
        when no_data_found then
            select requisition_id
              into l_requisition_id
              from pr_requisition_headers
             where requisition_no = 'PR-2026-0001';

            select party_id
              into l_supplier_party_id
              from core_parties
             where party_code = 'VEND-BM'
               and party_type = 'VENDOR';

            pkg_procurement.create_purchase_order_from_requisition(
                p_requisition_id => l_requisition_id,
                p_supplier_party_id => l_supplier_party_id,
                p_po_no => 'PO-2026-0001',
                p_po_id => l_po_id
            );
    end;
end;
/

merge into pr_goods_receipt_headers d
using (
    select c.company_id, w.warehouse_id, v.party_id supplier_party_id, p.po_id, 'GRN-2026-0001' grn_no, date '2026-06-25' receipt_date, 'SUP-INV-001' invoice_reference, 'APPROVED' status_code
    from core_companies c
    join inv_warehouses w on w.warehouse_code = 'MAIN'
    join core_parties v on v.party_code = 'VEND-BM' and v.party_type = 'VENDOR'
    join pr_purchase_orders p on p.po_no = 'PO-2026-0001'
    where c.company_code = 'MUSTAQEEM'
) s
on (d.grn_no = s.grn_no)
when matched then update set
    d.company_id = s.company_id,
    d.warehouse_id = s.warehouse_id,
    d.supplier_party_id = s.supplier_party_id,
    d.po_id = s.po_id,
    d.receipt_date = s.receipt_date,
    d.invoice_reference = s.invoice_reference,
    d.status_code = s.status_code
when not matched then insert (
    company_id, warehouse_id, supplier_party_id, po_id, grn_no, receipt_date, invoice_reference, status_code
) values (
    s.company_id, s.warehouse_id, s.supplier_party_id, s.po_id, s.grn_no, s.receipt_date, s.invoice_reference, s.status_code
);

merge into pr_goods_receipt_lines d
using (
    select h.grn_id, 1 line_no, i.item_id, 200 ordered_qty, 200 received_qty, 200 accepted_qty, 0 rejected_qty, 'BATCH-CEM-01' batch_no, cast(null as varchar2(100)) serial_no, 18 unit_cost
    from pr_goods_receipt_headers h
    join inv_items i on i.item_code = 'ITEM-CEM'
    where h.grn_no = 'GRN-2026-0001'
    union all
    select h.grn_id, 2, i.item_id, 12, 12, 12, 0, 'BATCH-REB-01', null, 2550
    from pr_goods_receipt_headers h
    join inv_items i on i.item_code = 'ITEM-REB'
    where h.grn_no = 'GRN-2026-0001'
) s
on (d.grn_id = s.grn_id and d.line_no = s.line_no)
when matched then update set
    d.item_id = s.item_id,
    d.ordered_qty = s.ordered_qty,
    d.received_qty = s.received_qty,
    d.accepted_qty = s.accepted_qty,
    d.rejected_qty = s.rejected_qty,
    d.batch_no = s.batch_no,
    d.serial_no = s.serial_no,
    d.unit_cost = s.unit_cost
when not matched then insert (
    grn_id, line_no, item_id, ordered_qty, received_qty, accepted_qty, rejected_qty, batch_no, serial_no, unit_cost
) values (
    s.grn_id, s.line_no, s.item_id, s.ordered_qty, s.received_qty, s.accepted_qty, s.rejected_qty, s.batch_no, s.serial_no, s.unit_cost
);

declare
    l_grn_id pr_goods_receipt_headers.grn_id%type;
begin
    select grn_id
      into l_grn_id
      from pr_goods_receipt_headers
     where grn_no = 'GRN-2026-0001';

    pkg_procurement.post_goods_receipt(
        p_grn_id => l_grn_id
    );
end;
/

merge into fin_ap_invoices d
using (
    select c.company_id, v.party_id supplier_party_id, 'AP-2026-0001' invoice_no, date '2026-06-25' invoice_date, date '2026-07-25' due_date, p.project_id, '30 DAYS' payment_terms, 'SAR' currency_code, 1 exchange_rate, 'APPROVED' status_code, 'Vendor invoice for footing materials' remarks
    from core_companies c
    join core_parties v on v.party_code = 'VEND-BM' and v.party_type = 'VENDOR'
    join pm_projects p on p.project_code = 'CP-001'
    where c.company_code = 'MUSTAQEEM'
) s
on ((d.supplier_party_id = s.supplier_party_id) and d.invoice_no = s.invoice_no)
when matched then update set
    d.company_id = s.company_id,
    d.invoice_date = s.invoice_date,
    d.due_date = s.due_date,
    d.project_id = s.project_id,
    d.payment_terms = s.payment_terms,
    d.currency_code = s.currency_code,
    d.exchange_rate = s.exchange_rate,
    d.status_code = s.status_code,
    d.remarks = s.remarks
when not matched then insert (
    company_id, supplier_party_id, invoice_no, invoice_date, due_date, project_id, payment_terms, currency_code, exchange_rate, status_code, remarks
) values (
    s.company_id, s.supplier_party_id, s.invoice_no, s.invoice_date, s.due_date, s.project_id, s.payment_terms, s.currency_code, s.exchange_rate, s.status_code, s.remarks
);

merge into fin_ap_invoice_lines d
using (
    select h.ap_invoice_id, 1 line_no, a.account_id, h.project_id, cc.cost_center_id, ccode.cost_code_id, 'Cement supply invoice' description, 200 qty, 18 unit_rate, 3600 line_amount, 0 tax_amount
    from fin_ap_invoices h
    join fin_account_heads a on a.account_code = '511010'
    join core_cost_centers cc on cc.cost_center_code = 'PRJ-RUH'
    join core_cost_codes ccode on ccode.cost_code = 'MAT-001'
    where h.invoice_no = 'AP-2026-0001'
) s
on (d.ap_invoice_id = s.ap_invoice_id and d.line_no = s.line_no)
when matched then update set
    d.account_id = s.account_id,
    d.project_id = s.project_id,
    d.cost_center_id = s.cost_center_id,
    d.cost_code_id = s.cost_code_id,
    d.description = s.description,
    d.qty = s.qty,
    d.unit_rate = s.unit_rate,
    d.line_amount = s.line_amount,
    d.tax_amount = s.tax_amount
when not matched then insert (
    ap_invoice_id, line_no, account_id, project_id, cost_center_id, cost_code_id, description, qty, unit_rate, line_amount, tax_amount
) values (
    s.ap_invoice_id, s.line_no, s.account_id, s.project_id, s.cost_center_id, s.cost_code_id, s.description, s.qty, s.unit_rate, s.line_amount, s.tax_amount
);

declare
    l_ap_invoice_id fin_ap_invoices.ap_invoice_id%type;
begin
    select ap_invoice_id
      into l_ap_invoice_id
      from fin_ap_invoices
     where invoice_no = 'AP-2026-0001';

    pkg_fin_docs.post_ap_invoice(
        p_ap_invoice_id => l_ap_invoice_id,
        p_voucher_no => 'JV-AP-2026-0001'
    );
end;
/

merge into fin_ar_invoices d
using (
    select c.company_id, cust.party_id customer_party_id, 'AR-2026-0001' invoice_no, date '2026-06-26' invoice_date, date '2026-07-26' due_date, p.project_id, 'PROGRESS' billing_basis, 'SAR' currency_code, 'APPROVED' status_code, 'Progress billing certificate 01' remarks
    from core_companies c
    join core_parties cust on cust.party_code = 'CUST-RED' and cust.party_type = 'CUSTOMER'
    join pm_projects p on p.project_code = 'CP-001'
    where c.company_code = 'MUSTAQEEM'
) s
on ((d.customer_party_id = s.customer_party_id) and d.invoice_no = s.invoice_no)
when matched then update set
    d.company_id = s.company_id,
    d.invoice_date = s.invoice_date,
    d.due_date = s.due_date,
    d.project_id = s.project_id,
    d.billing_basis = s.billing_basis,
    d.currency_code = s.currency_code,
    d.status_code = s.status_code,
    d.remarks = s.remarks
when not matched then insert (
    company_id, customer_party_id, invoice_no, invoice_date, due_date, project_id, billing_basis, currency_code, status_code, remarks
) values (
    s.company_id, s.customer_party_id, s.invoice_no, s.invoice_date, s.due_date, s.project_id, s.billing_basis, s.currency_code, s.status_code, s.remarks
);

merge into fin_ar_invoice_lines d
using (
    select h.ar_invoice_id, 1 line_no, a.account_id, 'Progress billing - Package 01' description, 1 qty, 2500000 unit_rate, 2500000 line_amount, 0 tax_amount
    from fin_ar_invoices h
    join fin_account_heads a on a.account_code = '401010'
    where h.invoice_no = 'AR-2026-0001'
) s
on (d.ar_invoice_id = s.ar_invoice_id and d.line_no = s.line_no)
when matched then update set
    d.account_id = s.account_id,
    d.description = s.description,
    d.qty = s.qty,
    d.unit_rate = s.unit_rate,
    d.line_amount = s.line_amount,
    d.tax_amount = s.tax_amount
when not matched then insert (
    ar_invoice_id, line_no, account_id, description, qty, unit_rate, line_amount, tax_amount
) values (
    s.ar_invoice_id, s.line_no, s.account_id, s.description, s.qty, s.unit_rate, s.line_amount, s.tax_amount
);

declare
    l_ar_invoice_id fin_ar_invoices.ar_invoice_id%type;
begin
    select ar_invoice_id
      into l_ar_invoice_id
      from fin_ar_invoices
     where invoice_no = 'AR-2026-0001';

    pkg_fin_docs.post_ar_invoice(
        p_ar_invoice_id => l_ar_invoice_id,
        p_voucher_no => 'JV-AR-2026-0001'
    );
end;
/

merge into fa_assets d
using (
    select 'AST-001' asset_code, 'Tower Light Unit' asset_name, 'Equipment' asset_category, 'Plant' asset_class, date '2026-01-10' purchase_date, date '2026-01-15' in_service_date, 24000 acquisition_cost, 2000 residual_value, 48 useful_life_months, 'STRAIGHT_LINE' depreciation_method, p.project_id, e.employee_id custodian_employee_id, 'Riyadh Yard' location_desc, 'ACTIVE' status_code
    from pm_projects p
    join hr_employees e on e.employee_code = 'EMP-002'
    where p.project_code = 'CP-001'
) s
on (d.asset_code = s.asset_code)
when matched then update set
    d.asset_name = s.asset_name,
    d.asset_category = s.asset_category,
    d.asset_class = s.asset_class,
    d.purchase_date = s.purchase_date,
    d.in_service_date = s.in_service_date,
    d.acquisition_cost = s.acquisition_cost,
    d.residual_value = s.residual_value,
    d.useful_life_months = s.useful_life_months,
    d.depreciation_method = s.depreciation_method,
    d.project_id = s.project_id,
    d.custodian_employee_id = s.custodian_employee_id,
    d.location_desc = s.location_desc,
    d.status_code = s.status_code
when not matched then insert (
    asset_code, asset_name, asset_category, asset_class, purchase_date, in_service_date, acquisition_cost, residual_value, useful_life_months, depreciation_method, project_id, custodian_employee_id, location_desc, status_code
) values (
    s.asset_code, s.asset_name, s.asset_category, s.asset_class, s.purchase_date, s.in_service_date, s.acquisition_cost, s.residual_value, s.useful_life_months, s.depreciation_method, s.project_id, s.custodian_employee_id, s.location_desc, s.status_code
);

declare
    l_run_id fa_depreciation_runs.depreciation_run_id%type;
    l_company_id core_companies.company_id%type;
begin
    select company_id
      into l_company_id
      from core_companies
     where company_code = 'MUSTAQEEM';

    pkg_assets_ext.calculate_depreciation_run(
        p_company_id => l_company_id,
        p_run_period => date '2026-06-01',
        p_depreciation_run_id => l_run_id
    );
end;
/

declare
    l_leave_request_id hr_leave_requests.leave_request_id%type;
    l_requisition_id pr_requisition_headers.requisition_id%type;
    l_company_id core_companies.company_id%type;
    l_branch_id core_branches.branch_id%type;
begin
    select leave_request_id
      into l_leave_request_id
      from hr_leave_requests
     where rownum = 1;

    select requisition_id
      into l_requisition_id
      from pr_requisition_headers
     where requisition_no = 'PR-2026-0001';

    select company_id
      into l_company_id
      from core_companies
     where company_code = 'MUSTAQEEM';

    select branch_id
      into l_branch_id
      from core_branches
     where branch_code = 'RUH'
       and rownum = 1;

    pkg_workflow.initialize_workflow(
        p_workflow_code => 'LEAVE_REQ',
        p_entity_name => 'HR_LEAVE_REQUESTS',
        p_entity_pk => to_char(l_leave_request_id),
        p_company_id => l_company_id,
        p_branch_id => l_branch_id
    );

    pkg_workflow.initialize_workflow(
        p_workflow_code => 'PR_REQ',
        p_entity_name => 'PR_REQUISITION_HEADERS',
        p_entity_pk => to_char(l_requisition_id),
        p_company_id => l_company_id,
        p_branch_id => l_branch_id
    );
end;
/

commit;
