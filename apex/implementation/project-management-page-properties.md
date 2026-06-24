# Project Management Page Properties

This document defines implementation-level APEX item properties for the PM pages.

## Property Legend

- `Type`: APEX item type
- `Source`: table column, query, static, or computation
- `Default`: initial value logic
- `Read Only`: when item should be display-only
- `Condition`: server-side or client-side visibility rule
- `LOV`: named LOV to use

## Page 2101 - Marketing Opportunity Register

### Item Property Matrix

| Item | Type | Source | Default | Read Only | Condition | LOV |
|---|---|---|---|---|---|---|
| `P2101_OPPORTUNITY_ID` | Hidden | PK | null | Always | Always | |
| `P2101_COMPANY_ID` | Popup LOV | `company_id` | current user default company | No | Always | custom company LOV |
| `P2101_BRANCH_ID` | Popup LOV | `branch_id` | null | No | `P2101_COMPANY_ID is not null` | branch by company |
| `P2101_OPPORTUNITY_NO` | Text Field | `opportunity_no` | null via process | Yes on edit | create mode editable optional, edit mode read only | |
| `P2101_LEAD_SOURCE` | Select List | `lead_source` | `DIRECT_CLIENT` | No | Always | static |
| `P2101_CLIENT_PARTY_ID` | Popup LOV | `client_party_id` | null | No | Always | `LOV_CUSTOMERS` |
| `P2101_CONSULTANT_PARTY_ID` | Popup LOV | `consultant_party_id` | null | No | Always | `LOV_CONSULTANTS` |
| `P2101_PROJECT_NAME` | Text Field | `project_name` | null | No | Always | |
| `P2101_PROJECT_TYPE` | Radio Group | `project_type` | `CONTRACTING` | No | Always | static |
| `P2101_REGION_NAME` | Text Field | `region_name` | null | No | Always | |
| `P2101_CITY` | Text Field | `city` | null | No | Always | |
| `P2101_EXPECTED_PROJECT_VALUE` | Number Field | `expected_project_value` | 0 | No | Always | |
| `P2101_EXPECTED_TENDER_DATE` | Date Picker | `expected_tender_date` | null | No | Always | |
| `P2101_PROBABILITY_PERCENT` | Number Field | `probability_percent` | 50 | No | Always | |
| `P2101_ASSIGNED_USER_ID` | Popup LOV | `assigned_user_id` | current user id | No | Always | `LOV_USERS_ACTIVE` |
| `P2101_COMPETITOR_NOTES` | Textarea | `competitor_notes` | null | No | Always | |
| `P2101_NEXT_FOLLOWUP_DATE` | Date Picker | `next_followup_date` | null | No | open statuses only | |
| `P2101_STATUS_CODE` | Select List | `status_code` | `NEW` | No | Always | status LOV |
| `P2101_REMARKS` | Textarea | `remarks` | null | No | Always | |
| `P2101_CREATED_TENDER_ID` | Hidden | none | null | Always | Always | |
| `P2101_NEW_TENDER_NO` | Text Field | none | null | No | button/modal only | |

### Region Display Rules

- `R2101_SUM_FOLLOWUP` visible only when `P2101_OPPORTUNITY_ID is not null`
- `R2101_ATT` visible only when `P2101_OPPORTUNITY_ID is not null`

## Page 2102 - Marketing Follow-up Log

### Header Properties

| Item | Type | Source | Default | Read Only | LOV |
|---|---|---|---|---|---|
| `P2102_OPPORTUNITY_ID` | Hidden | parent key | from branch/request | Always | |
| `P2102_OPPORTUNITY_NO` | Display Only | query | null | Always | |
| `P2102_CLIENT_PARTY_ID` | Display Only | query | null | Always | |
| `P2102_STATUS_CODE` | Display Only | query | null | Always | |
| `P2102_ASSIGNED_USER_ID` | Display Only | query | null | Always | |

### IG Column Properties

