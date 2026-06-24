# Extension Page Build Checklist

Use this checklist when building the new document-driven pages introduced by `schema_extensions.sql`.

## HRM Extension Pages

- `3105` Leave Request
  - create form region on `hr_leave_requests`
  - compute total days from start and end date
  - make status read-only after submission
  - add submit button that calls `pkg_leave.submit_leave_request`
  - show related workflow transactions region
- `3106` Leave Balance Register
  - create report and maintenance form on `hr_leave_balances`
  - expose opening, earned, used, and closing days
  - make closing balance display-only
- `3107` HR Approval Workbench
  - create interactive report on `wf_approval_transactions`
  - filter to `HR_LEAVE_REQUESTS`
  - add approve, reject, and return actions
  - branch back to source leave document

## Finance Extension Pages

- `3303` AP Invoice
  - create header form on `fin_ap_invoices`
  - create editable grid on `fin_ap_invoice_lines`
  - add totals region for net, tax, and gross
  - add approval-initiation button if approval is enabled
  - add post button that calls `pkg_fin_docs.post_ap_invoice`
- `3304` AR Invoice
  - create header form on `fin_ar_invoices`
  - create editable grid on `fin_ar_invoice_lines`
  - add totals region for billing amount and tax
  - add post button that calls `pkg_fin_docs.post_ar_invoice`
- `3305` Finance Approval Workbench
  - create report on `wf_approval_transactions`
  - filter to finance entity names
  - add navigation to AP and AR pages by entity key

## Procurement Extension Pages

- `4201` Purchase Requisition
  - create header form on `pr_requisition_headers`
  - create editable grid on `pr_requisition_lines`
  - calculate estimated amount from qty and rate
  - add submit button that calls `pkg_workflow.initialize_workflow`
- `4203` Procurement Approval Workbench
  - create report on `wf_approval_transactions`
  - filter to `PR_REQUISITION_HEADERS`
  - add open-document action to `4201`
- `4204` Purchase Order
  - create header form on `pr_purchase_orders`
  - create editable grid on `pr_purchase_order_lines`
  - add create-from-requisition action
  - wire create-from-requisition to `pkg_procurement.create_purchase_order_from_requisition`

## Inventory and Assets Extension Pages

- `4301` Goods Receipt Note
  - create header form on `pr_goods_receipt_headers`
  - create editable grid on `pr_goods_receipt_lines`
  - show linked purchase order summary
  - add post button that calls `pkg_procurement.post_goods_receipt`
- `4402` Depreciation Run
  - create wizard header on `fa_depreciation_runs`
  - add review grid on `fa_depreciation_lines`
  - add calculate button that calls `pkg_assets_ext.calculate_depreciation_run`
  - prevent manual line edits after calculation

## Shared Requirements

- add LOVs for employee, supplier, customer, project, branch, department, item, cost center, and cost code
- add status display badges for draft, submitted, approved, posted, rejected, and cancelled
- add attachments region where document evidence is needed
- add audit region for created and updated details when available
- add authorization rules so only approvers can act in workbench pages
