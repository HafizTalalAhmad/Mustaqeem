# Module Functional Requirements

## 1. Setup and Masters

Required forms:

- Company Setup
- Branch Setup
- Business Unit Setup
- Department Setup
- Designation Setup
- Project Type Setup
- Project Category Setup
- Cost Center Setup
- Cost Code Setup
- Activity Setup
- Warehouse Setup
- Location Setup
- UOM Setup
- Tax Setup
- Currency Setup
- Exchange Rate Setup
- Payment Terms Setup
- Approval Matrix Setup
- Document Type Setup
- Numbering Series Setup
- Holiday Calendar Setup
- Shift Setup
- Allowance and Deduction Setup
- Employee Category Setup
- Skill Category Setup
- Bank Setup
- Bank Account Setup
- Vehicle Setup
- Asset Category Setup
- Asset Class Setup
- Leave Type Setup
- Loan Type Setup
- Vendor Setup
- Customer / Client Setup
- Subcontractor Setup

## 2. Project Management Module

### Submodule structure

- `Marketing`: capture available market opportunities, client inquiries, lead sources, project pipeline status, and follow-up actions until the project is either dropped or moved to tendering.
- `Tendering`: receive shortlisted projects from Marketing, prepare costing, compare `Good`, `Middle`, and `Bad` cost scenarios, analyze profit, and decide tender submission value.
- `Operations`: manage awarded projects through budgets, execution planning, coordination, resources, risks, billing, and project controls.
- `Site Work`: manage day-to-day site execution including task allocation, employee assignment, progress updates, site issues, and supervisor follow-up.

### Core forms

- Project Master
- Marketing Opportunity Register
- Marketing Follow-up Log
- Marketing Visit / Meeting Register
- Tender Intake Register
- Tender Costing Sheet
- Tender Profit Analysis
- Tender Submission Register
- Tender Approval Register
- Project Budget
- Budget Revision
- BOQ Master
- Project Activity Plan
- Project Resource Plan
- Project Manpower Plan
- Project Material Plan
- Equipment Deployment Plan
- Subcontract Plan
- Client Contract Register
- Variation Order Register
- Project Billing / IPC
- Project Collections Register
- Project Document Register
- Risk and Issue Register
- Operations Control Panel
- Project Coordination Register
- Project Procurement Request Tracker
- Site Task Allocation
- Site Task Progress Update
- Site Daily Log
- Site Issue and Snag Register
- Site Inspection Register
- Daily Site Progress
- Project Closeout

### Key fields for Project Master

- Project code
- Project name
- Arabic name if needed
- Project type: manpower or contracting
- Client
- Consultant
- Main contractor
- Start date
- End date
- Revised end date
- Contract value
- Currency
- Retention percent
- Performance bond details
- Defect liability period
- Project manager
- Project controller
- Site engineer
- Region
- City
- Site address
- Project status
- Billing method
- Costing method
- WBS level support
- Parent project

### Manpower project specific fields

- Client billing basis
- Timesheet required flag
- Overtime billing policy
- Camp allocation
- Transport allocation
- Billing cycle
- Salary recovery model
- Worker category wise billing rate
- Daily / monthly deployment target

### Contracting project specific fields

- BOQ reference
- Tender value
- Approved budget
- Execution method
- Material issue policy
- Subcontract dependency
- Milestone billing method
- Progress certification cycle
- Retention release terms
- LD clause

### Marketing forms and fields

#### Marketing Opportunity Register

- Opportunity number
- Lead source
- Client
- Consultant
- Project name
- Project type
- Region / city
- Expected project value
- Expected tender date
- Opportunity status
- Probability percent
- Assigned marketing executive
- Competitor notes
- Follow-up next date
- Remarks

#### Marketing Follow-up Log

- Opportunity
- Follow-up date
- Follow-up type
- Contact person
- Discussion summary
- Next action
- Next follow-up date
- Responsible user
- Status change

### Tendering forms and fields

#### Tender Intake Register

- Opportunity reference from Marketing
- Tender number
- Tender received date
- Tender due date
- Bid bond required flag
- Submission type
- Tender coordinator
- Estimator
- Commercial reviewer
- Technical reviewer
- Tender status

#### Tender Costing Sheet

- Tender reference
- Cost code
- Activity
- BOQ item
- Quantity
- Unit
- `Good` cost rate
- `Good` cost amount
- `Middle` cost rate
- `Middle` cost amount
- `Bad` cost rate
- `Bad` cost amount
- Selling rate
- Selling amount
- Remarks

#### Tender Profit Analysis

- Tender reference
- Scenario selector: Good / Middle / Bad
- Direct cost
- Indirect cost
- Overhead allocation
- Risk allowance
- Markup percent
- Tender submission value
- Expected gross profit
- Expected gross profit percent
- Break-even value
- Approval recommendation

### Operations forms and fields

#### Operations Control Panel

- Project
- Project manager
- Project controller
- Current phase
- Baseline budget
- Revised budget
- Cost to date
- Billing to date
- Collections to date
- Resource shortage flag
- Critical risk flag
- Project status note

#### Project Coordination Register

- Project
- Coordination date
- Coordination type
- Internal / external party
- Subject
- Action required
- Responsible owner
- Target date
- Closure status