| Column | Type | Default | Required | LOV | Notes |
|---|---|---|---|---|---|
| `FOLLOWUP_DATE` | Date Picker | sysdate | Yes | | |
| `FOLLOWUP_TYPE` | Select List | `CALL` | Yes | static | |
| `CONTACT_PERSON` | Text Field | null | No | | |
| `DISCUSSION_SUMMARY` | Textarea | null | Yes | | |
| `NEXT_ACTION` | Textarea | null | No | | |
| `NEXT_FOLLOWUP_DATE` | Date Picker | null | Conditional | | required for open status |
| `RESPONSIBLE_USER_ID` | Popup LOV | current user | Conditional | `LOV_USERS_ACTIVE` | |
| `STATUS_CHANGE` | Select List | `NO_CHANGE` | Yes | static | |

## Page 2103 - Marketing Visit / Meeting Register

| Item | Type | Source | Default | Read Only | LOV |
|---|---|---|---|---|---|
| `P2103_MEETING_ID` | Hidden | PK | null | Always | |
| `P2103_OPPORTUNITY_ID` | Popup LOV | `opportunity_id` | request value | No | `LOV_MARKETING_OPEN_OPPORTUNITIES` |
| `P2103_MEETING_DATE` | Date Picker | `trunc(sysdate)` | No | |
| `P2103_MEETING_TYPE` | Select List | `CLIENT_VISIT` | No | static |
| `P2103_LOCATION_DESC` | Text Field | null | No | |
| `P2103_CONTACT_PERSON` | Text Field | null | No | |
| `P2103_MEETING_SUMMARY` | Textarea | null | No | |
| `P2103_OUTCOME_NOTE` | Textarea | null | No | |
| `P2103_NEXT_ACTION` | Textarea | null | No | |
| `P2103_NEXT_FOLLOWUP_DATE` | Date Picker | null | No | |
| `P2103_RESPONSIBLE_USER_ID` | Popup LOV | current user | No | `LOV_USERS_ACTIVE` |

## Page 2201 - Tender Intake Register

| Item | Type | Source | Default | Read Only | Condition | LOV |
|---|---|---|---|---|---|---|
| `P2201_TENDER_ID` | Hidden | PK | null | Always | Always | |
| `P2201_COMPANY_ID` | Popup LOV | `company_id` | from opportunity company | No | Always | company LOV |
| `P2201_BRANCH_ID` | Popup LOV | `branch_id` | from opportunity branch | No | company set | branch by company |
| `P2201_OPPORTUNITY_ID` | Popup LOV | `opportunity_id` | request value | No | Always | `LOV_MARKETING_OPEN_OPPORTUNITIES` |
| `P2201_TENDER_NO` | Text Field | `tender_no` | null via numbering/manual | No | Always | |
| `P2201_TENDER_RECEIVED_DATE` | Date Picker | `trunc(sysdate)` | No | Always | |
| `P2201_TENDER_DUE_DATE` | Date Picker | null | No | Always | |
| `P2201_BID_BOND_REQUIRED` | Switch | `bid_bond_required` | `N` | No | Always | |
| `P2201_SUBMISSION_TYPE` | Select List | `submission_type` | `PORTAL` | No | Always | static |
| `P2201_TENDER_COORDINATOR_USER_ID` | Popup LOV | `tender_coordinator_user_id` | current user | No | Always | `LOV_USERS_ACTIVE` |
| `P2201_ESTIMATOR_USER_ID` | Popup LOV | `estimator_user_id` | null | No | Always | `LOV_USERS_ACTIVE` |
| `P2201_COMMERCIAL_REVIEWER_USER_ID` | Popup LOV | `commercial_reviewer_user_id` | null | No | Always | `LOV_USERS_ACTIVE` |
| `P2201_TECHNICAL_REVIEWER_USER_ID` | Popup LOV | `technical_reviewer_user_id` | null | No | Always | `LOV_USERS_ACTIVE` |
| `P2201_CURRENCY_CODE` | Select List | `currency_code` | `SAR` | No | Always | static |
| `P2201_PRICING_BASIS` | Select List | `pricing_basis` | `BOQ` | No | Always | static |
| `P2201_STATUS_CODE` | Select List | `status_code` | `DRAFT` | Yes when approved onward | Always | status LOV |
| `P2201_REMARKS` | Textarea | `remarks` | null | No | Always | |

