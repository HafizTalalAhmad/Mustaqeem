prompt Loading Mustaqeem Construction ERP sample data

merge into sec_roles d
using (
    select 'ERP_SUPER_ADMIN' role_code, 'ERP Super Admin' role_name from dual union all
    select 'PROJECT_MANAGER', 'Project Manager' from dual union all
    select 'PROJECT_CONTROLLER', 'Project Controller' from dual union all
    select 'SITE_ENGINEER', 'Site Engineer' from dual union all
    select 'HR_MANAGER', 'HR Manager' from dual union all
    select 'FINANCE_MANAGER', 'Finance Manager' from dual union all
    select 'MARKETING_EXEC', 'Marketing Executive' from dual union all
    select 'TENDER_COORDINATOR', 'Tender Coordinator' from dual
) s
on (d.role_code = s.role_code)
when matched then update set d.role_name = s.role_name
when not matched then insert (role_code, role_name) values (s.role_code, s.role_name);

merge into sec_users d
using (
    select 'admin' username, 'System Administrator' full_name, 'admin@mustaqeem.local' email, '0500000001' mobile_no from dual union all
    select 'tariq.pm', 'Tariq Hussain', 'tariq.pm@mustaqeem.local', '0500000002' from dual union all
    select 'arif.pc', 'Arif Mehmood', 'arif.pc@mustaqeem.local', '0500000003' from dual union all
    select 'javed.site', 'Javed Iqbal', 'javed.site@mustaqeem.local', '0500000004' from dual union all
    select 'sameer.mkt', 'Sameer Khan', 'sameer.mkt@mustaqeem.local', '0500000005' from dual union all
    select 'khalid.tdr', 'Khalid Raza', 'khalid.tdr@mustaqeem.local', '0500000006' from dual union all
    select 'nabeel.est', 'Nabeel Ahmed', 'nabeel.est@mustaqeem.local', '0500000007' from dual union all
    select 'fatima.hr', 'Fatima Noor', 'fatima.hr@mustaqeem.local', '0500000008' from dual union all
    select 'sara.fin', 'Sara Ali', 'sara.fin@mustaqeem.local', '0500000009' from dual
) s
on (d.username = s.username)
when matched then update set
    d.full_name = s.full_name,
    d.email = s.email,
    d.mobile_no = s.mobile_no,
    d.is_active = 'Y'
when not matched then insert (
    username, full_name, email, mobile_no, is_active
) values (
    s.username, s.full_name, s.email, s.mobile_no, 'Y'
);

merge into sec_user_roles d
using (
    select u.user_id, r.role_id
    from sec_users u
    join sec_roles r on r.role_code = 'ERP_SUPER_ADMIN'
    where u.username = 'admin'
    union all
    select u.user_id, r.role_id
    from sec_users u
    join sec_roles r on r.role_code = 'PROJECT_MANAGER'
    where u.username = 'tariq.pm'
    union all
    select u.user_id, r.role_id
    from sec_users u
    join sec_roles r on r.role_code = 'PROJECT_CONTROLLER'
    where u.username = 'arif.pc'
    union all
    select u.user_id, r.role_id
    from sec_users u
    join sec_roles r on r.role_code = 'SITE_ENGINEER'
    where u.username = 'javed.site'
    union all
    select u.user_id, r.role_id
    from sec_users u
    join sec_roles r on r.role_code = 'MARKETING_EXEC'
    where u.username = 'sameer.mkt'
    union all
    select u.user_id, r.role_id
    from sec_users u
    join sec_roles r on r.role_code = 'TENDER_COORDINATOR'
    where u.username = 'khalid.tdr'
    union all
    select u.user_id, r.role_id
    from sec_users u
    join sec_roles r on r.role_code = 'HR_MANAGER'
    where u.username = 'fatima.hr'
    union all
    select u.user_id, r.role_id
    from sec_users u
    join sec_roles r on r.role_code = 'FINANCE_MANAGER'
    where u.username = 'sara.fin'
) s
on (d.user_id = s.user_id and d.role_id = s.role_id)
when not matched then insert (user_id, role_id) values (s.user_id, s.role_id);

merge into core_companies d
using (
    select 'MUSTAQEEM' company_code, 'Mustaqeem Construction Co.' company_name, 'SAR' base_currency_code from dual
) s
on (d.company_code = s.company_code)
when matched then update set
    d.company_name = s.company_name,
    d.base_currency_code = s.base_currency_code,
    d.is_active = 'Y'
when not matched then insert (
    company_code, company_name, base_currency_code, is_active
) values (
    s.company_code, s.company_name, s.base_currency_code, 'Y'
);

merge into core_branches d
using (
    select c.company_id, 'RUH' branch_code, 'Riyadh Branch' branch_name, 'Riyadh' city, 'SA' country_code
    from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, 'JED', 'Jeddah Branch', 'Jeddah', 'SA'
    from core_companies c where c.company_code = 'MUSTAQEEM'
) s
on (d.company_id = s.company_id and d.branch_code = s.branch_code)
when matched then update set
    d.branch_name = s.branch_name,
    d.city = s.city,
    d.country_code = s.country_code,
    d.is_active = 'Y'
when not matched then insert (
    company_id, branch_code, branch_name, city, country_code, is_active
) values (
    s.company_id, s.branch_code, s.branch_name, s.city, s.country_code, 'Y'
);

merge into core_departments d
using (
    select c.company_id, 'OPS' department_code, 'Operations' department_name from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, 'HR', 'Human Resources' from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, 'FIN', 'Finance' from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, 'MKT', 'Marketing & Tendering' from core_companies c where c.company_code = 'MUSTAQEEM'
) s
on (d.company_id = s.company_id and d.department_code = s.department_code)
when matched then update set d.department_name = s.department_name
when not matched then insert (company_id, department_code, department_name) values (s.company_id, s.department_code, s.department_name);

merge into core_cost_centers d
using (
    select c.company_id, 'HO' cost_center_code, 'Head Office' cost_center_name from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, 'PRJ-RUH', 'Riyadh Projects' from core_companies c where c.company_code = 'MUSTAQEEM'
) s
on (d.company_id = s.company_id and d.cost_center_code = s.cost_center_code)
when matched then update set d.cost_center_name = s.cost_center_name
when not matched then insert (company_id, cost_center_code, cost_center_name) values (s.company_id, s.cost_center_code, s.cost_center_name);

merge into core_cost_codes d
using (
    select c.company_id, 'LAB-001' cost_code, 'Skilled Labor' cost_code_name, 'LABOR' cost_group from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, 'LAB-002', 'Unskilled Labor', 'LABOR' from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, 'MAT-001', 'Cement', 'MATERIAL' from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, 'MAT-002', 'Steel Rebar', 'MATERIAL' from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, 'SUB-001', 'Civil Subcontract', 'SUBCONTRACT' from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, 'EQP-001', 'Equipment Usage', 'EQUIPMENT' from core_companies c where c.company_code = 'MUSTAQEEM'
) s
on (d.company_id = s.company_id and d.cost_code = s.cost_code)
when matched then update set
    d.cost_code_name = s.cost_code_name,
    d.cost_group = s.cost_group
when not matched then insert (company_id, cost_code, cost_code_name, cost_group) values (s.company_id, s.cost_code, s.cost_code_name, s.cost_group);

merge into core_activities d
using (
    select c.company_id, 'ACT-FOUND' activity_code, 'Foundation' activity_name from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, 'ACT-BLOCK', 'Block Work' from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, 'ACT-MEP', 'MEP' from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, 'ACT-MANPWR', 'Manpower Deployment' from core_companies c where c.company_code = 'MUSTAQEEM'
) s
on (d.company_id = s.company_id and d.activity_code = s.activity_code)
when matched then update set d.activity_name = s.activity_name
when not matched then insert (company_id, activity_code, activity_name) values (s.company_id, s.activity_code, s.activity_name);

