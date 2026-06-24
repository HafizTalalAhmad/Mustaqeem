# Project Management Phase 2 Pages

This document defines the Oracle APEX implementation plan for the new Project Management submodules:

- Marketing
- Tendering
- Operations
- Site Work

## Navigation Group

- `Projects`

## Page Numbering Block

- `2100-2199`: Marketing
- `2200-2299`: Tendering
- `2300-2399`: Operations
- `2400-2499`: Site Work

## Page 2101 - Marketing Opportunity Register

- `Page Type`: Report + Form
- `Mode`: Normal
- `Primary Table`: `pm_marketing_opportunities`
- `Primary Key Item`: `P2101_OPPORTUNITY_ID`
- `Navigation`: entry page for marketing pipeline

### Regions

- `R2101_LIST_OPPORTUNITIES`
  - Interactive Report
  - filters: company, branch, status, assigned user, expected tender month
- `R2101_HDR_OPPORTUNITY`
  - form region based on `pm_marketing_opportunities`
- `R2101_SUM_FOLLOWUP`
  - classic report of recent follow-ups
- `R2101_ATT`
  - attachments region using `sys_attachments`

### Main Items

- `P2101_OPPORTUNITY_ID` hidden
- `P2101_COMPANY_ID`
- `P2101_BRANCH_ID`
- `P2101_OPPORTUNITY_NO`
- `P2101_LEAD_SOURCE`
- `P2101_CLIENT_PARTY_ID`
- `P2101_CONSULTANT_PARTY_ID`
- `P2101_PROJECT_NAME`
- `P2101_PROJECT_TYPE`
- `P2101_REGION_NAME`
- `P2101_CITY`
- `P2101_EXPECTED_PROJECT_VALUE`
- `P2101_EXPECTED_TENDER_DATE`
- `P2101_PROBABILITY_PERCENT`
- `P2101_ASSIGNED_USER_ID`
- `P2101_COMPETITOR_NOTES`
- `P2101_NEXT_FOLLOWUP_DATE`
- `P2101_STATUS_CODE`
- `P2101_REMARKS`

### Buttons

- `BTN_CREATE`
- `BTN_SAVE_DRAFT`
- `BTN_SUBMIT`
- `BTN_OPEN_FOLLOWUP`
- `BTN_MOVE_TO_TENDERING`

### Validations

- project name required
- client required
- project type required
- probability percent between 0 and 100
- next follow-up date required when status in `NEW`, `FOLLOW_UP`, `QUALIFIED`

### Dynamic Actions

- on `P2101_PROJECT_TYPE` change:
  - set smart defaults for tender pricing basis if needed later
- on `P2101_STATUS_CODE` change:
  - toggle mandatory state of `P2101_NEXT_FOLLOWUP_DATE`

### Processes

- Automatic Row Fetch
- Automatic Row Processing (DML)
- Before Submit:
  - set `opportunity_no` from numbering series when null
- After Submit:
  - create attachment context record when needed

## Page 2102 - Marketing Follow-up Log

- `Page Type`: Master Form + Interactive Grid
- `Primary Tables`: `pm_marketing_opportunities`, `pm_marketing_followups`
- `Parent Item`: `P2102_OPPORTUNITY_ID`

### Regions

- `R2102_HDR_OPPORTUNITY`
- `R2102_DTL_FOLLOWUPS`
  - editable interactive grid on `pm_marketing_followups`

### Header Items

- `P2102_OPPORTUNITY_ID`
- `P2102_OPPORTUNITY_NO`
- `P2102_CLIENT_PARTY_ID`
- `P2102_STATUS_CODE`
- `P2102_ASSIGNED_USER_ID`

### Grid Columns

- `FOLLOWUP_DATE`
- `FOLLOWUP_TYPE`
- `CONTACT_PERSON`
- `DISCUSSION_SUMMARY`
- `NEXT_ACTION`
- `NEXT_FOLLOWUP_DATE`
- `RESPONSIBLE_USER_ID`
- `STATUS_CHANGE`

### Validations

- follow-up date required
- responsible user required when status change is not `NO_CHANGE`
- next follow-up date required when resulting status remains open

### Processes

- fetch parent opportunity
- IG DML on `pm_marketing_followups`
- after save:
  - update parent opportunity next follow-up date from latest row
  - optionally update parent status from latest `STATUS_CHANGE`

## Page 2103 - Marketing Visit / Meeting Register

- `Page Type`: Form + Report
- `Primary Table`: `pm_marketing_meetings`

### Items

