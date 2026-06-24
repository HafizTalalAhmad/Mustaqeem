# Solution Architecture

## 1. Platform Stack

- `Database`: Oracle Database 19c or above
- `Application`: Oracle APEX
- `Logic`: PL/SQL packages, database views, REST-enabled SQL or ORDS
- `Reporting`: APEX Interactive Reports, Interactive Grids, Classic Reports, dashboards, printable layouts
- `Integrations`: REST/SOAP APIs, SFTP drops, webhook consumers, biometric devices, banking interfaces
- `Identity`: APEX authentication with role-based authorization, optional SSO via SAML/OAuth2

## 2. Architecture Principles

- `Project-first`: every cost, revenue, manpower movement, asset usage, and inventory issue can be tagged to project, subproject, cost code, and activity.
- `Single source of truth`: shared master data across HRM, Projects, Procurement, and Accounts.
- `Controlled posting`: operational transactions feed accounting through a posting engine with traceability.
- `Multi-entity ready`: support company, branch, project, site, warehouse, and department structures.
- `Audit by default`: status workflow, maker-checker, document attachment, change log, and posting log.
- `API ready`: internal packages and integration tables designed to be safely consumed by external apps and agents.

## 3. Logical Layers

### Presentation Layer

- APEX desktop web app
- Later mobile app for site worker attendance, leave, claims, approvals, and supervisor actions

### Application Layer

- Setup and administration
- Marketing and opportunity pipeline
- Tendering and scenario costing
- Operations modules
- Site work management
- Approval workflows
- Financial posting engine
- Reporting and analytics

### Data Layer

- Master tables
- Transaction tables
- Workflow tables
- Pipeline tables for marketing and tendering
- Site execution tables for tasks, issues, inspections, and daily logs
- Document metadata
- Interface and staging tables
- Reporting views and materialized views

## 4. Core Cross-Module Dimensions

These dimensions should be available across all key transactions:

- Company
- Branch
- Business unit
- Department
- Project
- Subproject / Block / Zone
- Cost center
- Cost code
- Activity
- Employee
- Vendor / Customer
- Asset
- Warehouse
- Vehicle
- Currency
- Tax profile

## 5. Security Model

Suggested application roles:

- `ERP_SUPER_ADMIN`
- `FINANCE_MANAGER`
- `FINANCE_EXECUTIVE`
- `PROJECT_MANAGER`
- `PROJECT_CONTROLLER`
- `SITE_ENGINEER`
- `HR_MANAGER`
- `HR_EXECUTIVE`
- `PAYROLL_OFFICER`
- `PROCUREMENT_MANAGER`
- `STORE_KEEPER`
- `ASSET_CONTROLLER`
- `GATE_OFFICER`
- `CASHIER`
- `APPROVER_LEVEL_1`
- `APPROVER_LEVEL_2`
- `AUDITOR_VIEW`
- `API_CLIENT`

## 6. Workflow Model

Standard workflow statuses:

- Draft
- Submitted
- Under Review
- Approved
- Rejected
- Returned
- Posted
- Closed
- Cancelled

High-value transactions should support maker-checker:

- Journal vouchers
- Payments
- Bank reconciliation adjustments
- Employee onboarding and salary changes
- Purchase orders
- Inventory adjustments
- Asset capitalization and disposal
- Project budget revisions

## 7. Reporting Strategy

Reporting is split into:

- `Operational reports`: attendance, material receipt, gate passes, asset movements
- `Project reports`: budget vs actual, manpower deployment, project P&L, WIP, progress billing
- `HR reports`: headcount, visa/passport expiry, leave balance, payroll summary
- `Finance reports`: TB, P&L, balance sheet, aging, cash flow, bank reconciliation
- `Management dashboards`: project health, labor productivity, cash position, overdue approvals

## 8. Integration and Agent Readiness

Design the ERP with:

- API credentials per client/application
- event log tables
- outbound queue tables
- inbound staging tables
- idempotency keys for external imports
- API audit trail
- AI-safe reporting views with masked confidential fields where needed