## Page 2202 - Tender Costing Sheet

### Header Items

| Item | Type | Source | Default | Read Only | LOV |
|---|---|---|---|---|---|
| `P2202_TENDER_ID` | Hidden | parent key | request value | Always | |
| `P2202_TENDER_NO` | Display Only | query | null | Always | |
| `P2202_PROJECT_TYPE` | Display Only | query | null | Always | |
| `P2202_CURRENCY_CODE` | Display Only | query | null | Always | |
| `P2202_PRICING_BASIS` | Display Only | query | null | Always | |
| `P2202_STATUS_CODE` | Display Only | query | null | Always | |

### IG Column Properties

| Column | Type | Default | Required | Read Only | LOV |
|---|---|---|---|---|---|
| `LINE_NO` | Display Only | sequence | Yes | Always | |
| `COST_CODE_ID` | Popup LOV | null | Yes | No unless approved | `LOV_COST_CODES` |
| `ACTIVITY_ID` | Popup LOV | null | No | No unless approved | `LOV_ACTIVITIES` |
| `BOQ_ITEM_REF` | Text Field | null | No | No unless approved | |
| `ITEM_DESCRIPTION` | Textarea | null | Yes | No unless approved | |
| `QTY` | Number Field | 0 | Yes | No unless approved | |
| `UOM_CODE` | Text Field | null | No | No unless approved | |
| `GOOD_COST_RATE` | Number Field | 0 | Yes | No unless approved | |
| `GOOD_COST_AMOUNT` | Number Field | derived | Yes | Usually Yes | |
| `MIDDLE_COST_RATE` | Number Field | 0 | Yes | No unless approved | |
| `MIDDLE_COST_AMOUNT` | Number Field | derived | Yes | Usually Yes | |
| `BAD_COST_RATE` | Number Field | 0 | Yes | No unless approved | |
| `BAD_COST_AMOUNT` | Number Field | derived | Yes | Usually Yes | |
| `SELLING_RATE` | Number Field | 0 | Conditional | No unless approved | |
| `SELLING_AMOUNT` | Number Field | derived | No | Usually Yes | |
| `REMARKS` | Textarea | null | No | No unless approved | |

### Read-Only Rule

- make the whole IG read only when tender status in:
  - `APPROVED`
  - `SUBMITTED`
  - `WON`
  - `LOST`
  - `CANCELLED`

## Page 2203 - Tender Profit Analysis

| Item | Type | Source | Default | Read Only | LOV |
|---|---|---|---|---|---|
| `P2203_TENDER_ANALYSIS_ID` | Hidden | PK | null | Always | |
| `P2203_TENDER_ID` | Hidden | FK | request value | Always | |
| `P2203_SCENARIO_CODE` | Radio Group | `scenario_code` | `MIDDLE` | No | `LOV_TENDER_SCENARIOS` |
| `P2203_DIRECT_COST` | Display Only | query | null | Always | |
| `P2203_INDIRECT_COST` | Display Only | query | null | Always | |
| `P2203_OVERHEAD_ALLOCATION` | Display Only | query | null | Always | |
| `P2203_RISK_ALLOWANCE` | Display Only | query | null | Always | |
| `P2203_MARKUP_PERCENT` | Number Field | from calc input | No | |
| `P2203_TENDER_SUBMISSION_VALUE` | Display Only | query | null | Always | |
| `P2203_EXPECTED_GROSS_PROFIT` | Display Only | query | null | Always | |
| `P2203_EXPECTED_GROSS_PROFIT_PERCENT` | Display Only | query | null | Always | |
| `P2203_BREAK_EVEN_VALUE` | Display Only | query | null | Always | |
| `P2203_APPROVAL_RECOMMENDATION` | Select List | `approval_recommendation` | null | No | static |
| `P2203_MANAGEMENT_REMARKS` | Textarea | `management_remarks` | null | No | |
| `P2203_OVERHEAD_PERCENT_INPUT` | Number Field | session only | 5 | No | |
| `P2203_RISK_PERCENT_INPUT` | Number Field | session only | 3 | No | |
| `P2203_MARKUP_PERCENT_INPUT` | Number Field | session only | 4 | No | |