merge into core_parties d
using (
    select 'CUSTOMER' party_type, 'CUST-ACME' party_code, 'ACME Facilities LLC' party_name, '300000001' tax_registration_no, 'Farhan Malik' contact_person, '0551111111' mobile_no, 'farhan@acme.local' email, 'Riyadh' city, 'SA' country_code from dual union all
    select 'CUSTOMER', 'CUST-RED', 'Red Dunes Contracting' , '300000002', 'Omar Latif', '0551111112', 'omar@reddunes.local', 'Riyadh', 'SA' from dual union all
    select 'VENDOR', 'VEND-BM', 'BuildMart Trading', '300000101', 'Khaled Musa', '0551111113', 'sales@buildmart.local', 'Riyadh', 'SA' from dual union all
    select 'SUBCONTRACTOR', 'SUB-BSW', 'Blue Sand Works', '300000201', 'Nadeem Arshad', '0551111114', 'ops@bluesand.local', 'Jeddah', 'SA' from dual union all
    select 'BANK', 'BANK-RAJ', 'Al Rajhi Bank', null, 'Corporate Desk', '0551111115', 'corp@alrajhi.local', 'Riyadh', 'SA' from dual union all
    select 'BANK', 'BANK-SNB', 'Saudi National Bank', null, 'Corporate Desk', '0551111116', 'corp@snb.local', 'Riyadh', 'SA' from dual
) s
on (d.party_type = s.party_type and d.party_code = s.party_code)
when matched then update set
    d.party_name = s.party_name,
    d.tax_registration_no = s.tax_registration_no,
    d.contact_person = s.contact_person,
    d.mobile_no = s.mobile_no,
    d.email = s.email,
    d.city = s.city,
    d.country_code = s.country_code,
    d.is_active = 'Y'
when not matched then insert (
    party_type, party_code, party_name, tax_registration_no, contact_person, mobile_no, email, city, country_code, is_active
) values (
    s.party_type, s.party_code, s.party_name, s.tax_registration_no, s.contact_person, s.mobile_no, s.email, s.city, s.country_code, 'Y'
);

merge into fin_account_heads d
using (
    select c.company_id, '1000' account_code, 'Assets' account_name, cast(null as varchar2(30)) parent_code, 'ASSET' account_type, 'DEBIT' normal_balance, 'N' posting_allowed from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, '1020', 'Bank Accounts', '1000', 'ASSET', 'DEBIT', 'N' from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, '102010', 'Main Bank', '1020', 'ASSET', 'DEBIT', 'Y' from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, '102020', 'Payroll Bank', '1020', 'ASSET', 'DEBIT', 'Y' from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, '4000', 'Revenue', cast(null as varchar2(30)), 'INCOME', 'CREDIT', 'N' from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, '401010', 'Project Revenue', '4000', 'INCOME', 'CREDIT', 'Y' from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, '5000', 'Expenses', cast(null as varchar2(30)), 'EXPENSE', 'DEBIT', 'N' from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, '501010', 'Salary Expense', '5000', 'EXPENSE', 'DEBIT', 'Y' from core_companies c where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, '511010', 'Cement Expense', '5000', 'EXPENSE', 'DEBIT', 'Y' from core_companies c where c.company_code = 'MUSTAQEEM'
) s
on (d.company_id = s.company_id and d.account_code = s.account_code)
when matched then update set
    d.account_name = s.account_name,
    d.account_type = s.account_type,
    d.normal_balance = s.normal_balance,
    d.posting_allowed = s.posting_allowed
when not matched then insert (
    company_id, account_code, account_name, parent_account_id, account_type, normal_balance, posting_allowed
) values (
    s.company_id,
    s.account_code,
    s.account_name,
    (select p.account_id from fin_account_heads p where p.company_id = s.company_id and p.account_code = s.parent_code),
    s.account_type,
    s.normal_balance,
    s.posting_allowed
);

merge into fin_bank_accounts d
using (
    select
        c.company_id,
        b.party_id bank_party_id,
        a.account_id,
        'Mustaqeem Main Account' account_name,
        'SA000000000000000001' iban_no,
        '0001002003001' account_no,
        'SAR' currency_code,
        'Y' direct_feed_enabled,
        'Bank API' feed_provider,
        'Standard Rules' reconciliation_rule_set
    from core_companies c
    join core_parties b on b.party_code = 'BANK-RAJ' and b.party_type = 'BANK'
    join fin_account_heads a on a.company_id = c.company_id and a.account_code = '102010'
    where c.company_code = 'MUSTAQEEM'
    union all
    select
        c.company_id,
        b.party_id,
        a.account_id,
        'Mustaqeem Payroll Account',
        'SA000000000000000002',
        '0001002003002',
        'SAR',
        'N',
        null,
        'Payroll Rules'
    from core_companies c
    join core_parties b on b.party_code = 'BANK-SNB' and b.party_type = 'BANK'
    join fin_account_heads a on a.company_id = c.company_id and a.account_code = '102020'
    where c.company_code = 'MUSTAQEEM'
) s
on (d.company_id = s.company_id and d.account_no = s.account_no)
when matched then update set
    d.bank_party_id = s.bank_party_id,
    d.account_id = s.account_id,
    d.account_name = s.account_name,
    d.iban_no = s.iban_no,
    d.currency_code = s.currency_code,
    d.direct_feed_enabled = s.direct_feed_enabled,
    d.feed_provider = s.feed_provider,
    d.reconciliation_rule_set = s.reconciliation_rule_set
when not matched then insert (
    company_id, bank_party_id, account_id, account_name, iban_no, account_no, currency_code, direct_feed_enabled, feed_provider, reconciliation_rule_set
) values (
    s.company_id, s.bank_party_id, s.account_id, s.account_name, s.iban_no, s.account_no, s.currency_code, s.direct_feed_enabled, s.feed_provider, s.reconciliation_rule_set
);

merge into inv_warehouses d
using (
    select c.company_id, 'MAIN' warehouse_code, 'Main Store' warehouse_name, b.branch_id, cast(null as number) project_id
    from core_companies c
    join core_branches b on b.company_id = c.company_id and b.branch_code = 'RUH'
    where c.company_code = 'MUSTAQEEM'
    union all
    select c.company_id, 'CP001', 'Project Store - CP001', b.branch_id, p.project_id
    from core_companies c
    join core_branches b on b.company_id = c.company_id and b.branch_code = 'RUH'
    join pm_projects p on p.project_code = 'CP-001'
    where c.company_code = 'MUSTAQEEM'
) s
on (d.company_id = s.company_id and d.warehouse_code = s.warehouse_code)
when matched then update set
    d.warehouse_name = s.warehouse_name,
    d.branch_id = s.branch_id,
    d.project_id = s.project_id
when not matched then insert (
    company_id, warehouse_code, warehouse_name, branch_id, project_id
) values (
    s.company_id, s.warehouse_code, s.warehouse_name, s.branch_id, s.project_id
);

merge into inv_items d
using (
    select 'ITEM-CEM' item_code, 'Portland Cement', 'Material' item_category, 'BAG' uom_code, 'STOCK' item_type, 18 standard_cost, 18 average_cost, 500 reorder_level, 'N' serial_tracking_flag, 'N' batch_tracking_flag from dual union all
    select 'ITEM-REB', 'Steel Rebar 16mm', 'Material', 'TON', 'STOCK', 2550, 2550, 25, 'N', 'N' from dual union all
    select 'ITEM-HEL', 'Safety Helmet', 'PPE', 'NOS', 'CONSUMABLE', 35, 35, 100, 'N', 'N' from dual
) s
on (d.item_code = s.item_code)
when matched then update set
    d.item_name = s.item_name,
    d.item_category = s.item_category,
    d.uom_code = s.uom_code,
    d.item_type = s.item_type,
    d.standard_cost = s.standard_cost,
    d.average_cost = s.average_cost,
    d.reorder_level = s.reorder_level,
    d.serial_tracking_flag = s.serial_tracking_flag,
    d.batch_tracking_flag = s.batch_tracking_flag
