# Deployment Runbook

## Objective

Provide the exact recommended order to build the Mustaqeem ERP foundation in Oracle Database and Oracle APEX.

## Prerequisites

- Oracle Database 19c or above
- Oracle APEX workspace created
- developer schema/user created with required privileges
- ORDS configured if APIs are planned
- application file access path agreed for attachments and exports

## Recommended Execution Order

### 1. Database Schema

Run:

1. [db/schema.sql](/D:/Music/Blupoint/Mustaqeem/db/schema.sql)
2. [db/packages.sql](/D:/Music/Blupoint/Mustaqeem/db/packages.sql)
3. [db/schema_extensions.sql](/D:/Music/Blupoint/Mustaqeem/db/schema_extensions.sql)
4. [db/packages_extensions.sql](/D:/Music/Blupoint/Mustaqeem/db/packages_extensions.sql)

Expected result:

- tables created
- views created
- packages compiled
- extension objects created

Validation checks:

- no invalid tables/views/packages
- key PM package procedures compile
- sample views query successfully
- extension tables compile and are queryable

### 2. Seed Data

Run:

1. [db/seed_data.sql](/D:/Music/Blupoint/Mustaqeem/db/seed_data.sql)
2. [db/seed_data_extensions.sql](/D:/Music/Blupoint/Mustaqeem/db/seed_data_extensions.sql)

Expected result:

- base roles and users loaded
- company, branches, departments, cost codes, activities loaded
- sample projects and employees loaded
- PM demo data loaded
- inventory and finance sample data loaded

Validation checks:

- `sec_users` contains pilot users
- `pm_projects` contains `MP-001` and `CP-001`
- `pm_tenders` contains `TDR-2026-001`
- `pm_site_tasks` contains sample tasks
- `fin_vouchers` contains posted sample JV

### 3. Shared APEX Components

Create first:

1. authentication scheme
2. authorization schemes
3. navigation menu
4. shared LOVs
5. shared validations
6. shared page processes or process snippets

Reference:

- [apex/implementation/project-management-shared-components.md](/D:/Music/Blupoint/Mustaqeem/apex/implementation/project-management-shared-components.md)
- [apex/implementation/finance-hrm-shared-components.md](/D:/Music/Blupoint/Mustaqeem/apex/implementation/finance-hrm-shared-components.md)
- [apex/implementation/supplychain-assets-gate-shared-components.md](/D:/Music/Blupoint/Mustaqeem/apex/implementation/supplychain-assets-gate-shared-components.md)

### 4. APEX Build Order by Module

Recommended page creation sequence:

1. Setup masters and security pages
2. Project Management pages
3. HRM and Payroll pages
4. Finance and Cash/Bank pages
5. Inventory and Procurement pages
6. Fixed Assets pages
7. Gate pages
8. Dashboards and reports

### 5. Page Build References

Use these artifacts during APEX construction:

- Project Management:
  - [apex/implementation/project-management-phase-02-pages.md](/D:/Music/Blupoint/Mustaqeem/apex/implementation/project-management-phase-02-pages.md)
  - [apex/implementation/project-management-page-process-flows.md](/D:/Music/Blupoint/Mustaqeem/apex/implementation/project-management-page-process-flows.md)
  - [apex/implementation/project-management-page-properties.md](/D:/Music/Blupoint/Mustaqeem/apex/implementation/project-management-page-properties.md)
  - [apex/implementation/project-management-condition-matrix.md](/D:/Music/Blupoint/Mustaqeem/apex/implementation/project-management-condition-matrix.md)
- Finance and HRM:
  - [apex/implementation/finance-hrm-pages.md](/D:/Music/Blupoint/Mustaqeem/apex/implementation/finance-hrm-pages.md)
  - [apex/implementation/finance-hrm-process-flows.md](/D:/Music/Blupoint/Mustaqeem/apex/implementation/finance-hrm-process-flows.md)
  - [apex/implementation/finance-hrm-page-properties.md](/D:/Music/Blupoint/Mustaqeem/apex/implementation/finance-hrm-page-properties.md)
  - [apex/implementation/finance-hrm-condition-matrix.md](/D:/Music/Blupoint/Mustaqeem/apex/implementation/finance-hrm-condition-matrix.md)
- Inventory / Procurement / Fixed Assets / Gate:
  - [apex/implementation/supplychain-assets-gate-pages.md](/D:/Music/Blupoint/Mustaqeem/apex/implementation/supplychain-assets-gate-pages.md)
  - [apex/implementation/supplychain-assets-gate-process-flows.md](/D:/Music/Blupoint/Mustaqeem/apex/implementation/supplychain-assets-gate-process-flows.md)
  - [apex/implementation/supplychain-assets-gate-page-properties.md](/D:/Music/Blupoint/Mustaqeem/apex/implementation/supplychain-assets-gate-page-properties.md)
  - [apex/implementation/supplychain-assets-gate-condition-matrix.md](/D:/Music/Blupoint/Mustaqeem/apex/implementation/supplychain-assets-gate-condition-matrix.md)
- Extension document pages:
  - [apex/implementation/extension-page-build-checklist.md](/D:/Music/Blupoint/Mustaqeem/apex/implementation/extension-page-build-checklist.md)

### 6. Post-Build Validation

Run these business checks:

1. Create and edit one marketing opportunity.
2. Move it to tendering.
3. Save tender costing and calculate scenarios.
4. Create one employee and assignment.
5. Generate one payroll run.
6. Create and post one journal voucher.
7. Enter one goods receipt and one material issue.
8. Update one site task and verify progress rollup.
9. Import one bank statement and open reconciliation workbench.

### 7. UAT Readiness

Before UAT:

- freeze numbering rules
- load branch-specific users
- confirm authorization schemes
- verify pilot seed data
- prepare printable layouts
- prepare backup/rollback snapshot

### 8. Go-Live Notes

- use a fresh production schema migration script rather than reusing pilot seed blindly
- replace pilot users and sample financial transactions
- disable or archive sample PM, stock, and voucher data