## Page 2204 - Tender Submission Register

| Item | Type | Source | Default | Read Only | Condition | LOV |
|---|---|---|---|---|---|---|
| `P2204_TENDER_SUBMISSION_ID` | Hidden | PK | null | Always | Always | |
| `P2204_TENDER_ID` | Popup LOV | `tender_id` | request value | No | Always | `LOV_TENDERS_ACTIVE` |
| `P2204_SUBMISSION_NO` | Text Field | `submission_no` | null | Yes on edit | Always | |
| `P2204_SUBMISSION_DATE` | Date Picker | `trunc(sysdate)` | No | Always | |
| `P2204_SUBMISSION_TYPE` | Select List | `submission_type` | `PORTAL` | No | Always | static |
| `P2204_SUBMITTED_BY_USER_ID` | Popup LOV | `submitted_by_user_id` | current user | No | Always | `LOV_USERS_ACTIVE` |
| `P2204_SUBMITTED_VALUE` | Number Field | `submitted_value` | null | No | Always | |
| `P2204_SCENARIO_CODE` | Select List | `scenario_code` | `MIDDLE` | No | Always | `LOV_TENDER_SCENARIOS` |
| `P2204_BID_BOND_AMOUNT` | Number Field | `bid_bond_amount` | null | No | `P2204_SUBMISSION_TYPE is not null` | |
| `P2204_SUBMISSION_STATUS` | Select List | `submission_status` | `DRAFT` | Yes for normal users on edit | Always | static |
| `P2204_REMARKS` | Textarea | `remarks` | null | No | Always | |
| `P2204_PROJECT_CODE` | Text Field | session only | null | No | tender won only | |
| `P2204_PROJECT_NAME` | Text Field | session only | null | No | tender won only | |
| `P2204_BRANCH_ID` | Popup LOV | session only | null | No | tender won only | branch by company |
| `P2204_CREATED_PROJECT_ID` | Hidden | session only | null | Always | Always | |

## Page 2205 - Tender Approval Register

### Modal Action Items

| Item | Type | Source | Default | Read Only | LOV |
|---|---|---|---|---|---|
| `P2205_TENDER_APPROVAL_ID` | Hidden | PK | null | Always | |
| `P2205_TENDER_ID` | Hidden | FK | request value | Always | |
| `P2205_APPROVAL_LEVEL_NO` | Display Only | query | null | Always | |
| `P2205_APPROVER_USER_ID` | Display Only | query | null | Always | |
| `P2205_SCENARIO_CODE` | Display Only | query | null | Always | |
| `P2205_APPROVAL_STATUS` | Select List | `approval_status` | `PENDING` | No | static |
| `P2205_APPROVAL_DATE` | Display Only | query/process | null | Always | |
| `P2205_APPROVAL_NOTE` | Textarea | `approval_note` | null | No | |

### Read-Only Rules

- approval row editable only by matching approver or admin

## Page 2301 - Operations Control Panel