- `P2103_MEETING_ID`
- `P2103_OPPORTUNITY_ID`
- `P2103_MEETING_DATE`
- `P2103_MEETING_TYPE`
- `P2103_LOCATION_DESC`
- `P2103_CONTACT_PERSON`
- `P2103_MEETING_SUMMARY`
- `P2103_OUTCOME_NOTE`
- `P2103_NEXT_ACTION`
- `P2103_NEXT_FOLLOWUP_DATE`
- `P2103_RESPONSIBLE_USER_ID`

### Validations

- opportunity required
- meeting date required
- meeting summary required

## Page 2201 - Tender Intake Register

- `Page Type`: Form + Report
- `Primary Table`: `pm_tenders`

### Regions

- `R2201_LIST_TENDERS`
- `R2201_HDR_TENDER`
- `R2201_SUM_OPPORTUNITY`

### Items

- `P2201_TENDER_ID`
- `P2201_COMPANY_ID`
- `P2201_BRANCH_ID`
- `P2201_OPPORTUNITY_ID`
- `P2201_TENDER_NO`
- `P2201_TENDER_RECEIVED_DATE`
- `P2201_TENDER_DUE_DATE`
- `P2201_BID_BOND_REQUIRED`
- `P2201_SUBMISSION_TYPE`
- `P2201_TENDER_COORDINATOR_USER_ID`
- `P2201_ESTIMATOR_USER_ID`
- `P2201_COMMERCIAL_REVIEWER_USER_ID`
- `P2201_TECHNICAL_REVIEWER_USER_ID`
- `P2201_CURRENCY_CODE`
- `P2201_PRICING_BASIS`
- `P2201_STATUS_CODE`
- `P2201_REMARKS`

### Buttons

- `BTN_CREATE`
- `BTN_SAVE_DRAFT`
- `BTN_SUBMIT`
- `BTN_OPEN_COSTING`

### Validations

- opportunity required
- tender number required
- tender due date not before tender received date

### Special Process

- custom process on `BTN_CREATE_FROM_OPPORTUNITY`
  - call `pkg_projects.convert_opportunity_to_tender`

## Page 2202 - Tender Costing Sheet

- `Page Type`: Master Form + Interactive Grid
- `Primary Tables`: `pm_tenders`, `pm_tender_cost_lines`

### Regions

- `R2202_HDR_TENDER`
- `R2202_DTL_COST_LINES`
- `R2202_SUM_SCENARIOS`

### Header Items

- `P2202_TENDER_ID`
- `P2202_TENDER_NO`
- `P2202_PROJECT_TYPE`
- `P2202_CURRENCY_CODE`
- `P2202_PRICING_BASIS`
- `P2202_STATUS_CODE`

### Grid Columns

- `LINE_NO`
- `COST_CODE_ID`
- `ACTIVITY_ID`
- `BOQ_ITEM_REF`
- `ITEM_DESCRIPTION`
- `QTY`
- `UOM_CODE`
- `GOOD_COST_RATE`
- `GOOD_COST_AMOUNT`
- `MIDDLE_COST_RATE`
- `MIDDLE_COST_AMOUNT`
- `BAD_COST_RATE`
- `BAD_COST_AMOUNT`
- `SELLING_RATE`
- `SELLING_AMOUNT`
- `REMARKS`

### Column Computations

- `GOOD_COST_AMOUNT = QTY * GOOD_COST_RATE`
- `MIDDLE_COST_AMOUNT = QTY * MIDDLE_COST_RATE`
- `BAD_COST_AMOUNT = QTY * BAD_COST_RATE`
- `SELLING_AMOUNT = QTY * SELLING_RATE`

### Validations

- qty required and > 0
- all scenario rate fields required for active rows
- selling rate required before final tender approval

### Dynamic Actions

- on IG cell change:
  - recompute row amounts
  - refresh summary region

### Processes

- fetch parent tender
- IG DML on `pm_tender_cost_lines`
- after save:
  - call `pkg_projects.calculate_tender_scenarios`

## Page 2203 - Tender Profit Analysis

- `Page Type`: Form + Read-only Summary
- `Primary Table`: `pm_tender_profit_analysis`

### Regions

- `R2203_PICK_SCENARIO`
- `R2203_HDR_ANALYSIS`
- `R2203_SUM_COMPARE`

### Items