when not matched then insert (
    item_code, item_name, item_category, uom_code, item_type, standard_cost, average_cost, reorder_level, serial_tracking_flag, batch_tracking_flag
) values (
    s.item_code, s.item_name, s.item_category, s.uom_code, s.item_type, s.standard_cost, s.average_cost, s.reorder_level, s.serial_tracking_flag, s.batch_tracking_flag
);

merge into pm_projects d
using (
    select
        c.company_id,
        b.branch_id,
        'MP-001' project_code,
        'Labor Support for ACME Facilities' project_name,
        'MANPOWER' project_type,
        cust.party_id client_party_id,
        cast(null as number) consultant_party_id,
        cast(null as number) contractor_party_id,
        date '2026-01-01' start_date,
        date '2026-12-31' end_date,
        2400000 contract_value,
        'SAR' currency_code,
        0 retention_percent,
        'MONTHLY' billing_method,
        'ACTUAL' costing_method,
        'Riyadh' city,
        'North Riyadh Industrial Zone' site_address,
        'ACTIVE' status_code
    from core_companies c
    join core_branches b on b.company_id = c.company_id and b.branch_code = 'RUH'
    join core_parties cust on cust.party_code = 'CUST-ACME' and cust.party_type = 'CUSTOMER'
    where c.company_code = 'MUSTAQEEM'
    union all
    select
        c.company_id,
        b.branch_id,
        'CP-001',
        'Villa Compound Construction Project',
        'CONTRACTING',
        cust.party_id,
        cust.party_id,
        cast(null as number),
        date '2026-02-01',
        date '2027-03-31',
        8500000,
        'SAR',
        10,
        'PROGRESS',
        'ACTUAL',
        'Riyadh',
        'East Riyadh Residential Block',
        'ACTIVE'
    from core_companies c
    join core_branches b on b.company_id = c.company_id and b.branch_code = 'RUH'
    join core_parties cust on cust.party_code = 'CUST-RED' and cust.party_type = 'CUSTOMER'
    where c.company_code = 'MUSTAQEEM'
) s
on (d.project_code = s.project_code)
when matched then update set
    d.company_id = s.company_id,
    d.branch_id = s.branch_id,
    d.project_name = s.project_name,
    d.project_type = s.project_type,
    d.client_party_id = s.client_party_id,
    d.consultant_party_id = s.consultant_party_id,
    d.start_date = s.start_date,
    d.end_date = s.end_date,
    d.contract_value = s.contract_value,
    d.currency_code = s.currency_code,
    d.retention_percent = s.retention_percent,
    d.billing_method = s.billing_method,
    d.costing_method = s.costing_method,
    d.city = s.city,
    d.site_address = s.site_address,
    d.status_code = s.status_code
when not matched then insert (
    company_id, branch_id, project_code, project_name, project_type, client_party_id, consultant_party_id, contractor_party_id, start_date, end_date, contract_value, currency_code, retention_percent, billing_method, costing_method, city, site_address, status_code
) values (
    s.company_id, s.branch_id, s.project_code, s.project_name, s.project_type, s.client_party_id, s.consultant_party_id, s.contractor_party_id, s.start_date, s.end_date, s.contract_value, s.currency_code, s.retention_percent, s.billing_method, s.costing_method, s.city, s.site_address, s.status_code
);

merge into pm_project_controls d
using (
    select
        p.project_id,
        cc.cost_center_id,
        pm.user_id project_manager_user_id,
        pc.user_id project_controller_user_id,
        se.user_id site_engineer_user_id,
        'Y' camp_required,
        'Y' timesheet_required,
        'APPROVAL_REQUIRED' overtime_billing_policy,
        'MONTHLY' billing_cycle,
        'MONTHLY' progress_cert_cycle
    from pm_projects p
    join core_cost_centers cc on cc.cost_center_code = 'PRJ-RUH'
    join sec_users pm on pm.username = 'tariq.pm'
    join sec_users pc on pc.username = 'arif.pc'
    join sec_users se on se.username = 'javed.site'
    where p.project_code = 'MP-001'
    union all
    select
        p.project_id,
        cc.cost_center_id,
        pm.user_id,
        pc.user_id,
        se.user_id,
        'N',
        'Y',
        'NON_BILLABLE',
        'MONTHLY',
        'MONTHLY'
    from pm_projects p
    join core_cost_centers cc on cc.cost_center_code = 'PRJ-RUH'
    join sec_users pm on pm.username = 'tariq.pm'
    join sec_users pc on pc.username = 'arif.pc'
    join sec_users se on se.username = 'javed.site'
    where p.project_code = 'CP-001'
) s
on (d.project_id = s.project_id)
when matched then update set
    d.cost_center_id = s.cost_center_id,
    d.project_manager_user_id = s.project_manager_user_id,
    d.project_controller_user_id = s.project_controller_user_id,
    d.site_engineer_user_id = s.site_engineer_user_id,
    d.camp_required = s.camp_required,
    d.timesheet_required = s.timesheet_required,
    d.overtime_billing_policy = s.overtime_billing_policy,
    d.billing_cycle = s.billing_cycle,
    d.progress_cert_cycle = s.progress_cert_cycle
when not matched then insert (
    project_id, cost_center_id, project_manager_user_id, project_controller_user_id, site_engineer_user_id, camp_required, timesheet_required, overtime_billing_policy, billing_cycle, progress_cert_cycle
) values (
    s.project_id, s.cost_center_id, s.project_manager_user_id, s.project_controller_user_id, s.site_engineer_user_id, s.camp_required, s.timesheet_required, s.overtime_billing_policy, s.billing_cycle, s.progress_cert_cycle
);

merge into hr_employees d
using (
    select
        'EMP-001' employee_code,
        'Ahmed Raza' full_name,
        'PK' nationality_code,
        'ID1001' national_id_no,
        'P1001' passport_no,
        'WORK VISA' visa_type,
        date '2025-11-01' date_of_joining,
        dept.department_id,
        'Skilled Mason' designation,
        'SKILLED' employee_category,
        'MASON' skill_category,
        br.branch_id,
        pr.project_id default_project_id,
        2800 basic_salary,
        800 housing_allowance,
        300 transport_allowance,
        200 other_allowance,
        bank.party_id bank_party_id,
        '700000000001' bank_account_no,
        'Y' overtime_eligible,
        'ACTIVE' status_code
    from core_departments dept
    join core_branches br on br.branch_code = 'RUH'
    join pm_projects pr on pr.project_code = 'CP-001'
    join core_parties bank on bank.party_code = 'BANK-SNB' and bank.party_type = 'BANK'
    where dept.department_code = 'OPS'
    union all
    select
        'EMP-002','Bilal Khan','PK','ID1002','P1002','WORK VISA',date '2025-11-15',dept.department_id,'Electrician','SKILLED','ELECTRICIAN',br.branch_id,pr.project_id,3000,900,300,150,bank.party_id,'700000000002','Y','ACTIVE'
    from core_departments dept
    join core_branches br on br.branch_code = 'RUH'
    join pm_projects pr on pr.project_code = 'CP-001'
    join core_parties bank on bank.party_code = 'BANK-SNB' and bank.party_type = 'BANK'
    where dept.department_code = 'OPS'
    union all
    select
        'EMP-003','Kamran Ali','PK','ID1003','P1003','WORK VISA',date '2025-12-01',dept.department_id,'General Worker','UNSKILLED','HELPER',br.branch_id,pr.project_id,1800,600,250,100,bank.party_id,'700000000003','Y','ACTIVE'
    from core_departments dept
    join core_branches br on br.branch_code = 'RUH'
    join pm_projects pr on pr.project_code = 'MP-001'
    join core_parties bank on bank.party_code = 'BANK-SNB' and bank.party_type = 'BANK'
    where dept.department_code = 'OPS'
) s
on (d.employee_code = s.employee_code)
when matched then update set
    d.full_name = s.full_name,
    d.nationality_code = s.nationality_code,
    d.national_id_no = s.national_id_no,
    d.passport_no = s.passport_no,
    d.visa_type = s.visa_type,
    d.date_of_joining = s.date_of_joining,
    d.department_id = s.department_id,
    d.designation = s.designation,
    d.employee_category = s.employee_category,
    d.skill_category = s.skill_category,
    d.branch_id = s.branch_id,
    d.default_project_id = s.default_project_id,
    d.basic_salary = s.basic_salary,
    d.housing_allowance = s.housing_allowance,
    d.transport_allowance = s.transport_allowance,
    d.other_allowance = s.other_allowance,
    d.bank_party_id = s.bank_party_id,
    d.bank_account_no = s.bank_account_no,
    d.overtime_eligible = s.overtime_eligible,
    d.status_code = s.status_code