| Item | Type | Source | Default | Read Only | LOV |
|---|---|---|---|---|---|
| `P2301_OPERATIONS_CONTROL_ID` | Hidden | PK | null | Always | |
| `P2301_PROJECT_ID` | Popup LOV | `project_id` | request value | No | `LOV_PROJECTS_ACTIVE` |
| `P2301_PROJECT_MANAGER_USER_ID` | Popup LOV | `project_manager_user_id` | null | No | `LOV_USERS_ACTIVE` |
| `P2301_PROJECT_CONTROLLER_USER_ID` | Popup LOV | `project_controller_user_id` | null | No | `LOV_USERS_ACTIVE` |
| `P2301_CURRENT_PHASE` | Select List | `current_phase` | `EXECUTION` | No | static |
| `P2301_BASELINE_BUDGET` | Number Field | `baseline_budget` | 0 | No | |
| `P2301_REVISED_BUDGET` | Number Field | `revised_budget` | 0 | No | |
| `P2301_COST_TO_DATE` | Number Field | `cost_to_date` | 0 | No for now | |
| `P2301_BILLING_TO_DATE` | Number Field | `billing_to_date` | 0 | No for now | |
| `P2301_COLLECTIONS_TO_DATE` | Number Field | `collections_to_date` | 0 | No for now | |
| `P2301_RESOURCE_SHORTAGE_FLAG` | Switch | `resource_shortage_flag` | `N` | No | |
| `P2301_CRITICAL_RISK_FLAG` | Switch | `critical_risk_flag` | `N` | No | |
| `P2301_PROJECT_STATUS_NOTE` | Textarea | `project_status_note` | null | No | |
| `P2301_SNAPSHOT_DATE` | Date Picker | `trunc(sysdate)` | No | |

## Page 2302 - Project Coordination Register

| Item | Type | Source | Default | Read Only | LOV |
|---|---|---|---|---|---|
| `P2302_COORDINATION_ID` | Hidden | PK | null | Always | |
| `P2302_PROJECT_ID` | Popup LOV | `project_id` | request value | No | `LOV_PROJECTS_ACTIVE` |
| `P2302_COORDINATION_DATE` | Date Picker | `trunc(sysdate)` | No | |
| `P2302_COORDINATION_TYPE` | Select List | `coordination_type` | `INTERNAL_MEETING` | No | static |
| `P2302_PARTY_NAME` | Text Field | `party_name` | null | No | |
| `P2302_SUBJECT` | Text Field | `subject` | null | No | |
| `P2302_ACTION_REQUIRED` | Textarea | `action_required` | null | No | |
| `P2302_RESPONSIBLE_USER_ID` | Popup LOV | `responsible_user_id` | null | No | `LOV_USERS_ACTIVE` |
| `P2302_TARGET_DATE` | Date Picker | `target_date` | null | No | |
| `P2302_CLOSURE_STATUS` | Select List | `closure_status` | `OPEN` | No | static |
| `P2302_CLOSURE_NOTE` | Textarea | `closure_note` | null | No | |

## Page 2401 - Site Task Allocation

| Item | Type | Source | Default | Read Only | Condition | LOV |
|---|---|---|---|---|---|---|
| `P2401_SITE_TASK_ID` | Hidden | PK | null | Always | Always | |
| `P2401_PROJECT_ID` | Popup LOV | `project_id` | request value | No | Always | `LOV_PROJECTS_ACTIVE` |
| `P2401_BRANCH_ID` | Popup LOV | `branch_id` | derive from project | No | project selected | branch by company |
| `P2401_ACTIVITY_ID` | Popup LOV | `activity_id` | null | No | Always | `LOV_ACTIVITIES` |
| `P2401_COST_CODE_ID` | Popup LOV | `cost_code_id` | null | No | Always | `LOV_COST_CODES` |
| `P2401_TASK_NO` | Text Field | `task_no` | null via numbering/manual | Yes on edit | Always | |
| `P2401_SITE_NAME` | Text Field | `site_name` | null | No | Always | |
| `P2401_TASK_TITLE` | Text Field | `task_title` | null | No | Always | |
| `P2401_TASK_TYPE` | Select List | `task_type` | `CIVIL` | No | Always | static |
| `P2401_PRIORITY_CODE` | Select List | `priority_code` | `MEDIUM` | No | Always | static |
| `P2401_ASSIGNED_EMPLOYEE_ID` | Popup LOV | `assigned_employee_id` | null | No | Always | `LOV_EMPLOYEES_ACTIVE` |
| `P2401_ASSIGNED_BY_USER_ID` | Popup LOV | `assigned_by_user_id` | current user | No | Always | `LOV_USERS_ACTIVE` |
| `P2401_PLANNED_START_DATE` | Date Picker | `planned_start_date` | trunc(sysdate) | No | Always | |
| `P2401_PLANNED_END_DATE` | Date Picker | `planned_end_date` | null | No | Always | |
| `P2401_PLANNED_HOURS` | Number Field | `planned_hours` | null | No | Always | |
| `P2401_STATUS_CODE` | Select List | `status_code` | `OPEN` | No | Always | static |
| `P2401_PROGRESS_PERCENT` | Number Field | `progress_percent` | 0 | Yes on create/edit outside admin | Always | |
| `P2401_INSTRUCTIONS` | Textarea | `instructions` | null | No | Always | |