- `P2203_TENDER_ANALYSIS_ID`
- `P2203_TENDER_ID`
- `P2203_SCENARIO_CODE`
- `P2203_DIRECT_COST`
- `P2203_INDIRECT_COST`
- `P2203_OVERHEAD_ALLOCATION`
- `P2203_RISK_ALLOWANCE`
- `P2203_MARKUP_PERCENT`
- `P2203_TENDER_SUBMISSION_VALUE`
- `P2203_EXPECTED_GROSS_PROFIT`
- `P2203_EXPECTED_GROSS_PROFIT_PERCENT`
- `P2203_BREAK_EVEN_VALUE`
- `P2203_APPROVAL_RECOMMENDATION`
- `P2203_MANAGEMENT_REMARKS`

### Buttons

- `BTN_RECALCULATE`
- `BTN_SAVE`
- `BTN_SUBMIT_FOR_APPROVAL`

### Dynamic Actions

- on scenario change:
  - refetch scenario row
- on recalculate:
  - call `pkg_projects.calculate_tender_scenarios`
  - refresh summary region

## Page 2204 - Tender Submission Register

- `Page Type`: Form + Report
- `Primary Table`: `pm_tender_submissions`

### Items

- `P2204_TENDER_SUBMISSION_ID`
- `P2204_TENDER_ID`
- `P2204_SUBMISSION_NO`
- `P2204_SUBMISSION_DATE`
- `P2204_SUBMISSION_TYPE`
- `P2204_SUBMITTED_BY_USER_ID`
- `P2204_SUBMITTED_VALUE`
- `P2204_SCENARIO_CODE`
- `P2204_BID_BOND_AMOUNT`
- `P2204_SUBMISSION_STATUS`
- `P2204_REMARKS`

### Validations

- submitted value required and > 0
- scenario required for priced submission

## Page 2205 - Tender Approval Register

- `Page Type`: Report + Modal Form
- `Primary Table`: `pm_tender_approvals`

### Columns / Items

- `APPROVAL_LEVEL_NO`
- `APPROVER_USER_ID`
- `SCENARIO_CODE`
- `APPROVAL_STATUS`
- `APPROVAL_DATE`
- `APPROVAL_NOTE`

### Buttons

- `BTN_APPROVE`
- `BTN_REJECT`
- `BTN_RETURN`

### Process

- custom update process on approval action
- if all approval rows approved:
  - set `pm_tenders.status_code = 'APPROVED'`

## Page 2301 - Operations Control Panel

- `Page Type`: Form + Summary Dashboard
- `Primary Table`: `pm_operations_controls`

### Items

- `P2301_OPERATIONS_CONTROL_ID`
- `P2301_PROJECT_ID`
- `P2301_PROJECT_MANAGER_USER_ID`
- `P2301_PROJECT_CONTROLLER_USER_ID`
- `P2301_CURRENT_PHASE`
- `P2301_BASELINE_BUDGET`
- `P2301_REVISED_BUDGET`
- `P2301_COST_TO_DATE`
- `P2301_BILLING_TO_DATE`
- `P2301_COLLECTIONS_TO_DATE`
- `P2301_RESOURCE_SHORTAGE_FLAG`
- `P2301_CRITICAL_RISK_FLAG`
- `P2301_PROJECT_STATUS_NOTE`
- `P2301_SNAPSHOT_DATE`

### Process Notes

- allow insert of multiple dated snapshots
- default latest snapshot on entry

## Page 2302 - Project Coordination Register

- `Page Type`: Form + Interactive Report
- `Primary Table`: `pm_project_coordination`

### Items

- `P2302_COORDINATION_ID`
- `P2302_PROJECT_ID`
- `P2302_COORDINATION_DATE`
- `P2302_COORDINATION_TYPE`
- `P2302_PARTY_NAME`
- `P2302_SUBJECT`
- `P2302_ACTION_REQUIRED`
- `P2302_RESPONSIBLE_USER_ID`
- `P2302_TARGET_DATE`
- `P2302_CLOSURE_STATUS`
- `P2302_CLOSURE_NOTE`

### Validations

- responsible user required unless status closed without action
- target date required for open items

## Page 2401 - Site Task Allocation

- `Page Type`: Report + Form
- `Primary Table`: `pm_site_tasks`

### Items