when not matched then insert (
    employee_code, full_name, nationality_code, national_id_no, passport_no, visa_type, date_of_joining, department_id, designation, employee_category, skill_category, branch_id, default_project_id, basic_salary, housing_allowance, transport_allowance, other_allowance, bank_party_id, bank_account_no, overtime_eligible, status_code
) values (
    s.employee_code, s.full_name, s.nationality_code, s.national_id_no, s.passport_no, s.visa_type, s.date_of_joining, s.department_id, s.designation, s.employee_category, s.skill_category, s.branch_id, s.default_project_id, s.basic_salary, s.housing_allowance, s.transport_allowance, s.other_allowance, s.bank_party_id, s.bank_account_no, s.overtime_eligible, s.status_code
);

merge into hr_employee_assignments d
using (
    select e.employee_id, p.project_id, b.branch_id, date '2026-01-01' assignment_start_date, cast(null as date) assignment_end_date, 'Y' is_primary
    from hr_employees e
    join pm_projects p on p.project_code = 'CP-001'
    join core_branches b on b.branch_code = 'RUH'
    where e.employee_code in ('EMP-001','EMP-002')
    union all
    select e.employee_id, p.project_id, b.branch_id, date '2026-01-01', cast(null as date), 'Y'
    from hr_employees e
    join pm_projects p on p.project_code = 'MP-001'
    join core_branches b on b.branch_code = 'RUH'
    where e.employee_code = 'EMP-003'
) s
on (d.employee_id = s.employee_id and d.project_id = s.project_id and d.assignment_start_date = s.assignment_start_date)
when matched then update set
    d.branch_id = s.branch_id,
    d.assignment_end_date = s.assignment_end_date,
    d.is_primary = s.is_primary
when not matched then insert (
    employee_id, project_id, branch_id, assignment_start_date, assignment_end_date, is_primary
) values (
    s.employee_id, s.project_id, s.branch_id, s.assignment_start_date, s.assignment_end_date, s.is_primary
);

merge into pm_marketing_opportunities d
using (
    select
        c.company_id,
        b.branch_id,
        'OPP-001' opportunity_no,
        'CONSULTANT' lead_source,
        cust.party_id client_party_id,
        cust.party_id consultant_party_id,
        'Temporary Labor Supply for Facilities Upgrade' project_name,
        'MANPOWER' project_type,
        'Riyadh' region_name,
        'Riyadh' city,
        1800000 expected_project_value,
        date '2026-07-15' expected_tender_date,
        65 probability_percent,
        su.user_id assigned_user_id,
        'Competing with two manpower suppliers' competitor_notes,
        date '2026-06-28' next_followup_date,
        'QUALIFIED' status_code,
        'Client requested rapid mobilization' remarks
    from core_companies c
    join core_branches b on b.company_id = c.company_id and b.branch_code = 'RUH'
    join core_parties cust on cust.party_code = 'CUST-ACME' and cust.party_type = 'CUSTOMER'
    join sec_users su on su.username = 'sameer.mkt'
    where c.company_code = 'MUSTAQEEM'
    union all
    select
        c.company_id,
        b.branch_id,
        'OPP-002',
        'DIRECT_CLIENT',
        cust.party_id,
        cust.party_id,
        'Residential Compound Expansion Phase 2',
        'CONTRACTING',
        'Riyadh',
        'Riyadh',
        9200000,
        date '2026-08-05',
        55,
        su.user_id,
        'Client is comparing turnkey and package bids',
        date '2026-06-30',
        'MOVED_TO_TENDERING',
        'Tender documents received'
    from core_companies c
    join core_branches b on b.company_id = c.company_id and b.branch_code = 'RUH'
    join core_parties cust on cust.party_code = 'CUST-RED' and cust.party_type = 'CUSTOMER'
    join sec_users su on su.username = 'sameer.mkt'
    where c.company_code = 'MUSTAQEEM'
) s
on (d.opportunity_no = s.opportunity_no)
when matched then update set
    d.company_id = s.company_id,
    d.branch_id = s.branch_id,
    d.lead_source = s.lead_source,
    d.client_party_id = s.client_party_id,
    d.consultant_party_id = s.consultant_party_id,
    d.project_name = s.project_name,
    d.project_type = s.project_type,
    d.region_name = s.region_name,
    d.city = s.city,
    d.expected_project_value = s.expected_project_value,
    d.expected_tender_date = s.expected_tender_date,
    d.probability_percent = s.probability_percent,
    d.assigned_user_id = s.assigned_user_id,
    d.competitor_notes = s.competitor_notes,
    d.next_followup_date = s.next_followup_date,
    d.status_code = s.status_code,
    d.remarks = s.remarks
when not matched then insert (
    company_id, branch_id, opportunity_no, lead_source, client_party_id, consultant_party_id, project_name, project_type, region_name, city, expected_project_value, expected_tender_date, probability_percent, assigned_user_id, competitor_notes, next_followup_date, status_code, remarks
) values (
    s.company_id, s.branch_id, s.opportunity_no, s.lead_source, s.client_party_id, s.consultant_party_id, s.project_name, s.project_type, s.region_name, s.city, s.expected_project_value, s.expected_tender_date, s.probability_percent, s.assigned_user_id, s.competitor_notes, s.next_followup_date, s.status_code, s.remarks
);

merge into pm_marketing_followups d
using (
    select
        o.opportunity_id,
        date '2026-06-20' followup_date,
        'MEETING' followup_type,
        'Farhan Malik' contact_person,
        'Discussed deployment timeline and worker categories.' discussion_summary,
        'Share draft commercial proposal.' next_action,
        date '2026-06-28' next_followup_date,
        u.user_id responsible_user_id,
        'QUALIFIED' status_change
    from pm_marketing_opportunities o
    join sec_users u on u.username = 'sameer.mkt'
    where o.opportunity_no = 'OPP-001'
    union all
    select
        o.opportunity_id,
        date '2026-06-22',
        'EMAIL',
        'Omar Latif',
        'Tender package received and acknowledged.',
        'Create tender intake.',
        date '2026-06-24',
        u.user_id,
        'MOVED_TO_TENDERING'
    from pm_marketing_opportunities o
    join sec_users u on u.username = 'sameer.mkt'
    where o.opportunity_no = 'OPP-002'
) s
on (d.opportunity_id = s.opportunity_id and d.followup_date = s.followup_date and d.followup_type = s.followup_type)
when matched then update set
    d.contact_person = s.contact_person,
    d.discussion_summary = s.discussion_summary,
    d.next_action = s.next_action,
    d.next_followup_date = s.next_followup_date,
    d.responsible_user_id = s.responsible_user_id,
    d.status_change = s.status_change
when not matched then insert (
    opportunity_id, followup_date, followup_type, contact_person, discussion_summary, next_action, next_followup_date, responsible_user_id, status_change
) values (
    s.opportunity_id, s.followup_date, s.followup_type, s.contact_person, s.discussion_summary, s.next_action, s.next_followup_date, s.responsible_user_id, s.status_change
);

