# Project Management Shared Components

## Shared LOV Definitions

Use named LOVs where possible so pages remain consistent.

## LOV_PROJECTS_ACTIVE

```sql
select project_code || ' - ' || project_name d,
       project_id r
from pm_projects
where status_code in ('DRAFT', 'ACTIVE')
order by project_code
```

## LOV_MARKETING_OPEN_OPPORTUNITIES

```sql
select opportunity_no || ' - ' || project_name d,
       opportunity_id r
from pm_marketing_opportunities
where status_code in ('NEW', 'FOLLOW_UP', 'QUALIFIED')
order by expected_tender_date nulls last, opportunity_no
```

## LOV_TENDERS_ACTIVE

```sql
select tender_no d,
       tender_id r
from pm_tenders
where status_code not in ('LOST', 'CANCELLED')
order by tender_no
```

## LOV_USERS_ACTIVE

```sql
select full_name d,
       user_id r
from sec_users
where is_active = 'Y'
order by full_name
```

## LOV_EMPLOYEES_ACTIVE

```sql
select employee_code || ' - ' || full_name d,
       employee_id r
from hr_employees
where status_code = 'ACTIVE'
order by employee_code
```

## LOV_CUSTOMERS

```sql
select party_code || ' - ' || party_name d,
       party_id r
from core_parties
where party_type = 'CUSTOMER'
  and is_active = 'Y'
order by party_name
```

## LOV_CONSULTANTS

Inference:
consultants are currently stored in `core_parties` and can be filtered either by a future type or by setup rule. Until a distinct type exists, reuse customer/vendor party maintenance carefully.

Suggested interim LOV:

```sql
select party_code || ' - ' || party_name d,
       party_id r
from core_parties
where is_active = 'Y'
order by party_name
```

## LOV_COST_CODES

```sql
select cost_code || ' - ' || cost_code_name d,
       cost_code_id r
from core_cost_codes
order by cost_code
```

## LOV_ACTIVITIES

```sql
select activity_code || ' - ' || activity_name d,
       activity_id r
from core_activities
order by activity_code
```

## LOV_TENDER_SCENARIOS

Static LOV:

- Good;GOOD
- Middle;MIDDLE
- Bad;BAD

## Shared Validations

### VAL_PROBABILITY_RANGE

- Type: PL/SQL function returning boolean

```plsql
return :P2101_PROBABILITY_PERCENT between 0 and 100;
```

### VAL_TENDER_DUE_DATE

```plsql
return :P2201_TENDER_DUE_DATE >= :P2201_TENDER_RECEIVED_DATE;
```

### VAL_SITE_TASK_DATES

```plsql
return :P2401_PLANNED_END_DATE is null
   or :P2401_PLANNED_START_DATE is null
   or :P2401_PLANNED_END_DATE >= :P2401_PLANNED_START_DATE;
```

### VAL_PROGRESS_RANGE

```plsql
return :PROGRESS_PERCENT between 0 and 100;
```

## Shared Page Processes

### PROC_MOVE_OPPORTUNITY_TO_TENDER

Used from Page 2101 button `BTN_MOVE_TO_TENDERING`.

```plsql
declare
    l_tender_id pm_tenders.tender_id%type;
begin
    pkg_projects.convert_opportunity_to_tender(
        p_opportunity_id => :P2101_OPPORTUNITY_ID,
        p_tender_no      => :P2101_NEW_TENDER_NO,
        p_company_id     => :P2101_COMPANY_ID,
        p_branch_id      => :P2101_BRANCH_ID,
        p_tender_id      => l_tender_id
    );

    :P2101_CREATED_TENDER_ID := l_tender_id;
end;
```

### PROC_CALCULATE_TENDER_SCENARIOS

Used from Page 2202 or 2203 recalculate action.

```plsql
begin
    pkg_projects.calculate_tender_scenarios(
        p_tender_id         => :P2202_TENDER_ID,
        p_overhead_percent  => :P2203_OVERHEAD_PERCENT_INPUT,
        p_risk_percent      => :P2203_RISK_PERCENT_INPUT,
        p_markup_percent    => :P2203_MARKUP_PERCENT_INPUT
    );
end;
```

### PROC_REFRESH_SITE_TASK_PROGRESS

Used after IG save on Page 2402.

```plsql
begin
    pkg_projects.refresh_site_task_progress(
        p_site_task_id => :P2402_SITE_TASK_ID
    );
end;
```

### PROC_CONVERT_WON_TENDER_TO_PROJECT

Used from a future tender award action page or modal.

```plsql
declare
    l_project_id pm_projects.project_id%type;
begin
    pkg_projects.convert_won_tender_to_project(
        p_tender_id    => :P2204_TENDER_ID,
        p_project_code => :P2204_PROJECT_CODE,
        p_project_name => :P2204_PROJECT_NAME,
        p_branch_id    => :P2204_BRANCH_ID,
        p_project_id   => l_project_id
    );

    :P2204_CREATED_PROJECT_ID := l_project_id;
end;
```

## Authorization Schemes

- `AUTH_PROJECT_MARKETING`
- `AUTH_PROJECT_TENDERING`
- `AUTH_PROJECT_OPERATIONS`
- `AUTH_PROJECT_SITE`

Suggested mapping:

- Marketing users: Pages 2101-2103
- Tender team: Pages 2201-2205
- Operations managers: Pages 2301-2302
- Site users: Pages 2401-2405