## Page 2402 - Site Task Progress Update

### Header Items

| Item | Type | Source | Read Only | LOV |
|---|---|---|---|---|
| `P2402_SITE_TASK_ID` | Hidden | parent key | Always | |
| `P2402_TASK_NO` | Display Only | query | Always | |
| `P2402_PROJECT_ID` | Display Only | query | Always | |
| `P2402_ASSIGNED_EMPLOYEE_ID` | Display Only | query | Always | |
| `P2402_STATUS_CODE` | Display Only | query | Always | |
| `P2402_PROGRESS_PERCENT` | Display Only | query | Always | |

### IG Properties

| Column | Type | Default | Required | LOV |
|---|---|---|---|---|
| `PROGRESS_DATE` | Date Picker | trunc(sysdate) | Yes | |
| `EMPLOYEE_ID` | Popup LOV | assigned employee | No | `LOV_EMPLOYEES_ACTIVE` |
| `PROGRESS_PERCENT` | Number Field | 0 | Yes | |
| `WORK_DONE_SUMMARY` | Textarea | null | Yes | |
| `HOURS_SPENT` | Number Field | null | No | |
| `MATERIAL_USED_NOTE` | Textarea | null | No | |
| `EQUIPMENT_USED_NOTE` | Textarea | null | No | |
| `BLOCKER_ISSUE` | Textarea | null | No | |
| `SUPERVISOR_COMMENT` | Textarea | null | No | |
| `NEXT_ACTION` | Textarea | null | No | |

## Page 2403 - Site Daily Log

| Item | Type | Source | Default | Read Only | LOV |
|---|---|---|---|---|---|
| `P2403_SITE_DAILY_LOG_ID` | Hidden | PK | null | Always | |
| `P2403_PROJECT_ID` | Popup LOV | `project_id` | request value | No | `LOV_PROJECTS_ACTIVE` |
| `P2403_BRANCH_ID` | Popup LOV | `branch_id` | derive from project | No | branch by company |
| `P2403_SITE_NAME` | Text Field | `site_name` | null | No | |
| `P2403_LOG_DATE` | Date Picker | trunc(sysdate) | No | |
| `P2403_WEATHER_CODE` | Select List | `weather_code` | `CLEAR` | No | static |
| `P2403_SUPERVISOR_USER_ID` | Popup LOV | `supervisor_user_id` | current user | No | `LOV_USERS_ACTIVE` |
| `P2403_LABOR_COUNT` | Number Field | 0 | No | |
| `P2403_MAJOR_ACTIVITIES_DONE` | Textarea | `major_activities_done` | null | No | |
| `P2403_MATERIAL_RECEIVED` | Textarea | `material_received` | null | No | |
| `P2403_EQUIPMENT_USED` | Textarea | `equipment_used` | null | No | |
| `P2403_SAFETY_OBSERVATIONS` | Textarea | `safety_observations` | null | No | |
| `P2403_DELAY_NOTE` | Textarea | `delay_note` | null | No | |
| `P2403_GENERAL_REMARKS` | Textarea | `general_remarks` | null | No | |

## Page 2404 - Site Issue and Snag Register