merge into pm_marketing_meetings d
using (
    select
        o.opportunity_id,
        date '2026-06-20' meeting_date,
        'CLIENT_VISIT' meeting_type,
        'ACME Riyadh Office' location_desc,
        'Farhan Malik' contact_person,
        'Reviewed staffing expectations for the upgrade project.' meeting_summary,
        'Client wants fast mobilization plan.' outcome_note,
        'Prepare worker category matrix.' next_action,
        date '2026-06-28' next_followup_date,
        u.user_id responsible_user_id
    from pm_marketing_opportunities o
    join sec_users u on u.username = 'sameer.mkt'
    where o.opportunity_no = 'OPP-001'
) s
on (d.opportunity_id = s.opportunity_id and d.meeting_date = s.meeting_date and d.meeting_type = s.meeting_type)
when matched then update set
    d.location_desc = s.location_desc,
    d.contact_person = s.contact_person,
    d.meeting_summary = s.meeting_summary,
    d.outcome_note = s.outcome_note,
    d.next_action = s.next_action,
    d.next_followup_date = s.next_followup_date,
    d.responsible_user_id = s.responsible_user_id
when not matched then insert (
    opportunity_id, meeting_date, meeting_type, location_desc, contact_person, meeting_summary, outcome_note, next_action, next_followup_date, responsible_user_id
) values (
    s.opportunity_id, s.meeting_date, s.meeting_type, s.location_desc, s.contact_person, s.meeting_summary, s.outcome_note, s.next_action, s.next_followup_date, s.responsible_user_id
);

merge into pm_tenders d
using (
    select
        c.company_id,
        b.branch_id,
        o.opportunity_id,
        'TDR-2026-001' tender_no,
        date '2026-06-24' tender_received_date,
        date '2026-08-05' tender_due_date,
        'Y' bid_bond_required,
        'PORTAL' submission_type,
        tc.user_id tender_coordinator_user_id,
        est.user_id estimator_user_id,
        fin.user_id commercial_reviewer_user_id,
        pm.user_id technical_reviewer_user_id,
        'SAR' currency_code,
        'BOQ' pricing_basis,
        'UNDER_REVIEW' status_code,
        'Awaiting scenario approval' remarks
    from core_companies c
    join core_branches b on b.company_id = c.company_id and b.branch_code = 'RUH'
    join pm_marketing_opportunities o on o.opportunity_no = 'OPP-002'
    join sec_users tc on tc.username = 'khalid.tdr'
    join sec_users est on est.username = 'nabeel.est'
    join sec_users fin on fin.username = 'sara.fin'
    join sec_users pm on pm.username = 'tariq.pm'
    where c.company_code = 'MUSTAQEEM'
) s
on (d.tender_no = s.tender_no)
when matched then update set
    d.company_id = s.company_id,
    d.branch_id = s.branch_id,
    d.opportunity_id = s.opportunity_id,
    d.tender_received_date = s.tender_received_date,
    d.tender_due_date = s.tender_due_date,
    d.bid_bond_required = s.bid_bond_required,
    d.submission_type = s.submission_type,
    d.tender_coordinator_user_id = s.tender_coordinator_user_id,
    d.estimator_user_id = s.estimator_user_id,
    d.commercial_reviewer_user_id = s.commercial_reviewer_user_id,
    d.technical_reviewer_user_id = s.technical_reviewer_user_id,
    d.currency_code = s.currency_code,
    d.pricing_basis = s.pricing_basis,
    d.status_code = s.status_code,
    d.remarks = s.remarks
when not matched then insert (
    company_id, branch_id, opportunity_id, tender_no, tender_received_date, tender_due_date, bid_bond_required, submission_type, tender_coordinator_user_id, estimator_user_id, commercial_reviewer_user_id, technical_reviewer_user_id, currency_code, pricing_basis, status_code, remarks
) values (
    s.company_id, s.branch_id, s.opportunity_id, s.tender_no, s.tender_received_date, s.tender_due_date, s.bid_bond_required, s.submission_type, s.tender_coordinator_user_id, s.estimator_user_id, s.commercial_reviewer_user_id, s.technical_reviewer_user_id, s.currency_code, s.pricing_basis, s.status_code, s.remarks
);

merge into pm_tender_cost_lines d
using (
    select t.tender_id, 1 line_no, cc.cost_code_id, a.activity_id, 'BOQ-01' boq_item_ref, 'Excavation and footing concrete' item_description, 100 qty, 'M3' uom_code, 145 good_cost_rate, 14500 good_cost_amount, 165 middle_cost_rate, 16500 middle_cost_amount, 190 bad_cost_rate, 19000 bad_cost_amount, 240 selling_rate, 24000 selling_amount, 'Foundation package' remarks
    from pm_tenders t
    join core_cost_codes cc on cc.cost_code = 'MAT-001'
    join core_activities a on a.activity_code = 'ACT-FOUND'
    where t.tender_no = 'TDR-2026-001'
    union all
    select t.tender_id, 2, cc.cost_code_id, a.activity_id, 'BOQ-02', 'Steel reinforcement works', 75, 'TON', 2100, 157500, 2325, 174375, 2550, 191250, 3100, 232500, 'Structural steel package'
    from pm_tenders t
    join core_cost_codes cc on cc.cost_code = 'MAT-002'
    join core_activities a on a.activity_code = 'ACT-FOUND'
    where t.tender_no = 'TDR-2026-001'
    union all
    select t.tender_id, 3, cc.cost_code_id, a.activity_id, 'BOQ-03', 'Civil work subcontract package', 1, 'LS', 850000, 850000, 925000, 925000, 1010000, 1010000, 1200000, 1200000, 'Subcontract portion'
    from pm_tenders t
    join core_cost_codes cc on cc.cost_code = 'SUB-001'
    join core_activities a on a.activity_code = 'ACT-BLOCK'
    where t.tender_no = 'TDR-2026-001'
) s
on (d.tender_id = s.tender_id and d.line_no = s.line_no)
when matched then update set
    d.cost_code_id = s.cost_code_id,
    d.activity_id = s.activity_id,
    d.boq_item_ref = s.boq_item_ref,
    d.item_description = s.item_description,
    d.qty = s.qty,
    d.uom_code = s.uom_code,
    d.good_cost_rate = s.good_cost_rate,
    d.good_cost_amount = s.good_cost_amount,
    d.middle_cost_rate = s.middle_cost_rate,
    d.middle_cost_amount = s.middle_cost_amount,
    d.bad_cost_rate = s.bad_cost_rate,
    d.bad_cost_amount = s.bad_cost_amount,
    d.selling_rate = s.selling_rate,
    d.selling_amount = s.selling_amount,
    d.remarks = s.remarks
when not matched then insert (
    tender_id, line_no, cost_code_id, activity_id, boq_item_ref, item_description, qty, uom_code, good_cost_rate, good_cost_amount, middle_cost_rate, middle_cost_amount, bad_cost_rate, bad_cost_amount, selling_rate, selling_amount, remarks
) values (
    s.tender_id, s.line_no, s.cost_code_id, s.activity_id, s.boq_item_ref, s.item_description, s.qty, s.uom_code, s.good_cost_rate, s.good_cost_amount, s.middle_cost_rate, s.middle_cost_amount, s.bad_cost_rate, s.bad_cost_amount, s.selling_rate, s.selling_amount, s.remarks
);

begin
    for r in (
        select tender_id from pm_tenders where tender_no = 'TDR-2026-001'
    ) loop
        pkg_projects.calculate_tender_scenarios(
            p_tender_id => r.tender_id,
            p_overhead_percent => 5,
            p_risk_percent => 3,
            p_markup_percent => 4
        );
    end loop;
end;
/

