# Phase 2 - Project, HRM, Payroll, and Finance Core

## Goal

Operationalize the ERP for live project control, workforce tracking, payroll processing, and core finance transactions.

## Business Outcomes

- Site and HR teams can capture attendance and assignment activity.
- Finance can process journals, receipts, payments, AP, and AR.
- Payroll can be generated and linked to project costing.
- Project controllers can compare labor and finance impact by project.

## Included Modules

- Marketing opportunity tracking
- Tender intake and costing
- Tender profit analysis
- Project budget control
- Operations coordination
- Site task management
- Manpower planning
- Attendance
- Leave and overtime
- Payroll
- AP and AR
- Cash and bank transactions
- Journal processing
- Attachments and approvals
- Standard project and finance reports

## Database Scope

Primary objects:

- `pm_marketing_opportunities`
- `pm_marketing_followups`
- `pm_marketing_meetings`
- `pm_tenders`
- `pm_tender_cost_lines`
- `pm_tender_profit_analysis`
- `pm_tender_submissions`
- `pm_tender_approvals`
- `pm_operations_controls`
- `pm_project_coordination`
- `pm_site_tasks`
- `pm_site_task_updates`
- `pm_site_daily_logs`
- `pm_site_issues`
- `pm_site_inspections`
- `pm_project_budgets`
- `pm_project_budget_lines`
- `pm_manpower_plan`
- `hr_attendance`
- `hr_payroll_runs`
- `hr_payroll_lines`
- `fin_vouchers`
- `fin_voucher_lines`
- `fin_bank_statements`
- `fin_reconciliation_matches`

Required PL/SQL packages:

- `pkg_finance`
- `pkg_projects`
- `pkg_hr`

## APEX Pages

### Projects

- Marketing Opportunity Register
- Marketing Follow-up Log
- Tender Intake Register
- Tender Costing Sheet
- Tender Profit Analysis
- Tender Submission Register
- Project Budget Header
- Project Budget Lines
- Budget Revision Wizard
- Operations Control Panel
- Project Coordination Register
- Site Task Allocation
- Site Task Progress Update
- Site Daily Log
- Manpower Plan
- Daily Attendance Review
- Project Cost Summary
- Project P&L

### HRM and Payroll

- Attendance Import
- Attendance Register
- Overtime Approval
- Leave Request
- Payroll Run
- Payroll Line Review
- Payroll Posting Log

### Finance

- Journal Voucher
- Cash Receipt Voucher
- Cash Payment Voucher
- Bank Receipt Voucher
- Bank Payment Voucher
- AP Invoice
- AR Invoice
- Customer Receipt
- Supplier Payment
- Bank Statement Import
- Bank Reconciliation Workbench

## Major Workflows

### Attendance to Payroll

1. Attendance imported or entered.
2. Exceptions reviewed.
3. Overtime approved.
4. Payroll generated.
5. Payroll reviewed and adjusted.
6. Payroll posted to finance and project costing.

### Budget Revision

1. Current budget selected.
2. Revision created by wizard.
3. Lines updated.
4. Approval workflow triggered.
5. Approved revision becomes active budget baseline.

### Marketing to Tendering

1. Marketing registers opportunity.
2. Follow-up history is maintained.
3. Opportunity is shortlisted.
4. Tender team accepts opportunity into tendering.
5. Costing and profit analysis are prepared.
6. Management decides whether to submit the bid.

### Site Task Execution

1. Task is assigned to project employee.
2. Employee or supervisor updates progress.
3. Site issue or blocker is recorded if needed.
4. Supervisor reviews completion status.
5. Progress feeds site and operations reporting.

### Bank Reconciliation

1. Statement imported.
2. Auto-match suggestions generated.
3. Finance reviews unmatched items.
4. Manual matches or adjustments posted.
5. Reconciliation report finalized.

## Key Controls

- payroll cannot post unless run is approved
- voucher posting requires balanced debit and credit
- bank reconciliation adjustments require finance approval
- budget revision should preserve prior revision history
- attendance source must be traceable as manual, import, biometric, or mobile
- tender costing should preserve `Good`, `Middle`, and `Bad` scenario values
- site tasks should keep assignment and progress history

## Reports in Phase 2

- budget vs actual by cost code
- opportunity pipeline report
- tender win/loss report
- tender profit comparison by scenario
- operations coordination tracker
- site task status report
- site productivity by employee
- manpower plan vs attendance
- attendance exception report
- overtime summary
- payroll summary by project
- trial balance
- voucher register
- cash book
- bank book
- bank reconciliation statement
- AP aging
- AR aging
- project cost summary

## Acceptance Criteria

- project budgets can be created and revised with history
- opportunities can be created in Marketing and moved to Tendering
- tender costing supports `Good`, `Middle`, and `Bad` costing columns with profit analysis
- site tasks can be assigned to specific employees and updated with progress
- attendance can be captured and summarized by employee and project
- payroll can be generated from attendance and reviewed
- vouchers can be created and posted through finance controls
- bank statements can be imported and reconciled
- project cost and payroll cost are reportable by project

## UAT Scenarios

1. Create a manpower plan for one project and capture attendance for one month.
2. Register a market opportunity, move it to Tendering, and prepare `Good`, `Middle`, and `Bad` costing scenarios.
3. Assign a site task to an employee and update the task progress.
4. Generate a payroll run from attendance and review employee amounts.
5. Enter AP and AR transactions linked to a project.
6. Post a balanced journal voucher.
7. Import a sample bank statement and perform reconciliation.
8. Review budget vs actual and project P&L outputs.

## Completion Gate

Phase 2 is complete when:

- payroll closes successfully for pilot period
- finance closes one monthly cycle
- project managers can review project cost reports
- bank reconciliation works for pilot bank account