### Site Work forms and fields

#### Site Task Allocation

- Project
- Site
- Task number
- Task title
- Task type
- Priority
- Assigned employee
- Assigned by
- Planned start date
- Planned end date
- Planned hours
- Related activity
- Related cost code
- Task status
- Instructions

#### Site Task Progress Update

- Task reference
- Progress date
- Employee
- Progress percent
- Work done summary
- Hours spent
- Material used note
- Equipment used note
- Blocker / issue
- Supervisor comment
- Next action

#### Site Daily Log

- Project
- Site
- Log date
- Weather
- Supervisor
- Labor count
- Major activities done
- Material received
- Equipment used
- Safety observations
- Delay note
- General remarks

## 3. HRM and Payroll Module

### Core forms

- Employee Master
- Employee Onboarding
- Employee Document Register
- Visa / Passport Tracking
- Contract and Salary Setup
- Employee Transfer
- Leave Application
- Leave Encashment
- Air Ticket Eligibility
- Loan / Advance Request
- End of Service Settlement
- Timesheet Entry
- Attendance Import
- Shift Roster
- Overtime Approval
- Payroll Process
- Payroll Adjustment
- Payroll Posting

### Key employee fields

- Employee code
- Full name
- Nationality
- Iqama / ID number
- Passport number
- Visa type
- Sponsor details
- Date of joining
- Designation
- Department
- Project
- Site
- Employee category
- Skill category
- Basic salary
- Allowances
- WPS bank account
- Cost to company
- Contract start and end date
- Medical insurance details
- Accommodation type
- Transport eligibility
- Overtime eligibility
- Leave balance
- Status

### Integration requirements

- Attendance to payroll
- Payroll to accounts
- Payroll cost to project costing
- Employee assignment to project and gate access

## 4. Inventory and Procurement Module

### Core forms

- Item Master
- Item Category
- Item Reorder Policy
- Item Opening Balance
- Purchase Requisition
- Request for Quotation
- Supplier Quotation Comparison
- Purchase Order
- Goods Receipt Note
- Purchase Return
- Material Issue Note
- Material Return Note
- Stock Transfer
- Stock Adjustment
- Physical Stock Count
- Project Material Consumption
- Tool Issue Register

### Important item fields

- Item code
- Item name
- Category
- UOM
- Stock item flag
- Asset item flag
- Service item flag
- Preferred supplier
- Standard cost
- Average cost
- Reorder level
- Min and max quantity
- Serial tracking flag
- Batch tracking flag
- Expiry tracking flag

## 5. Fixed Assets Module

Required forms:

- Asset Acquisition
- Asset Capitalization
- Asset Assignment
- Asset Transfer
- Asset Maintenance Log
- Asset Depreciation Run
- Asset Revaluation
- Asset Disposal
- Asset Inventory Verification

Important fields:

- Asset code
- Asset description
- Category
- Class
- Purchase date
- In-service date
- Cost
- Residual value
- Useful life
- Depreciation method
- Project assignment
- Employee custodian
- Location
- Serial number
- Warranty details
- Insurance details

## 6. Gate Module

Required forms:

- Gate Pass Type Setup
- Inward Vehicle Entry
- Outward Vehicle Exit
- Material In Gate Pass
- Material Out Gate Pass
- Visitor Entry
- Worker Entry Log
- Equipment Entry and Exit
- Vehicle Weighment
- Security Incident Log

Purpose:

- Link site access with manpower attendance
- Validate approved material movement
- Record vehicle and equipment movement
- Strengthen stock and asset control at site level

## 7. Cash and Bank Module

Required forms:

- Cash Receipt Voucher
- Cash Payment Voucher
- Bank Receipt Voucher
- Bank Payment Voucher
- Fund Transfer
- PDC Register
- Bank Account Mapping
- Bank Statement Import
- Auto Reconciliation
- Manual Reconciliation
- Bank Charges Entry
- Cash Flow Forecast

Bank integration expectations:

- Support linking external bank feeds/API configurations directly to bank accounts
- Store bank connection profile, API token metadata, statement source, import frequency, and reconciliation rules
- Allow hybrid import by API, file upload, and manual entry

## 8. Financial Accounting Module

Required forms:

- Chart of Accounts
- Opening Balances
- Journal Voucher
- Recurring Journal
- AP Invoice
- AP Credit Note
- AR Invoice
- AR Credit Note
- Debit Note / Credit Note
- Customer Receipt
- Supplier Payment
- Intercompany Transaction
- Period Close
- Year Close

Required reports:

- Trial Balance
- General Ledger
- Sub Ledger
- Profit and Loss
- Balance Sheet
- Cash Flow
- AP Aging
- AR Aging
- Project-wise P&L
- Cost center-wise expense

## 9. Reporting and Dashboards

Must include:

- Project profitability dashboard
- Budget vs actual dashboard
- Labor deployment and attendance dashboard
- Payroll cost by project
- Inventory aging and slow-moving stock
- Asset utilization dashboard
- Cash and bank dashboard
- Receivables and payables dashboard
- Executive dashboard by company / branch / project

## 10. Attachments and Documents

All major transactions should support:

- document attachment
- approval notes
- revision history
- printed output
- audit trail