merge into pm_tender_submissions d
using (
    select t.tender_id, 'SUB-2026-001' submission_no, timestamp '2026-06-24 10:00:00' submission_date, 'PORTAL' submission_type, u.user_id submitted_by_user_id, 1513200 submitted_value, 'MIDDLE' scenario_code, 150000 bid_bond_amount, 'SUBMITTED' submission_status, 'Submitted through client portal' remarks
    from pm_tenders t
    join sec_users u on u.username = 'khalid.tdr'
    where t.tender_no = 'TDR-2026-001'
) s
on (d.submission_no = s.submission_no)
when matched then update set
    d.tender_id = s.tender_id,
    d.submission_date = s.submission_date,
    d.submission_type = s.submission_type,
    d.submitted_by_user_id = s.submitted_by_user_id,
    d.submitted_value = s.submitted_value,
    d.scenario_code = s.scenario_code,
    d.bid_bond_amount = s.bid_bond_amount,
    d.submission_status = s.submission_status,
    d.remarks = s.remarks
when not matched then insert (
    tender_id, submission_no, submission_date, submission_type, submitted_by_user_id, submitted_value, scenario_code, bid_bond_amount, submission_status, remarks
) values (
    s.tender_id, s.submission_no, s.submission_date, s.submission_type, s.submitted_by_user_id, s.submitted_value, s.scenario_code, s.bid_bond_amount, s.submission_status, s.remarks
);

merge into pm_tender_approvals d
using (
    select t.tender_id, 1 approval_level_no, u.user_id approver_user_id, 'MIDDLE' scenario_code, 'APPROVED' approval_status, timestamp '2026-06-24 12:00:00' approval_date, 'Commercially acceptable.' approval_note
    from pm_tenders t
    join sec_users u on u.username = 'sara.fin'
    where t.tender_no = 'TDR-2026-001'
    union all
    select t.tender_id, 2, u.user_id, 'MIDDLE', 'PENDING', cast(null as timestamp), cast(null as varchar2(1000))
    from pm_tenders t
    join sec_users u on u.username = 'tariq.pm'
    where t.tender_no = 'TDR-2026-001'
) s
on (d.tender_id = s.tender_id and d.approval_level_no = s.approval_level_no and d.approver_user_id = s.approver_user_id)
when matched then update set
    d.scenario_code = s.scenario_code,
    d.approval_status = s.approval_status,
    d.approval_date = s.approval_date,
    d.approval_note = s.approval_note
when not matched then insert (
    tender_id, approval_level_no, approver_user_id, scenario_code, approval_status, approval_date, approval_note
) values (
    s.tender_id, s.approval_level_no, s.approver_user_id, s.scenario_code, s.approval_status, s.approval_date, s.approval_note
);

merge into pm_operations_controls d
using (
    select p.project_id, pm.user_id project_manager_user_id, pc.user_id project_controller_user_id, 'EXECUTION' current_phase, 8500000 baseline_budget, 8750000 revised_budget, 2425000 cost_to_date, 3150000 billing_to_date, 2100000 collections_to_date, 'N' resource_shortage_flag, 'Y' critical_risk_flag, 'Steel delivery risk for upcoming package.' project_status_note, date '2026-06-24' snapshot_date
    from pm_projects p
    join sec_users pm on pm.username = 'tariq.pm'
    join sec_users pc on pc.username = 'arif.pc'
    where p.project_code = 'CP-001'
) s
on (d.project_id = s.project_id and d.snapshot_date = s.snapshot_date)
when matched then update set
    d.project_manager_user_id = s.project_manager_user_id,
    d.project_controller_user_id = s.project_controller_user_id,
    d.current_phase = s.current_phase,
    d.baseline_budget = s.baseline_budget,
    d.revised_budget = s.revised_budget,
    d.cost_to_date = s.cost_to_date,
    d.billing_to_date = s.billing_to_date,
    d.collections_to_date = s.collections_to_date,
    d.resource_shortage_flag = s.resource_shortage_flag,
    d.critical_risk_flag = s.critical_risk_flag,
    d.project_status_note = s.project_status_note
when not matched then insert (
    project_id, project_manager_user_id, project_controller_user_id, current_phase, baseline_budget, revised_budget, cost_to_date, billing_to_date, collections_to_date, resource_shortage_flag, critical_risk_flag, project_status_note, snapshot_date
) values (
    s.project_id, s.project_manager_user_id, s.project_controller_user_id, s.current_phase, s.baseline_budget, s.revised_budget, s.cost_to_date, s.billing_to_date, s.collections_to_date, s.resource_shortage_flag, s.critical_risk_flag, s.project_status_note, s.snapshot_date
);

merge into pm_project_coordination d
using (
    select p.project_id, date '2026-06-24' coordination_date, 'CLIENT_MEETING' coordination_type, 'Red Dunes Contracting' party_name, 'Weekly execution review' subject, 'Submit revised steel delivery lookahead.' action_required, u.user_id responsible_user_id, date '2026-06-27' target_date, 'OPEN' closure_status, cast(null as varchar2(1000)) closure_note
    from pm_projects p
    join sec_users u on u.username = 'arif.pc'
    where p.project_code = 'CP-001'
) s
on (d.project_id = s.project_id and d.coordination_date = s.coordination_date and d.subject = s.subject)
when matched then update set
    d.coordination_type = s.coordination_type,
    d.party_name = s.party_name,
    d.action_required = s.action_required,
    d.responsible_user_id = s.responsible_user_id,
    d.target_date = s.target_date,
    d.closure_status = s.closure_status,
    d.closure_note = s.closure_note
when not matched then insert (
    project_id, coordination_date, coordination_type, party_name, subject, action_required, responsible_user_id, target_date, closure_status, closure_note
) values (
    s.project_id, s.coordination_date, s.coordination_type, s.party_name, s.subject, s.action_required, s.responsible_user_id, s.target_date, s.closure_status, s.closure_note
);

merge into pm_site_tasks d
using (
    select p.project_id, b.branch_id, a.activity_id, cc.cost_code_id, 'TSK-001' task_no, 'Zone A' site_name, 'Complete footing concrete pour' task_title, 'CIVIL' task_type, 'HIGH' priority_code, e.employee_id assigned_employee_id, u.user_id assigned_by_user_id, date '2026-06-24' planned_start_date, date '2026-06-26' planned_end_date, 18 planned_hours, 'IN_PROGRESS' status_code, 45 progress_percent, 'Follow approved method statement and QA checklist.' instructions
    from pm_projects p
    join core_branches b on b.branch_id = p.branch_id
    join core_activities a on a.activity_code = 'ACT-FOUND'
    join core_cost_codes cc on cc.cost_code = 'MAT-001'
    join hr_employees e on e.employee_code = 'EMP-001'
    join sec_users u on u.username = 'javed.site'
    where p.project_code = 'CP-001'
    union all
    select p.project_id, b.branch_id, a.activity_id, cc.cost_code_id, 'TSK-002', 'Zone A', 'Deploy support labor for block work', 'MANPOWER_DEPLOYMENT', 'MEDIUM', e.employee_id, u.user_id, date '2026-06-24', date '2026-06-29', 40, 'ASSIGNED', 0, 'Deploy according to approved manpower plan.'
    from pm_projects p
    join core_branches b on b.branch_id = p.branch_id
    join core_activities a on a.activity_code = 'ACT-MANPWR'
    join core_cost_codes cc on cc.cost_code = 'LAB-002'
    join hr_employees e on e.employee_code = 'EMP-003'
    join sec_users u on u.username = 'javed.site'
    where p.project_code = 'MP-001'
) s
on (d.task_no = s.task_no)
when matched then update set
    d.project_id = s.project_id,
    d.branch_id = s.branch_id,
    d.activity_id = s.activity_id,
    d.cost_code_id = s.cost_code_id,
    d.site_name = s.site_name,
    d.task_title = s.task_title,
    d.task_type = s.task_type,
    d.priority_code = s.priority_code,
    d.assigned_employee_id = s.assigned_employee_id,
    d.assigned_by_user_id = s.assigned_by_user_id,
    d.planned_start_date = s.planned_start_date,
    d.planned_end_date = s.planned_end_date,
    d.planned_hours = s.planned_hours,
    d.status_code = s.status_code,
    d.progress_percent = s.progress_percent,
    d.instructions = s.instructions
