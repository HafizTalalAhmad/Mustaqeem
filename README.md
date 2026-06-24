# Mustaqeem Construction ERP

Oracle APEX based ERP foundation for a construction company with strong project-centric reporting and deep integration between Project Management, HRM, Accounts, Inventory, Fixed Assets, Gate operations, and Cash/Bank.

## Vision

This solution is designed for two construction operating models:

- `Manpower Projects`: labor supply, attendance, payroll recovery, client billing by worker/category/hour/day/month.
- `Contracting Projects`: BOQ, subcontracting, material consumption, work progress, IPC/billing, retention, and project profitability.

The platform is intended to:

- Run on Oracle Database with Oracle APEX as the primary web application framework.
- Support future mobile apps for site attendance and approvals.
- Integrate with external banking, payroll, biometric, government, procurement, and document platforms through APIs.
- Expose well-governed data and service endpoints for AI agents and automation.

## Solution Scope

- Project Management
- HRM and Payroll
- Inventory and Procurement
- Fixed Assets
- Gate / Yard / Vehicle Movement
- Cash and Bank
- Financial Accounting
- Setup / Masters / Controls
- Reporting / Dashboards / Approvals / Audit
- API and Agent Integration Layer

## Repository Structure

- [docs/solution-architecture.md](docs/solution-architecture.md)
- [docs/module-functional-requirements.md](docs/module-functional-requirements.md)
- [docs/implementation-roadmap.md](docs/implementation-roadmap.md)
- [docs/phase-delivery-plan.md](docs/phase-delivery-plan.md)
- [apex/application-blueprint.md](apex/application-blueprint.md)
- [apex/forms/README.md](apex/forms/README.md)
- [apex/implementation/README.md](apex/implementation/README.md)
- [apex/implementation/project-management-page-process-flows.md](apex/implementation/project-management-page-process-flows.md)
- [apex/implementation/project-management-page-properties.md](apex/implementation/project-management-page-properties.md)
- [apex/implementation/finance-hrm-pages.md](apex/implementation/finance-hrm-pages.md)
- [apex/implementation/supplychain-assets-gate-pages.md](apex/implementation/supplychain-assets-gate-pages.md)
- [apex/implementation/apex-developer-build-checklist.md](apex/implementation/apex-developer-build-checklist.md)
- [apex/implementation/extension-page-build-checklist.md](apex/implementation/extension-page-build-checklist.md)
- [db/schema.sql](db/schema.sql)
- [db/schema_extensions.sql](db/schema_extensions.sql)
- [db/packages.sql](db/packages.sql)
- [db/packages_extensions.sql](db/packages_extensions.sql)
- [db/seed_data.sql](db/seed_data.sql)
- [db/seed_data_extensions.sql](db/seed_data_extensions.sql)
- [docs/deployment-runbook.md](docs/deployment-runbook.md)
- [docs/future-objects-roadmap.md](docs/future-objects-roadmap.md)

## Recommended Delivery Approach

1. Build core setup, security, chart of accounts, projects, employees, and financial posting engine.
2. Add manpower attendance, payroll, project cost capture, procurement, inventory, and bank reconciliation.
3. Expand into fixed assets, gate operations, subcontracting, advanced dashboards, API integrations, and mobile.

## Phase-by-Phase Build Pack

- [Phase 1 - Foundation and Control Layer](docs/phases/phase-01-foundation.md)
- [Phase 2 - Project, HRM, Payroll, and Finance Core](docs/phases/phase-02-core-operations.md)
- [Phase 3 - Inventory, Procurement, Fixed Assets, and Gate](docs/phases/phase-03-operations-control.md)
- [Phase 4 - Integrations, Subcontracting, Billing, and Mobile Readiness](docs/phases/phase-04-integrations-mobile.md)
- [Phase 5 - Analytics, Forecasting, and Optimization](docs/phases/phase-05-analytics-optimization.md)

## Sample Data

Use [db/seed_data.sql](db/seed_data.sql) after the schema and packages are created to load a pilot dataset for:

- roles and users
- company, branches, departments, cost centers, cost codes, and activities
- customers, vendors, subcontractors, and banks
- bank accounts and chart of accounts samples
- manpower and contracting projects
- employees and assignments
- marketing opportunities and follow-ups
- tenders, scenario costing, submission, and approvals
- operations snapshots, site tasks, progress, issues, inspections, and daily logs
- warehouses, items, stock movements, vouchers, and bank statement samples

## Reference Direction

The solution direction draws inspiration from:

- Oracle ERP / Oracle APEX patterns for enterprise workflows
- Odoo for operational module breadth and usability
- QuickBooks and Xero for streamlined finance and bank reconciliation concepts
- SAP for control, project costing, auditability, and enterprise master data discipline
