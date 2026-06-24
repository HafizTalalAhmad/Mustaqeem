# Finance and HRM APEX Pages

## Navigation Groups

- `HRM`
- `Payroll`
- `Cash and Bank`
- `Accounts`

## Page Numbering Block

- `3100-3199`: HRM Core
- `3200-3299`: Payroll
- `3300-3399`: Accounts
- `3400-3499`: Cash and Bank

## Page 3101 - Employee Master

- `Page Type`: Report + Form
- `Primary Table`: `hr_employees`
- `Primary Key Item`: `P3101_EMPLOYEE_ID`

### Regions

- employee list
- employee identity
- employment details
- payroll details
- banking details
- assignment summary

### Main Items

- `P3101_EMPLOYEE_ID`
- `P3101_EMPLOYEE_CODE`
- `P3101_FULL_NAME`
- `P3101_NATIONALITY_CODE`
- `P3101_NATIONAL_ID_NO`
- `P3101_PASSPORT_NO`
- `P3101_VISA_TYPE`
- `P3101_DATE_OF_JOINING`
- `P3101_DEPARTMENT_ID`
- `P3101_DESIGNATION`
- `P3101_EMPLOYEE_CATEGORY`
- `P3101_SKILL_CATEGORY`
- `P3101_BRANCH_ID`
- `P3101_DEFAULT_PROJECT_ID`
- `P3101_BASIC_SALARY`
- `P3101_HOUSING_ALLOWANCE`
- `P3101_TRANSPORT_ALLOWANCE`
- `P3101_OTHER_ALLOWANCE`
- `P3101_BANK_PARTY_ID`
- `P3101_BANK_ACCOUNT_NO`
- `P3101_OVERTIME_ELIGIBLE`
- `P3101_STATUS_CODE`

## Page 3102 - Employee Assignment History

- `Page Type`: Master Form + Interactive Grid
- `Primary Tables`: `hr_employees`, `hr_employee_assignments`

### Grid Columns

- `PROJECT_ID`
- `BRANCH_ID`
- `ASSIGNMENT_START_DATE`
- `ASSIGNMENT_END_DATE`
- `IS_PRIMARY`

## Page 3103 - Attendance Import

- `Page Type`: Wizard
- `Source`: staged import/manual review

### Steps

- source selection
- upload or select integration batch
- preview
- exception review
- confirm load

## Page 3104 - Attendance Register

- `Page Type`: Form + Interactive Grid
- `Primary Table`: `hr_attendance`

### Header Filters

- company
- branch
- project
- attendance month
- employee

### Grid Columns

- `ATTENDANCE_DATE`
- `SHIFT_CODE`
- `IN_TIME`
- `OUT_TIME`
- `NORMAL_HOURS`
- `OVERTIME_HOURS`
- `ATTENDANCE_STATUS`
- `ATTENDANCE_SOURCE`

## Page 3105 - Leave Request

- `Page Type`: Form
- `Primary Table`: `hr_leave_requests`
- `Primary Key Item`: `P3105_LEAVE_REQUEST_ID`

### Core Items

- `P3105_LEAVE_REQUEST_ID`
- `P3105_EMPLOYEE_ID`
- `P3105_LEAVE_TYPE_CODE`
- `P3105_REQUEST_DATE`
- `P3105_START_DATE`
- `P3105_END_DATE`
- `P3105_TOTAL_DAYS`
- `P3105_COVERING_EMPLOYEE_ID`
- `P3105_REMARKS`
- `P3105_STATUS_CODE`

### Processes

- Automatic Row Fetch
- Automatic Row Processing (DML)
- Before Submit:
  - derive `P3105_TOTAL_DAYS`
- On submit action:
  - call `pkg_leave.submit_leave_request` when moving from `DRAFT` to `SUBMITTED`
- On approval completion:
  - call `pkg_leave.refresh_leave_balance`

## Page 3106 - Leave Balance Register

- `Page Type`: Report + Form
- `Primary Table`: `hr_leave_balances`

### Items

- `P3106_LEAVE_BALANCE_ID`
- `P3106_EMPLOYEE_ID`
- `P3106_LEAVE_TYPE_CODE`
- `P3106_BALANCE_AS_OF`
- `P3106_OPENING_BALANCE`
- `P3106_EARNED_DAYS`
- `P3106_USED_DAYS`
- `P3106_CLOSING_BALANCE`

## Page 3107 - HR Approval Workbench

- `Page Type`: Workbench
- `Primary Table`: `wf_approval_transactions`
- `Default Use`: leave approvals and future HR approvals

### Filters

- workflow code
- approval status
- approver user
- entity name
- date range

### Actions

- approve
- reject
- return
- open source document

## Page 3201 - Payroll Run

- `Page Type`: Wizard
- `Primary Table`: `hr_payroll_runs`

### Steps

- parameters
- generate
- review summary
- submit for approval

### Items

- `P3201_PAYROLL_RUN_ID`
- `P3201_COMPANY_ID`
- `P3201_PAYROLL_MONTH`
- `P3201_RUN_TYPE`
- `P3201_STATUS_CODE`
- `P3201_POSTED_FLAG`

## Page 3202 - Payroll Line Review

- `Page Type`: Master Form + Interactive Grid
- `Primary Tables`: `hr_payroll_runs`, `hr_payroll_lines`

### Grid Columns

