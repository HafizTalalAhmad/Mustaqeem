# Form Standards

## 1. Shared Page Patterns

### Master Form Pattern

Use for:

- company
- branch
- department
- cost center
- cost code
- activity
- bank
- warehouse
- simple setup masters

Page structure:

- left region: list or search report
- right region: form
- footer buttons: `Create`, `Save`, `Submit`, `Cancel`, `Delete`

Standard fields:

- code
- name
- description
- active flag
- effective from
- effective to
- remarks

Standard validations:

- code required
- name required
- code unique
- inactive records cannot be selected in future transactions

### Transaction Header + Lines Pattern

Use for:

- budgets
- vouchers
- purchase requisitions
- POs
- GRNs
- invoices
- gate passes

Page structure:

- header region
- line detail interactive grid
- attachment region
- workflow history region
- posting or approval action region

Standard validations:

- mandatory header dimensions
- at least one line required
- line-level numeric validation
- no submit if totals mismatch

### Approval Workbench Pattern

Use for:

- overtime approval
- budget approval
- payroll approval
- reconciliation approval
- gate pass approval

Page structure:

- summary header
- items awaiting approval
- approval note
- action buttons

Standard buttons:

- `Approve`
- `Reject`
- `Return`
- `View Attachments`

## 2. Standard APEX Item Guidance

- use popup LOV for project, employee, vendor, client, account, and item references
- use select list only for short fixed domains
- use display-only fields for derived totals and statuses
- use hidden items for internal IDs and workflow flags
- use shuttle or checkbox group for role assignment only

## 3. Standard Region Naming

- `R_HDR_*` for header regions
- `R_DTL_*` for detail regions
- `R_ATT_*` for attachments
- `R_WF_*` for workflow history
- `R_SUM_*` for summary panels
- `R_FTR_*` for totals and footer actions

## 4. Standard Buttons

- `BTN_CREATE`
- `BTN_SAVE_DRAFT`
- `BTN_SUBMIT`
- `BTN_APPROVE`
- `BTN_REJECT`
- `BTN_POST`
- `BTN_CANCEL_DOC`
- `BTN_PRINT`

## 5. Common Validations Across ERP

- company must belong to the user access scope
- branch must belong to selected company
- project must be active when selected on transactions
- date must fall in an open financial period for finance postings
- attachment required when configured for selected document type
- rejected or cancelled documents cannot be edited except by authorized users

## 6. Common Dynamic Actions

- project selection defaults branch, cost center, client, and billing method when relevant
- employee selection defaults department, project, and payroll bank
- bank account selection displays GL mapping and currency
- voucher type selection changes visible fields and line defaults
- project type selection toggles `Manpower` and `Contracting` regions