when not matched then insert (
    project_id, branch_id, activity_id, cost_code_id, task_no, site_name, task_title, task_type, priority_code, assigned_employee_id, assigned_by_user_id, planned_start_date, planned_end_date, planned_hours, status_code, progress_percent, instructions
) values (
    s.project_id, s.branch_id, s.activity_id, s.cost_code_id, s.task_no, s.site_name, s.task_title, s.task_type, s.priority_code, s.assigned_employee_id, s.assigned_by_user_id, s.planned_start_date, s.planned_end_date, s.planned_hours, s.status_code, s.progress_percent, s.instructions
);

merge into pm_site_task_updates d
using (
    select t.site_task_id, date '2026-06-24' progress_date, e.employee_id, 20 progress_percent, 'Area prepared and shuttering checked.' work_done_summary, 8 hours_spent, 'Cement and steel moved to work zone.' material_used_note, 'Concrete vibrator arranged.' equipment_used_note, cast(null as varchar2(1000)) blocker_issue, 'Proceed with pour tomorrow.' supervisor_comment, 'Start concrete pour.' next_action
    from pm_site_tasks t
    join hr_employees e on e.employee_code = 'EMP-001'
    where t.task_no = 'TSK-001'
    union all
    select t.site_task_id, date '2026-06-25', e.employee_id, 45, 'Partial footing concrete completed.' , 7, 'Additional cement requested.', 'Mixer used successfully.', 'Short steel delivery', 'Need supplier confirmation.', 'Complete remaining pour.'
    from pm_site_tasks t
    join hr_employees e on e.employee_code = 'EMP-001'
    where t.task_no = 'TSK-001'
) s
on (d.site_task_id = s.site_task_id and d.progress_date = s.progress_date and d.employee_id = s.employee_id)
when matched then update set
    d.progress_percent = s.progress_percent,
    d.work_done_summary = s.work_done_summary,
    d.hours_spent = s.hours_spent,
    d.material_used_note = s.material_used_note,
    d.equipment_used_note = s.equipment_used_note,
    d.blocker_issue = s.blocker_issue,
    d.supervisor_comment = s.supervisor_comment,
    d.next_action = s.next_action
when not matched then insert (
    site_task_id, progress_date, employee_id, progress_percent, work_done_summary, hours_spent, material_used_note, equipment_used_note, blocker_issue, supervisor_comment, next_action
) values (
    s.site_task_id, s.progress_date, s.employee_id, s.progress_percent, s.work_done_summary, s.hours_spent, s.material_used_note, s.equipment_used_note, s.blocker_issue, s.supervisor_comment, s.next_action
);

begin
    for r in (select site_task_id from pm_site_tasks where task_no = 'TSK-001') loop
        pkg_projects.refresh_site_task_progress(r.site_task_id);
    end loop;
end;
/

merge into pm_site_daily_logs d
using (
    select p.project_id, p.branch_id, 'Zone A' site_name, date '2026-06-24' log_date, 'HOT' weather_code, u.user_id supervisor_user_id, 42 labor_count, 'Footing preparation and rebar fixing completed.' major_activities_done, 'Cement, steel, and shuttering material received.' material_received, 'Concrete mixer and vibrator used.' equipment_used, 'No major safety violations observed.' safety_observations, 'Minor delay due to late steel unloading.' delay_note, 'Need extra labor for next shift.' general_remarks
    from pm_projects p
    join sec_users u on u.username = 'javed.site'
    where p.project_code = 'CP-001'
) s
on (d.project_id = s.project_id and nvl(d.site_name, '~') = nvl(s.site_name, '~') and d.log_date = s.log_date)
when matched then update set
    d.branch_id = s.branch_id,
    d.weather_code = s.weather_code,
    d.supervisor_user_id = s.supervisor_user_id,
    d.labor_count = s.labor_count,
    d.major_activities_done = s.major_activities_done,
    d.material_received = s.material_received,
    d.equipment_used = s.equipment_used,
    d.safety_observations = s.safety_observations,
    d.delay_note = s.delay_note,
    d.general_remarks = s.general_remarks
when not matched then insert (
    project_id, branch_id, site_name, log_date, weather_code, supervisor_user_id, labor_count, major_activities_done, material_received, equipment_used, safety_observations, delay_note, general_remarks
) values (
    s.project_id, s.branch_id, s.site_name, s.log_date, s.weather_code, s.supervisor_user_id, s.labor_count, s.major_activities_done, s.material_received, s.equipment_used, s.safety_observations, s.delay_note, s.general_remarks
);

merge into pm_site_issues d
using (
    select p.project_id, t.site_task_id, 'ISS-001' issue_no, date '2026-06-25' issue_date, 'MATERIAL' issue_type, 'HIGH' severity_code, rb.user_id reported_by_user_id, at.user_id assigned_to_user_id, 'Short steel delivery for footing completion' issue_summary, 'Remaining steel quantity did not arrive from supplier on planned date.' issue_detail, date '2026-06-26' target_resolution_date, 'IN_PROGRESS' status_code, cast(null as varchar2(2000)) resolution_note
    from pm_projects p
    join pm_site_tasks t on t.project_id = p.project_id and t.task_no = 'TSK-001'
    join sec_users rb on rb.username = 'javed.site'
    join sec_users at on at.username = 'arif.pc'
    where p.project_code = 'CP-001'
) s
on (d.issue_no = s.issue_no)
when matched then update set
    d.project_id = s.project_id,
    d.site_task_id = s.site_task_id,
    d.issue_date = s.issue_date,
    d.issue_type = s.issue_type,
    d.severity_code = s.severity_code,
    d.reported_by_user_id = s.reported_by_user_id,
    d.assigned_to_user_id = s.assigned_to_user_id,
    d.issue_summary = s.issue_summary,
    d.issue_detail = s.issue_detail,
    d.target_resolution_date = s.target_resolution_date,
    d.status_code = s.status_code,
    d.resolution_note = s.resolution_note
when not matched then insert (
    project_id, site_task_id, issue_no, issue_date, issue_type, severity_code, reported_by_user_id, assigned_to_user_id, issue_summary, issue_detail, target_resolution_date, status_code, resolution_note
) values (
    s.project_id, s.site_task_id, s.issue_no, s.issue_date, s.issue_type, s.severity_code, s.reported_by_user_id, s.assigned_to_user_id, s.issue_summary, s.issue_detail, s.target_resolution_date, s.status_code, s.resolution_note
);

merge into pm_site_inspections d
using (
    select p.project_id, t.site_task_id, 'INSP-001' inspection_no, date '2026-06-25' inspection_date, 'QUALITY' inspection_type, u.user_id inspector_user_id, 'Zone A footing' area_desc, 'OBSERVATION' result_code, 'Concrete pour acceptable but steel placement needs minor correction in one segment.' observation_note, 'Correct alignment before next pour segment.' corrective_action, date '2026-06-26' followup_date, 'OPEN' status_code
    from pm_projects p
    join pm_site_tasks t on t.project_id = p.project_id and t.task_no = 'TSK-001'
    join sec_users u on u.username = 'javed.site'
    where p.project_code = 'CP-001'
) s
on (d.inspection_no = s.inspection_no)
when matched then update set
    d.project_id = s.project_id,
    d.site_task_id = s.site_task_id,
    d.inspection_date = s.inspection_date,
    d.inspection_type = s.inspection_type,
    d.inspector_user_id = s.inspector_user_id,
    d.area_desc = s.area_desc,
    d.result_code = s.result_code,
    d.observation_note = s.observation_note,
    d.corrective_action = s.corrective_action,
    d.followup_date = s.followup_date,
    d.status_code = s.status_code
