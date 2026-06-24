# Finance and HRM Shared Components

## LOV_COMPANIES

```sql
select company_code || ' - ' || company_name d,
       company_id r
from core_companies
where is_active = 'Y'
order by company_code
```

## LOV_BRANCHES_BY_COMPANY

```sql
select branch_code || ' - ' || branch_name d,
       branch_id r
from core_branches
where company_id = :P_COMPANY_ID
  and is_active = 'Y'
order by branch_code
```

## LOV_DEPARTMENTS

```sql
select department_code || ' - ' || department_name d,
       department_id r
from core_departments
order by department_code
```

## LOV_EMPLOYEES_ACTIVE

```sql
select employee_code || ' - ' || full_name d,
       employee_id r
from hr_employees
where status_code = 'ACTIVE'
order by employee_code
```

## LOV_LEAVE_TYPES

Inference:
Use a static LOV until a dedicated leave type setup table is introduced.

```text
STATIC2:Annual;ANNUAL,Sick;SICK,Emergency;EMERGENCY,Unpaid;UNPAID
```

## LOV_HR_REQUEST_STATUS

```text
STATIC2:Draft;DRAFT,Submitted;SUBMITTED,Approved;APPROVED,Rejected;REJECTED,Cancelled;CANCELLED
```

## LOV_BANKS

```sql
select party_code || ' - ' || party_name d,
       party_id r
from core_parties
where party_type = 'BANK'
  and is_active = 'Y'
order by party_name
```

## LOV_FIN_ACCOUNTS_POSTING

```sql
select account_code || ' - ' || account_name d,
       account_id r
from fin_account_heads
where posting_allowed = 'Y'
order by account_code
```

## LOV_COST_CENTERS

```sql
select cost_center_code || ' - ' || cost_center_name d,
       cost_center_id r
from core_cost_centers
order by cost_center_code
```

## LOV_VENDORS

```sql
select party_code || ' - ' || party_name d,
       party_id r
from core_parties
where party_type = 'VENDOR'
  and is_active = 'Y'
order by party_name
```

## LOV_CUSTOMERS

```sql
select party_code || ' - ' || party_name d,
       party_id r
from core_parties
where party_type = 'CUSTOMER'
  and is_active = 'Y'
order by party_name
```

## LOV_PROJECTS_ACTIVE

```sql
select project_code || ' - ' || project_name d,
       project_id r
from pm_projects
where status_code in ('DRAFT','ACTIVE','ONHOLD')
order by project_code
```

## LOV_WORKFLOW_STATUS

```text
STATIC2:Pending;PENDING,Approved;APPROVED,Rejected;REJECTED,Returned;RETURNED
```

## LOV_WORKFLOW_ENTITY_HR

```text
STATIC2:Leave Requests;HR_LEAVE_REQUESTS
```

## LOV_WORKFLOW_ENTITY_FINANCE

```text
STATIC2:AP Invoices;FIN_AP_INVOICES,AR Invoices;FIN_AR_INVOICES
```

## LOV_APPROVER_USERS

```sql
select username || ' - ' || full_name d,
       user_id r
from sec_users
where is_active = 'Y'
order by username
```

## Shared Validations

### VAL_LEAVE_DATE_RANGE

```plsql
return case
    when :P3105_START_DATE is not null
     and :P3105_END_DATE is not null
     and :P3105_END_DATE < :P3105_START_DATE
    then 'End date must be on or after start date.'
end;
```

### VAL_AP_LINE_TOTALS

```plsql
declare
    l_lines number;
begin
    select count(*)
      into l_lines
      from fin_ap_invoice_lines
     where ap_invoice_id = :P3303_AP_INVOICE_ID;

    if l_lines = 0 then
        return 'At least one AP invoice line is required.';
    end if;

    return null;
end;
```

### VAL_AR_LINE_TOTALS

```plsql
declare
    l_lines number;
begin
    select count(*)
      into l_lines
      from fin_ar_invoice_lines
     where ar_invoice_id = :P3304_AR_INVOICE_ID;

    if l_lines = 0 then
        return 'At least one AR invoice line is required.';
    end if;

    return null;
end;
```

## Shared Processes

### PROC_CREATE_PAYROLL

```plsql
begin
    pkg_hr.create_payroll_from_attendance(
        p_company_id    => :P3201_COMPANY_ID,
        p_payroll_month => :P3201_PAYROLL_MONTH
    );
end;
```

### PROC_POST_VOUCHER

```plsql
begin
    pkg_finance.post_voucher(
        p_voucher_id => :P3302_VOUCHER_ID
    );
end;
```

### PROC_AUTO_RECONCILE

```plsql
begin
    pkg_finance.auto_reconcile_bank_statement(
        p_bank_account_id => :P3403_BANK_ACCOUNT_ID
    );
end;
```

### PROC_SUBMIT_LEAVE_REQUEST

```plsql
begin
    pkg_leave.submit_leave_request(
        p_leave_request_id => :P3105_LEAVE_REQUEST_ID
    );
end;
```

### PROC_REFRESH_LEAVE_BALANCE

```plsql
begin
    pkg_leave.refresh_leave_balance(
        p_employee_id      => :P3105_EMPLOYEE_ID,
        p_leave_type_code  => :P3105_LEAVE_TYPE_CODE,
        p_balance_as_of    => :P3105_END_DATE
    );
end;
```

### PROC_INIT_HR_WORKFLOW

```plsql
begin
    pkg_workflow.initialize_workflow(
        p_workflow_code => 'LEAVE_REQ',
        p_entity_name   => 'HR_LEAVE_REQUESTS',
        p_entity_pk     => to_char(:P3105_LEAVE_REQUEST_ID),
        p_company_id    => :G_COMPANY_ID,
        p_branch_id     => :G_BRANCH_ID
    );
end;
```

### PROC_FINANCE_APPROVE_STEP

```plsql
declare
    l_user_id sec_users.user_id%type;
begin
    select user_id
      into l_user_id
      from sec_users
     where username = :APP_USER;

    pkg_workflow.approve_step(
        p_approval_txn_id   => :P3305_APPROVAL_TXN_ID,
        p_approver_user_id  => l_user_id,
        p_decision          => :P3305_DECISION,
        p_note              => :P3305_APPROVAL_NOTE
    );
end;
```

### PROC_POST_AP_INVOICE

```plsql
begin
    pkg_fin_docs.post_ap_invoice(
        p_ap_invoice_id => :P3303_AP_INVOICE_ID,
        p_voucher_no    => :P3303_POST_VOUCHER_NO
    );
end;
```

### PROC_POST_AR_INVOICE

```plsql
begin
    pkg_fin_docs.post_ar_invoice(
        p_ar_invoice_id => :P3304_AR_INVOICE_ID,
        p_voucher_no    => :P3304_POST_VOUCHER_NO
    );
end;
```
