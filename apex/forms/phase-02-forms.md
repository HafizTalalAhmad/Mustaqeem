# Phase 2 Forms

## P2-00 Marketing Opportunity Register

- `Page Type`: Form + Report
- `Purpose`: capture available projects in the market and follow them until they are dropped or moved to tendering
- `Regions`:
  - opportunity list
  - opportunity header
  - commercial snapshot
  - follow-up summary
- `Fields`:
  - opportunity number
  - lead source
  - client
  - consultant
  - project name
  - project type
  - region
  - city
  - expected project value
  - expected tender date
  - probability percent
  - assigned marketing executive
  - opportunity status
  - next follow-up date
  - remarks
- `Validations`:
  - client required
  - opportunity status required
  - probability must be between 0 and 100

## P2-00A Marketing Follow-up Log

- `Page Type`: Header + Interactive Grid
- `Purpose`: maintain marketing follow-up actions for each market opportunity
- `Header Fields`:
  - opportunity
  - client
  - current status
- `Grid Fields`:
  - follow-up date
  - follow-up type
  - contact person
  - discussion summary
  - next action
  - next follow-up date
  - responsible user
  - status change
- `Validations`:
  - follow-up date required
  - next follow-up date required when status remains open

## P2-00B Tender Intake Register

- `Page Type`: Form
- `Purpose`: move selected projects from Marketing into Tendering and assign the tender team
- `Fields`:
  - opportunity reference
  - tender number
  - tender received date
  - tender due date
  - bid bond required
  - submission type
  - tender coordinator
  - estimator
  - commercial reviewer
  - technical reviewer
  - tender status
  - remarks
- `Validations`:
  - opportunity reference required
  - tender due date cannot be before tender received date

## P2-00C Tender Costing Sheet

- `Page Type`: Header + Interactive Grid
- `Purpose`: cost tender items using `Good`, `Middle`, and `Bad` scenarios
- `Header Fields`:
  - tender reference
  - project type
  - currency
  - pricing basis
  - status
- `Grid Fields`:
  - cost code
  - activity
  - BOQ item
  - quantity
  - unit
  - good cost rate
  - good cost amount
  - middle cost rate
  - middle cost amount
  - bad cost rate
  - bad cost amount
  - selling rate
  - selling amount
  - remarks
- `Validations`:
  - quantity required
  - all three costing scenarios should be available for active lines

## P2-00D Tender Profit Analysis

- `Page Type`: Form + Summary Region
- `Purpose`: analyze profit by `Good`, `Middle`, and `Bad` costing scenarios before tender submission
- `Fields`:
  - tender reference
  - selected scenario
  - direct cost
  - indirect cost
  - overhead allocation
  - risk allowance
  - markup percent
  - tender submission value
  - expected gross profit
  - expected gross profit percent
  - break-even value
  - approval recommendation
  - management remarks
- `Dynamic Actions`:
  - recalculate profit values when scenario changes
- `Validations`:
  - selected scenario required
  - submission value must be positive

## P2-01 Project Budget

- `Page Type`: Header + Interactive Grid
- `Purpose`: capture approved project budgets by cost code and activity
- `Header Fields`:
  - project
  - revision number
  - budget date
  - status
  - remarks
- `Grid Fields`:
  - cost code
  - activity
  - line type
  - budget quantity
  - budget rate
  - budget amount
- `Validations`:
  - at least one line required
  - amount must equal quantity x rate where applicable
  - approved revisions cannot be edited

## P2-02 Budget Revision Wizard

- `Page Type`: Wizard
- `Purpose`: create a new budget revision from an existing one
- `Steps`:
  - select current budget
  - copy lines
  - edit changed values
  - submit for approval
- `Controls`:
  - previous revision reference
  - revision remarks
  - approval note

## P2-03 Manpower Plan

- `Page Type`: Header + Interactive Grid
- `Purpose`: define planned manpower by month and category
- `Header Fields`:
  - project
  - plan month
- `Grid Fields`:
  - employee category
  - skill category
  - planned headcount
  - billing rate
  - remarks
- `Validations`:
  - plan month required
  - headcount must be positive

## P2-03A Operations Control Panel

- `Page Type`: Form + Dashboard Summary
- `Purpose`: provide operations-level control over active project execution
- `Fields`:
  - project
  - project manager
  - project controller
  - current phase
  - baseline budget
  - revised budget
  - cost to date
  - billing to date
  - collections to date
  - resource shortage flag
  - critical risk flag
  - project status note
- `Validations`:
  - project required

## P2-03B Project Coordination Register

- `Page Type`: Header + Interactive Grid
- `Purpose`: record internal and external coordination actions for project execution
- `Header Fields`:
  - project
  - coordination date
  - coordination type
  - internal or external party
  - subject
- `Grid Fields`:
  - action required
  - responsible owner
  - target date
  - closure status
  - closure note
- `Validations`:
  - coordination date required
  - responsible owner required for open actions

## P2-03C Site Task Allocation

- `Page Type`: Form + Report
- `Purpose`: allocate site tasks to specific employees and track execution commitments
- `Fields`:
  - project
  - site
  - task number
  - task title
  - task type
  - priority
  - assigned employee
  - assigned by
  - planned start date
  - planned end date
  - planned hours
  - related activity
  - related cost code
  - task status
  - instructions
- `Validations`:
  - assigned employee required
  - planned end date cannot be before planned start date

## P2-03D Site Task Progress Update