| Item | Type | Source | Default | Read Only | Condition | LOV |
|---|---|---|---|---|---|---|
| `P2404_SITE_ISSUE_ID` | Hidden | PK | null | Always | Always | |
| `P2404_PROJECT_ID` | Popup LOV | `project_id` | request value | No | Always | `LOV_PROJECTS_ACTIVE` |
| `P2404_SITE_TASK_ID` | Popup LOV | `site_task_id` | request value | No | project selected | project task LOV |
| `P2404_ISSUE_NO` | Text Field | `issue_no` | null via numbering/manual | Yes on edit | Always | |
| `P2404_ISSUE_DATE` | Date Picker | trunc(sysdate) | No | Always | |
| `P2404_ISSUE_TYPE` | Select List | `issue_type` | `BLOCKER` | No | Always | static |
| `P2404_SEVERITY_CODE` | Select List | `severity_code` | `MEDIUM` | No | Always | static |
| `P2404_REPORTED_BY_USER_ID` | Popup LOV | `reported_by_user_id` | current user | No | Always | `LOV_USERS_ACTIVE` |
| `P2404_ASSIGNED_TO_USER_ID` | Popup LOV | `assigned_to_user_id` | null | No | Always | `LOV_USERS_ACTIVE` |
| `P2404_ISSUE_SUMMARY` | Text Field | `issue_summary` | null | No | Always | |
| `P2404_ISSUE_DETAIL` | Textarea | `issue_detail` | null | No | Always | |
| `P2404_TARGET_RESOLUTION_DATE` | Date Picker | `target_resolution_date` | null | No | severity high/critical recommended | |
| `P2404_STATUS_CODE` | Select List | `status_code` | `OPEN` | No | Always | static |
| `P2404_RESOLUTION_NOTE` | Textarea | `resolution_note` | null | No | status resolved/closed | |

## Page 2405 - Site Inspection Register

| Item | Type | Source | Default | Read Only | Condition | LOV |
|---|---|---|---|---|---|---|
| `P2405_INSPECTION_ID` | Hidden | PK | null | Always | Always | |
| `P2405_PROJECT_ID` | Popup LOV | `project_id` | request value | No | Always | `LOV_PROJECTS_ACTIVE` |
| `P2405_SITE_TASK_ID` | Popup LOV | `site_task_id` | request value | No | project selected | project task LOV |
| `P2405_INSPECTION_NO` | Text Field | `inspection_no` | null via numbering/manual | Yes on edit | Always | |
| `P2405_INSPECTION_DATE` | Date Picker | trunc(sysdate) | No | Always | |
| `P2405_INSPECTION_TYPE` | Select List | `inspection_type` | `INTERNAL` | No | Always | static |
| `P2405_INSPECTOR_USER_ID` | Popup LOV | `inspector_user_id` | current user | No | Always | `LOV_USERS_ACTIVE` |
| `P2405_AREA_DESC` | Text Field | `area_desc` | null | No | Always | |
| `P2405_RESULT_CODE` | Select List | `result_code` | `PASS` | No | Always | static |
| `P2405_OBSERVATION_NOTE` | Textarea | `observation_note` | null | No | Always | |
| `P2405_CORRECTIVE_ACTION` | Textarea | `corrective_action` | null | No | result requires rework | |
| `P2405_FOLLOWUP_DATE` | Date Picker | `followup_date` | null | No | result requires rework | |
| `P2405_STATUS_CODE` | Select List | `status_code` | `OPEN` | No | Always | static |

## Branch Matrix

| Page | Button / Event | Branch Target | Notes |
|---|---|---|---|
| 2101 | `BTN_OPEN_FOLLOWUP` | 2102 | pass `P2102_OPPORTUNITY_ID` |
| 2101 | `BTN_MOVE_TO_TENDERING` | 2201 | pass created tender id |
| 2103 | save success | 2101 | return to opportunity context |
| 2201 | `BTN_OPEN_COSTING` | 2202 | pass `P2202_TENDER_ID` |
| 2202 | analysis link or button | 2203 | pass `P2203_TENDER_ID` |
| 2203 | `BTN_SUBMIT_FOR_APPROVAL` | 2205 | approval register |
| 2204 | convert won tender | project master page | target project page to be finalized |
| 2401 | `BTN_OPEN_PROGRESS` | 2402 | pass task id |
| 2401 | `BTN_RAISE_ISSUE` | 2404 | pass project and task context |
| 2405 | save success | 2401 or 2402 | choose based on launch context |
