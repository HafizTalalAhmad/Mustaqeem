# APEX Developer Build Checklist

Use this checklist during actual Oracle APEX page construction.

## 1. Shared App Setup

- create authentication scheme
- create authorization schemes by module
- create navigation menu groups
- create shared LOVs
- create shared validations
- create shared process snippets
- configure global success and error messaging

## 2. Setup and Security Pages

- build company setup page
- build branch setup page
- build department page
- build cost center page
- build cost code page
- build activity page
- build user management page
- build role mapping page
- verify role-based access

## 3. Project Management Pages

- build pages 2101 to 2405 in numerical order
- create report regions first
- create form regions and DML
- add button branches
- add conditional regions
- add page processes calling `pkg_projects`
- validate move-to-tendering flow
- validate task progress rollup flow

## 4. Finance and HRM Pages

- build `3101` employee master and `3102` assignment history
- build `3103` attendance import and `3104` attendance register
- build `3105` leave request, `3106` leave balance, and `3107` HR approval workbench
- build `3201` payroll run, `3202` payroll line review, and `3203` overtime approval
- build `3301` chart of accounts and `3302` journal voucher
- build `3303` AP invoice, `3304` AR invoice, and `3305` finance approval workbench
- build `3401` bank account setup, `3402` statement import, and `3403` reconciliation workbench
- validate package calls to `pkg_hr`, `pkg_leave`, `pkg_finance`, `pkg_fin_docs`, and `pkg_workflow`

## 5. Inventory, Procurement, Assets, and Gate Pages

- build `4101` item master and `4102` warehouse master
- build `4201` purchase requisition, `4202` RFQ comparison, `4203` procurement approval workbench, and `4204` purchase order
- build `4301` GRN, `4302` material issue, and `4303` stock transfer or adjustment
- build `4401` asset register and `4402` depreciation run
- build `4501` worker entry and exit, `4502` material gate pass, and `4503` equipment movement
- validate stock transaction logic, procurement workflow, depreciation calculation, and gate controls

## 6. Standard Page Build Steps

For each page:

1. create page shell and page number
2. create regions
3. create items/columns
4. assign LOVs
5. set source and default values
6. add validations
7. add dynamic actions
8. add DML/process code
9. add branches
10. test create, edit, view, and restricted-state behavior

## 7. Validation Checklist Per Page

- create mode works
- edit mode works
- read-only conditions work
- role restriction works
- required fields enforce correctly
- LOV filters return expected values
- branch after save is correct
- success message is meaningful

## 8. Cross-Module Validation

- project LOVs available where needed
- employee assignments visible in site and payroll pages
- project cost dimensions visible in finance and stock pages
- bank mappings visible in cash/bank pages
- attachments work on target pages

## 9. UAT Build Readiness

- seed data loaded
- pilot users ready
- all referenced pages created
- no invalid SQL in page regions/processes
- no missing authorization schemes

## 10. Extension Package Validation

- `3105` submit action calls `pkg_leave.submit_leave_request`
- `3107` approval actions update `wf_approval_transactions`
- `3303` post action calls `pkg_fin_docs.post_ap_invoice`
- `3304` post action calls `pkg_fin_docs.post_ar_invoice`
- `4201` submit action initializes procurement workflow through `pkg_workflow.initialize_workflow`
- `4204` create-from-requisition action calls `pkg_procurement.create_purchase_order_from_requisition`
- `4301` post action calls `pkg_procurement.post_goods_receipt`
- `4402` calculate action calls `pkg_assets_ext.calculate_depreciation_run`