- `Page Type`: Form + Interactive Grid
- `Purpose`: update progress of site tasks assigned to employees
- `Header Fields`:
  - task reference
  - project
  - assigned employee
  - task status
- `Grid Fields`:
  - progress date
  - progress percent
  - work done summary
  - hours spent
  - material used note
  - equipment used note
  - blocker or issue
  - supervisor comment
  - next action
- `Validations`:
  - progress percent must be between 0 and 100
  - progress date required

## P2-03E Site Daily Log

- `Page Type`: Form
- `Purpose`: capture daily site execution details for supervisor-level control
- `Fields`:
  - project
  - site
  - log date
  - weather
  - supervisor
  - labor count
  - major activities done
  - material received
  - equipment used
  - safety observations
  - delay note
  - general remarks
- `Validations`:
  - project required
  - log date required

## P2-04 Attendance Import

- `Page Type`: Wizard
- `Purpose`: import manual, biometric, or mobile attendance
- `Steps`:
  - select source and period
  - upload file or choose integration batch
  - preview records
  - validate exceptions
  - confirm load
- `Fields`:
  - attendance source
  - company
  - branch
  - project optional filter
  - date from
  - date to
- `Exception Grid`:
  - employee code
  - date
  - issue reason
  - resolution status

## P2-05 Attendance Register

- `Page Type`: Form + Interactive Grid
- `Purpose`: review and correct attendance lines
- `Header Filters`:
  - company
  - branch
  - project
  - attendance month
  - employee
- `Grid Fields`:
  - attendance date
  - shift
  - in time
  - out time
  - normal hours
  - overtime hours
  - attendance status
  - attendance source
- `Validations`:
  - out time cannot be before in time
  - status required

## P2-06 Overtime Approval

- `Page Type`: Approval Workbench Pattern
- `Purpose`: approve payable overtime before payroll
- `Summary Fields`:
  - project
  - attendance month
  - employee count
  - total overtime hours
- `Grid Fields`:
  - employee
  - date
  - overtime hours
  - approval status
  - approver remarks

## P2-07 Leave Request

- `Page Type`: Form
- `Purpose`: enter and approve employee leave
- `Fields`:
  - employee
  - leave type
  - request date
  - start date
  - end date
  - total days
  - leave balance
  - covering employee
  - remarks
- `Dynamic Actions`:
  - compute total days
  - display leave balance on employee selection
- `Validations`:
  - sufficient leave balance
  - start date not after end date

## P2-08 Payroll Run

- `Page Type`: Wizard
- `Purpose`: generate payroll from approved attendance and employee master
- `Steps`:
  - choose company and payroll month
  - include filters
  - generate draft payroll
  - review totals
  - submit for approval
- `Fields`:
  - company
  - payroll month
  - run type
  - employee category optional
  - branch optional
  - project optional

## P2-09 Payroll Line Review

- `Page Type`: Header + Interactive Grid
- `Purpose`: review employee payroll results before posting
- `Header Fields`:
  - payroll run
  - status
  - posted flag
- `Grid Fields`:
  - employee
  - project
  - basic amount
  - allowance amount
  - overtime amount
  - deduction amount
  - net amount
- `Derived Fields`:
  - payroll total
  - employee count
- `Validations`:
  - net amount cannot be negative unless final settlement type

## P2-10 Journal Voucher

- `Page Type`: Transaction Header + Lines Pattern
- `Purpose`: create general journals
- `Header Fields`:
  - company
  - branch
  - voucher type
  - voucher date
  - voucher number
  - project optional
  - narration
  - status
- `Grid Fields`:
  - line number
  - account
  - cost center
  - cost code
  - project
  - debit amount
  - credit amount
  - line description
- `Validations`:
  - voucher must balance
  - open accounting period required for posting

## P2-11 AP Invoice

- `Page Type`: Transaction Header + Lines Pattern
- `Purpose`: record supplier invoices
- `Header Fields`:
  - company
  - supplier
  - invoice number
  - invoice date
  - due date
  - project optional
  - payment terms
  - currency
  - exchange rate
- `Grid Fields`:
  - expense or inventory account
  - project
  - cost center
  - cost code
  - description
  - quantity
  - unit rate
  - amount
  - tax
- `Validations`:
  - supplier required
  - invoice number unique per supplier where policy applies

## P2-12 AR Invoice

- `Page Type`: Transaction Header + Lines Pattern
- `Purpose`: record customer billing
- `Header Fields`:
  - company
  - customer
  - invoice number
  - invoice date
  - due date
  - project
  - billing basis
  - currency
- `Grid Fields`:
  - revenue account
  - description
  - quantity
  - rate
  - amount
  - tax

## P2-13 Bank Statement Import

- `Page Type`: Wizard
- `Purpose`: import bank transactions for reconciliation
- `Steps`:
  - select bank account
  - select import source
  - upload or fetch statement
  - preview lines
  - complete import
- `Fields`:
  - bank account
  - statement date from
  - statement date to
  - import source
  - file reference or integration batch

## P2-14 Bank Reconciliation Workbench

- `Page Type`: Split View Workbench
- `Purpose`: match bank statement lines to voucher lines
- `Left Region`:
  - unreconciled statement lines
- `Right Region`:
  - candidate ledger lines
  - match summary
  - adjustment action form
- `Fields`:
  - statement date
  - external transaction ID
  - description
  - debit
  - credit
  - reconciliation status
  - matched amount
  - match remarks
- `Actions`:
  - auto-match
  - manual match
  - create adjustment
  - mark for review
