# Oracle APEX Application Blueprint

## Application Outline

- `App Name`: Mustaqeem Construction ERP
- `Workspace`: construction_erp
- `Authentication`: APEX accounts first, SSO-ready
- `Theme`: Universal Theme with responsive desktop-first design and mobile-friendly forms

## Navigation Groups

- Home
- Setup
- Projects
- HRM
- Payroll
- Procurement
- Inventory
- Fixed Assets
- Gate
- Cash and Bank
- Accounts
- Reports
- Administration
- Integrations

## Suggested Page Map

### Home

- Dashboard Home
- Pending Approvals
- Alerts and Notifications
- Quick Actions

### Setup

- Companies
- Branches
- Departments
- Cost Centers
- Cost Codes
- Activities
- UOM
- Taxes
- Currencies
- Exchange Rates
- Approval Matrix
- Number Series
- Banks
- Warehouses
- Leave Types
- Shifts

### Projects

- Project List
- Project Form
- Marketing Opportunity Register
- Marketing Follow-up Tracker
- Marketing Visit Register
- Tender Intake Register
- Tender Costing Sheet
- Tender Profit Analysis
- Tender Submission Register
- Project Budget
- BOQ
- Manpower Plan
- Resource Plan
- Operations Control Panel
- Project Coordination Register
- Site Task Allocation
- Site Task Progress Update
- Site Daily Log
- Daily Progress
- Variation Orders
- Billing / IPC
- Project Cost Dashboard
- Project P&L

### HRM / Payroll

- Employee List
- Employee Form
- Employee Assignment History
- Employee Documents
- Attendance Import
- Attendance Review
- Leave Management
- Loan and Advance
- Overtime Approval
- Payroll Run
- Payroll Posting Log

### Procurement / Inventory

- Item Master
- Purchase Requisition
- RFQ
- Quotation Comparison
- Purchase Order
- GRN
- Material Issue
- Stock Transfer
- Stock Count
- Inventory Dashboard

### Fixed Assets

- Asset Register
- Asset Assignment
- Maintenance Log
- Depreciation Run
- Asset Disposal

### Gate

- Visitor Entry
- Worker Entry
- Vehicle Entry
- Material In/Out
- Equipment Movement

### Cash / Bank / Accounts

- COA
- Journal Voucher
- AP Invoices
- AR Invoices
- Receipts
- Payments
- Fund Transfer
- Bank Statement Import
- Reconciliation Workbench
- Financial Reports

### Reports

- Interactive reports by module
- dashboard cards and charts
- printable statements and registers

### Integrations

- API Clients
- Webhook Logs
- Import Jobs
- Outbound Queue
- Error Queue

## Form Design Guidelines

- Use master-detail pages for projects, employees, vendors, and assets.
- Use interactive grids for detail lines like BOQ items, payroll components, and stock lines.
- Add LOV-backed validated fields for all master references.
- Make project, cost center, and company fields visible on finance and inventory transactions.
- Use conditional regions to separate `Manpower Project` fields from `Contracting Project` fields.
- Use conditional regions to separate `Marketing`, `Tendering`, `Operations`, and `Site Work` project submodule fields where needed.
- Use smart defaults from user profile, branch, and project assignment where possible.

## Reporting Design

- Use Interactive Reports for operational drilldown.
- Use Interactive Grids for review-and-correct workflows.
- Use chart regions for KPI dashboards.
- Use printable layouts for payslips, invoices, gate passes, and project billing certificates.

## UX Principles

- Keep data entry fast for operations teams.
- Reduce duplicate entry by inheriting project defaults.
- Highlight project status, overdue approvals, and expiring HR documents.
- Separate site-user pages from finance pages to keep the interface focused.
- Design every workflow with desktop and tablet usage in mind.