- `P2401_SITE_TASK_ID`
- `P2401_PROJECT_ID`
- `P2401_BRANCH_ID`
- `P2401_ACTIVITY_ID`
- `P2401_COST_CODE_ID`
- `P2401_TASK_NO`
- `P2401_SITE_NAME`
- `P2401_TASK_TITLE`
- `P2401_TASK_TYPE`
- `P2401_PRIORITY_CODE`
- `P2401_ASSIGNED_EMPLOYEE_ID`
- `P2401_ASSIGNED_BY_USER_ID`
- `P2401_PLANNED_START_DATE`
- `P2401_PLANNED_END_DATE`
- `P2401_PLANNED_HOURS`
- `P2401_STATUS_CODE`
- `P2401_PROGRESS_PERCENT`
- `P2401_INSTRUCTIONS`

### Buttons

- `BTN_CREATE`
- `BTN_SAVE`
- `BTN_ASSIGN`
- `BTN_OPEN_PROGRESS`
- `BTN_RAISE_ISSUE`

### Validations

- assigned employee required
- planned end date not before planned start date
- task title required

## Page 2402 - Site Task Progress Update

- `Page Type`: Master Form + Interactive Grid
- `Primary Tables`: `pm_site_tasks`, `pm_site_task_updates`

### Regions

- `R2402_HDR_TASK`
- `R2402_DTL_UPDATES`
- `R2402_SUM_ISSUES`

### Header Items

- `P2402_SITE_TASK_ID`
- `P2402_TASK_NO`
- `P2402_PROJECT_ID`
- `P2402_ASSIGNED_EMPLOYEE_ID`
- `P2402_STATUS_CODE`
- `P2402_PROGRESS_PERCENT`

### Grid Columns

- `PROGRESS_DATE`
- `EMPLOYEE_ID`
- `PROGRESS_PERCENT`
- `WORK_DONE_SUMMARY`
- `HOURS_SPENT`
- `MATERIAL_USED_NOTE`
- `EQUIPMENT_USED_NOTE`
- `BLOCKER_ISSUE`
- `SUPERVISOR_COMMENT`
- `NEXT_ACTION`

### Processes

- IG DML on `pm_site_task_updates`
- after save:
  - call `pkg_projects.refresh_site_task_progress(:P2402_SITE_TASK_ID)`

## Page 2403 - Site Daily Log

- `Page Type`: Form + Report
- `Primary Table`: `pm_site_daily_logs`

### Items

- `P2403_SITE_DAILY_LOG_ID`
- `P2403_PROJECT_ID`
- `P2403_BRANCH_ID`
- `P2403_SITE_NAME`
- `P2403_LOG_DATE`
- `P2403_WEATHER_CODE`
- `P2403_SUPERVISOR_USER_ID`
- `P2403_LABOR_COUNT`
- `P2403_MAJOR_ACTIVITIES_DONE`
- `P2403_MATERIAL_RECEIVED`
- `P2403_EQUIPMENT_USED`
- `P2403_SAFETY_OBSERVATIONS`
- `P2403_DELAY_NOTE`
- `P2403_GENERAL_REMARKS`

### Validations

- unique site log per project/site/date

## Page 2404 - Site Issue and Snag Register

- `Page Type`: Report + Form
- `Primary Table`: `pm_site_issues`

### Items

- `P2404_SITE_ISSUE_ID`
- `P2404_PROJECT_ID`
- `P2404_SITE_TASK_ID`
- `P2404_ISSUE_NO`
- `P2404_ISSUE_DATE`
- `P2404_ISSUE_TYPE`
- `P2404_SEVERITY_CODE`
- `P2404_REPORTED_BY_USER_ID`
- `P2404_ASSIGNED_TO_USER_ID`
- `P2404_ISSUE_SUMMARY`
- `P2404_ISSUE_DETAIL`
- `P2404_TARGET_RESOLUTION_DATE`
- `P2404_STATUS_CODE`
- `P2404_RESOLUTION_NOTE`

### Validations

- issue summary required
- target resolution date required for high or critical severity

## Page 2405 - Site Inspection Register

- `Page Type`: Report + Form
- `Primary Table`: `pm_site_inspections`

### Items

- `P2405_INSPECTION_ID`
- `P2405_PROJECT_ID`
- `P2405_SITE_TASK_ID`
- `P2405_INSPECTION_NO`
- `P2405_INSPECTION_DATE`
- `P2405_INSPECTION_TYPE`
- `P2405_INSPECTOR_USER_ID`
- `P2405_AREA_DESC`
- `P2405_RESULT_CODE`
- `P2405_OBSERVATION_NOTE`
- `P2405_CORRECTIVE_ACTION`
- `P2405_FOLLOWUP_DATE`
- `P2405_STATUS_CODE`

### Dynamic Actions

- when result code = `REWORK_REQUIRED`:
  - make corrective action required
  - make follow-up date required
