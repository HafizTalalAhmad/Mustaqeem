# Project Management Page Process Flows

This document adds execution detail for the new Project Management APEX pages beyond the page inventory.

## Page 2101 - Marketing Opportunity Register

### Submit Behavior

- `BTN_SAVE_DRAFT`
  - set `P2101_STATUS_CODE = nvl(P2101_STATUS_CODE, 'NEW')`
  - run automatic row processing
  - branch back to current page with success message
- `BTN_SUBMIT`
  - validate client, project type, project name, probability
  - if `P2101_STATUS_CODE = 'NEW'` and `P2101_NEXT_FOLLOWUP_DATE` is null, stop submit
  - set status to `FOLLOW_UP` when first qualified submit occurs and no explicit status chosen
  - run DML
  - refresh follow-up summary region

### Move To Tendering Flow

- `BTN_MOVE_TO_TENDERING`
  - show confirmation modal
  - capture:
    - new tender number
    - company
    - branch
  - call `PROC_MOVE_OPPORTUNITY_TO_TENDER`
  - branch to Page 2201 with `P2201_TENDER_ID`

## Page 2102 - Marketing Follow-up Log

### Interactive Grid Save Flow

- save changed rows in `pm_marketing_followups`
- compute latest follow-up row by date
- update parent opportunity:
  - `next_followup_date`
  - `assigned_user_id` if business rule allows ownership change
  - `status_code` when latest row contains a meaningful `STATUS_CHANGE`

### Status Mapping Suggestion

- `NO_CHANGE` => no parent status update
- `FOLLOW_UP` => `FOLLOW_UP`
- `QUALIFIED` => `QUALIFIED`
- `MOVED_TO_TENDERING` => `MOVED_TO_TENDERING`
- `DROPPED` => `DROPPED`
- `WON` => `WON`

## Page 2103 - Marketing Visit / Meeting Register

### Post-Save Flow

- after save, if `NEXT_FOLLOWUP_DATE` entered:
  - update parent opportunity next follow-up date when later than current value
- optionally create a follow-up log row from meeting summary using a process switch

## Page 2201 - Tender Intake Register

### Create Tender Paths

- `BTN_CREATE`
  - standard create for direct tender entry
- `BTN_CREATE_FROM_OPPORTUNITY`
  - must receive opportunity id
  - call `pkg_projects.convert_opportunity_to_tender`
  - fetch created row into page items

### Submit Flow

- `BTN_SUBMIT`
  - validate due date, coordinator, estimator
  - set status to `IN_PROGRESS`
  - branch to Page 2202

## Page 2202 - Tender Costing Sheet

### Interactive Grid Behavior

- for each row edit:
  - recalculate good, middle, bad, and selling amounts client-side if possible
  - keep amounts editable only if approved by business

### Save Flow

- save all IG rows
- call `pkg_projects.calculate_tender_scenarios`
- refresh:
  - scenario summary region
  - tender profit analysis link status

### Approval Guard

- if tender status in `APPROVED`, `SUBMITTED`, `WON`, or `LOST`
  - make IG read only

## Page 2203 - Tender Profit Analysis

### Recalculate Flow

- user enters overhead, risk, and markup assumptions
- page process calls `pkg_projects.calculate_tender_scenarios`
- page refreshes analysis rows for all scenarios

### Submit For Approval Flow

- ensure costing lines exist
- ensure at least one scenario row exists
- ensure selected scenario has positive submission value
- update tender status to `UNDER_REVIEW`
- branch to Page 2205

## Page 2204 - Tender Submission Register

### Submission Flow

- create submission record
- validate scenario and amount
- if submission accepted by business:
  - update `pm_tenders.status_code = 'SUBMITTED'`

### Convert Won Tender Flow

- available only when tender marked `WON`
- open modal to capture:
  - project code
  - project name
  - branch
- call `PROC_CONVERT_WON_TENDER_TO_PROJECT`
- branch to project master page with created project id

## Page 2205 - Tender Approval Register

### Approval Buttons

- `BTN_APPROVE`
  - stamp approver, status, date, note
- `BTN_REJECT`
  - set row rejected
  - set tender status `RETURNED`
- `BTN_RETURN`
  - set tender status `RETURNED`

### Aggregate Approval Rule

- if all required rows are `APPROVED`
  - set tender status `APPROVED`

## Page 2301 - Operations Control Panel

### Snapshot Pattern

- allow multiple dated snapshots instead of overwriting a single row
- default latest snapshot in report
- provide button to copy latest snapshot into a new dated row

### Refresh Metrics Source

Inference:
these metrics should eventually be derived from finance, billing, and payroll views rather than typed manually.

Interim approach:

- allow manual entry now
- later replace selected items with display-only computed values

## Page 2302 - Project Coordination Register

### Close Action Flow

- if closure status set to `CLOSED`
  - closure note required
- when open:
  - responsible owner and target date required

## Page 2401 - Site Task Allocation

### Assignment Flow

- create task row
- status transitions:
  - new task => `OPEN`
  - assign action => `ASSIGNED`
  - first progress update => `IN_PROGRESS`
  - 100 percent progress => `COMPLETED`

### Branches

- `BTN_OPEN_PROGRESS` => Page 2402 with `P2402_SITE_TASK_ID`
- `BTN_RAISE_ISSUE` => Page 2404 with project and task context

## Page 2402 - Site Task Progress Update

### Save Flow

- save IG changes
- call `PROC_REFRESH_SITE_TASK_PROGRESS`
- refresh header values from `pm_site_tasks`
- refresh issue summary region

### Completion Rule

- if max progress reaches 100
  - task status becomes `COMPLETED`

## Page 2403 - Site Daily Log

### Save Flow

- enforce unique project/site/date
- if duplicate found:
  - redirect user to existing log row instead of creating another

## Page 2404 - Site Issue and Snag Register

### Issue Lifecycle

- create => `OPEN`
- assign => `IN_PROGRESS`
- resolve => `RESOLVED`
- manual close => `CLOSED`

### Required Logic

- critical issues require assigned owner and target resolution date
- resolved issues require resolution note

## Page 2405 - Site Inspection Register

### Inspection Lifecycle

- create inspection
- if result `REWORK_REQUIRED`
  - corrective action required
  - follow-up date required
  - status defaults to `REINSPECTION_REQUIRED`
- if result `PASS`
  - allow direct close