- `EMPLOYEE_ID`
- `PROJECT_ID`
- `BASIC_AMOUNT`
- `ALLOWANCE_AMOUNT`
- `OVERTIME_AMOUNT`
- `DEDUCTION_AMOUNT`
- `NET_AMOUNT`

## Page 3203 - Overtime Approval

- `Page Type`: Approval Workbench

### Summary

- project
- month
- employee count
- total overtime

## Page 3301 - Chart of Accounts

- `Page Type`: Tree + Form
- `Primary Table`: `fin_account_heads`

### Items

- `P3301_ACCOUNT_ID`
- `P3301_COMPANY_ID`
- `P3301_ACCOUNT_CODE`
- `P3301_ACCOUNT_NAME`
- `P3301_PARENT_ACCOUNT_ID`
- `P3301_ACCOUNT_TYPE`
- `P3301_NORMAL_BALANCE`
- `P3301_POSTING_ALLOWED`

## Page 3302 - Journal Voucher

- `Page Type`: Master Form + Interactive Grid
- `Primary Tables`: `fin_vouchers`, `fin_voucher_lines`

### Header Items

- `P3302_VOUCHER_ID`
- `P3302_COMPANY_ID`
- `P3302_BRANCH_ID`
- `P3302_VOUCHER_NO`
- `P3302_VOUCHER_DATE`
- `P3302_VOUCHER_TYPE`
- `P3302_STATUS_CODE`
- `P3302_PROJECT_ID`
- `P3302_NARRATION`

### Grid Columns

- `LINE_NO`
- `ACCOUNT_ID`
- `COST_CENTER_ID`
- `COST_CODE_ID`
- `PROJECT_ID`
- `DEBIT_AMOUNT`
- `CREDIT_AMOUNT`
- `LINE_DESCRIPTION`

## Page 3303 - AP Invoice

- `Page Type`: Header + Lines
- `Primary Tables`: `fin_ap_invoices`, `fin_ap_invoice_lines`

### Items

- `P3303_AP_INVOICE_ID`
- `P3303_COMPANY_ID`
- `P3303_SUPPLIER_PARTY_ID`
- `P3303_INVOICE_NO`
- `P3303_INVOICE_DATE`
- `P3303_DUE_DATE`
- `P3303_PROJECT_ID`
- `P3303_PAYMENT_TERMS`
- `P3303_CURRENCY_CODE`
- `P3303_EXCHANGE_RATE`
- `P3303_STATUS_CODE`
- `P3303_REMARKS`

### Grid Columns

- `LINE_NO`
- `ACCOUNT_ID`
- `PROJECT_ID`
- `COST_CENTER_ID`
- `COST_CODE_ID`
- `DESCRIPTION`
- `QTY`
- `UNIT_RATE`
- `LINE_AMOUNT`
- `TAX_AMOUNT`

### Processes

- header DML on `fin_ap_invoices`
- line IG DML on `fin_ap_invoice_lines`
- on submit for approval:
  - create workflow rows through `pkg_workflow.initialize_workflow`
- on post:
  - call `pkg_fin_docs.post_ap_invoice`

## Page 3304 - AR Invoice

- `Page Type`: Header + Lines
- `Primary Tables`: `fin_ar_invoices`, `fin_ar_invoice_lines`

### Header Items

- `P3304_AR_INVOICE_ID`
- `P3304_COMPANY_ID`
- `P3304_CUSTOMER_PARTY_ID`
- `P3304_INVOICE_NO`
- `P3304_INVOICE_DATE`
- `P3304_DUE_DATE`
- `P3304_PROJECT_ID`
- `P3304_BILLING_BASIS`
- `P3304_CURRENCY_CODE`
- `P3304_STATUS_CODE`
- `P3304_REMARKS`

### Grid Columns

- `LINE_NO`
- `ACCOUNT_ID`
- `DESCRIPTION`
- `QTY`
- `UNIT_RATE`
- `LINE_AMOUNT`
- `TAX_AMOUNT`

### Processes

- header DML on `fin_ar_invoices`
- line IG DML on `fin_ar_invoice_lines`
- on post:
  - call `pkg_fin_docs.post_ar_invoice`

## Page 3305 - Finance Approval Workbench

- `Page Type`: Workbench
- `Primary Table`: `wf_approval_transactions`
- `Default Use`: AP, AR, and future voucher approvals

### Filters

- workflow code
- entity name
- approval status
- approver user
- company
- branch

## Page 3401 - Bank Account Setup

- `Page Type`: Report + Form
- `Primary Table`: `fin_bank_accounts`

### Items

- `P3401_BANK_ACCOUNT_ID`
- `P3401_COMPANY_ID`
- `P3401_BANK_PARTY_ID`
- `P3401_ACCOUNT_ID`
- `P3401_ACCOUNT_NAME`
- `P3401_IBAN_NO`
- `P3401_ACCOUNT_NO`
- `P3401_CURRENCY_CODE`
- `P3401_DIRECT_FEED_ENABLED`
- `P3401_FEED_PROVIDER`
- `P3401_RECONCILIATION_RULE_SET`

## Page 3402 - Bank Statement Import

- `Page Type`: Wizard
- `Primary Table`: `fin_bank_statements`

## Page 3403 - Bank Reconciliation Workbench

- `Page Type`: Split Workbench
- `Primary Tables`: `fin_bank_statements`, `fin_reconciliation_matches`

### Regions

- unreconciled statement lines
- candidate ledger lines
- match summary
- adjustment action panel
