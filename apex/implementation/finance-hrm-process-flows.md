# Finance and HRM Process Flows

## Employee Master

- create employee
- save profile
- assign default project
- branch to assignment history if user clicks `Assign Project`

## Attendance Import

- select source and period
- upload file or choose integration batch
- validate exceptions
- confirm load
- branch to attendance register

## Payroll Run

- validate company and month
- call `PROC_CREATE_PAYROLL`
- open generated run
- review lines
- submit for approval
- post after approval

## Journal Voucher

- save draft
- validate debit and credit totals
- submit
- approve
- call `PROC_POST_VOUCHER`

## AP / AR Invoice

- capture header and lines
- validate party and amounts
- save
- if approval is enabled, initialize workflow
- approve from finance workbench
- post through finance process

## Leave Request

- create draft leave request
- validate employee, leave type, and date range
- derive total days
- save
- call `PROC_SUBMIT_LEAVE_REQUEST`
- initialize workflow through `PROC_INIT_HR_WORKFLOW`
- approve or reject in HR approval workbench
- after approval, call `PROC_REFRESH_LEAVE_BALANCE`

## HR Approval Workbench

- filter pending approvals for current approver
- open source document
- capture decision and note
- call approval process
- refresh source page status region

## AP Invoice

- create invoice header
- add line items and tax
- validate at least one line exists
- save draft
- optionally initialize approval workflow
- approve from finance workbench
- call `PROC_POST_AP_INVOICE`
- branch to posted voucher drilldown

## AR Invoice

- create invoice header
- add billing lines
- validate at least one line exists
- save draft
- optionally initialize approval workflow
- approve from finance workbench
- call `PROC_POST_AR_INVOICE`
- branch to posted voucher drilldown

## Bank Statement Import

- select bank account and source
- upload/fetch
- preview rows
- insert statement lines
- branch to reconciliation workbench

## Bank Reconciliation

- review unmatched statement rows
- use auto-match or manual match
- create adjustments if needed
- mark reviewed items