when not matched then insert (
    project_id, site_task_id, inspection_no, inspection_date, inspection_type, inspector_user_id, area_desc, result_code, observation_note, corrective_action, followup_date, status_code
) values (
    s.project_id, s.site_task_id, s.inspection_no, s.inspection_date, s.inspection_type, s.inspector_user_id, s.area_desc, s.result_code, s.observation_note, s.corrective_action, s.followup_date, s.status_code
);

merge into inv_transactions d
using (
    select date '2026-06-20' txn_date, 'OPENING_RECEIPT' txn_type, w.warehouse_id, i.item_id, cast(null as number) project_id, cc.cost_code_id, 1000 qty, 18 unit_cost, 'OPEN-CEM-001' reference_no, 'Opening stock cement' remarks
    from inv_warehouses w
    join inv_items i on i.item_code = 'ITEM-CEM'
    join core_cost_codes cc on cc.cost_code = 'MAT-001'
    where w.warehouse_code = 'MAIN'
    union all
    select date '2026-06-20', 'OPENING_RECEIPT', w.warehouse_id, i.item_id, cast(null as number), cc.cost_code_id, 80, 2550, 'OPEN-REB-001', 'Opening stock rebar'
    from inv_warehouses w
    join inv_items i on i.item_code = 'ITEM-REB'
    join core_cost_codes cc on cc.cost_code = 'MAT-002'
    where w.warehouse_code = 'MAIN'
    union all
    select date '2026-06-24', 'ISSUE_TO_PROJECT', w.warehouse_id, i.item_id, p.project_id, cc.cost_code_id, 120, 18, 'ISS-CEM-001', 'Issued cement to footing work'
    from inv_warehouses w
    join inv_items i on i.item_code = 'ITEM-CEM'
    join pm_projects p on p.project_code = 'CP-001'
    join core_cost_codes cc on cc.cost_code = 'MAT-001'
    where w.warehouse_code = 'MAIN'
    union all
    select date '2026-06-24', 'ISSUE_TO_PROJECT', w.warehouse_id, i.item_id, p.project_id, cc.cost_code_id, 10, 2550, 'ISS-REB-001', 'Issued steel to footing work'
    from inv_warehouses w
    join inv_items i on i.item_code = 'ITEM-REB'
    join pm_projects p on p.project_code = 'CP-001'
    join core_cost_codes cc on cc.cost_code = 'MAT-002'
    where w.warehouse_code = 'MAIN'
) s
on (d.reference_no = s.reference_no)
when matched then update set
    d.txn_date = s.txn_date,
    d.txn_type = s.txn_type,
    d.warehouse_id = s.warehouse_id,
    d.item_id = s.item_id,
    d.project_id = s.project_id,
    d.cost_code_id = s.cost_code_id,
    d.qty = s.qty,
    d.unit_cost = s.unit_cost,
    d.remarks = s.remarks
when not matched then insert (
    txn_date, txn_type, warehouse_id, item_id, project_id, cost_code_id, qty, unit_cost, reference_no, remarks
) values (
    s.txn_date, s.txn_type, s.warehouse_id, s.item_id, s.project_id, s.cost_code_id, s.qty, s.unit_cost, s.reference_no, s.remarks
);

merge into fin_vouchers d
using (
    select c.company_id, b.branch_id, 'JV-2026-0001' voucher_no, date '2026-06-24' voucher_date, 'JV' voucher_type, 'APPROVED' status_code, 'Project material issue cost recognition' narration, p.project_id, cast(null as number) party_id, 'N' posted_flag
    from core_companies c
    join core_branches b on b.company_id = c.company_id and b.branch_code = 'RUH'
    join pm_projects p on p.project_code = 'CP-001'
    where c.company_code = 'MUSTAQEEM'
) s
on (d.voucher_no = s.voucher_no)
when matched then update set
    d.company_id = s.company_id,
    d.branch_id = s.branch_id,
    d.voucher_date = s.voucher_date,
    d.voucher_type = s.voucher_type,
    d.status_code = s.status_code,
    d.narration = s.narration,
    d.project_id = s.project_id,
    d.party_id = s.party_id,
    d.posted_flag = s.posted_flag
when not matched then insert (
    company_id, branch_id, voucher_no, voucher_date, voucher_type, status_code, narration, project_id, party_id, posted_flag
) values (
    s.company_id, s.branch_id, s.voucher_no, s.voucher_date, s.voucher_type, s.status_code, s.narration, s.project_id, s.party_id, s.posted_flag
);

merge into fin_voucher_lines d
using (
    select v.voucher_id, 1 line_no, a.account_id, cc.cost_center_id, ccode.cost_code_id, p.project_id, 27000 debit_amount, 0 credit_amount, 'Project material consumption expense' line_description
    from fin_vouchers v
    join fin_account_heads a on a.account_code = '511010'
    join core_cost_centers cc on cc.cost_center_code = 'PRJ-RUH'
    join core_cost_codes ccode on ccode.cost_code = 'MAT-001'
    join pm_projects p on p.project_code = 'CP-001'
    where v.voucher_no = 'JV-2026-0001'
    union all
    select v.voucher_id, 2, a.account_id, cc.cost_center_id, ccode.cost_code_id, p.project_id, 0, 27000, 'Credit inventory or clearing account'
    from fin_vouchers v
    join fin_account_heads a on a.account_code = '102010'
    join core_cost_centers cc on cc.cost_center_code = 'PRJ-RUH'
    join core_cost_codes ccode on ccode.cost_code = 'MAT-001'
    join pm_projects p on p.project_code = 'CP-001'
    where v.voucher_no = 'JV-2026-0001'
) s
on (d.voucher_id = s.voucher_id and d.line_no = s.line_no)
when matched then update set
    d.account_id = s.account_id,
    d.cost_center_id = s.cost_center_id,
    d.cost_code_id = s.cost_code_id,
    d.project_id = s.project_id,
    d.debit_amount = s.debit_amount,
    d.credit_amount = s.credit_amount,
    d.line_description = s.line_description
when not matched then insert (
    voucher_id, line_no, account_id, cost_center_id, cost_code_id, project_id, debit_amount, credit_amount, line_description
) values (
    s.voucher_id, s.line_no, s.account_id, s.cost_center_id, s.cost_code_id, s.project_id, s.debit_amount, s.credit_amount, s.line_description
);

begin
    for r in (select voucher_id from fin_vouchers where voucher_no = 'JV-2026-0001') loop
        pkg_finance.post_voucher(r.voucher_id);
    end loop;
end;
/

merge into fin_bank_statements d
using (
    select b.bank_account_id, date '2026-06-24' statement_date, date '2026-06-24' value_date, 'EXT-20260624-01' external_txn_id, 'Client receipt - ACME' description, 0 debit_amount, 250000 credit_amount, 'API' import_source, 'UNMATCHED' reconciliation_status
    from fin_bank_accounts b
    where b.account_no = '0001002003001'
    union all
    select b.bank_account_id, date '2026-06-24', date '2026-06-24', 'EXT-20260624-02', 'Supplier payment - BuildMart', 47500, 0, 'API', 'UNMATCHED'
    from fin_bank_accounts b
    where b.account_no = '0001002003001'
) s
on (d.bank_account_id = s.bank_account_id and d.external_txn_id = s.external_txn_id)
when matched then update set
    d.statement_date = s.statement_date,
    d.value_date = s.value_date,
    d.description = s.description,
    d.debit_amount = s.debit_amount,
    d.credit_amount = s.credit_amount,
    d.import_source = s.import_source,
    d.reconciliation_status = s.reconciliation_status
when not matched then insert (
    bank_account_id, statement_date, value_date, external_txn_id, description, debit_amount, credit_amount, import_source, reconciliation_status
) values (
    s.bank_account_id, s.statement_date, s.value_date, s.external_txn_id, s.description, s.debit_amount, s.credit_amount, s.import_source, s.reconciliation_status
);

commit;
