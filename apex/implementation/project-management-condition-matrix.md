# Project Management Condition Matrix

This matrix centralizes server-side and client-side conditions for PM pages.

## Server-Side Conditions

| Condition Code | Expression | Usage |
|---|---|---|
| `COND_HAS_OPPORTUNITY` | `P2101_OPPORTUNITY_ID is not null` | follow-up summary, attachments |
| `COND_OPEN_OPPORTUNITY` | `P2101_STATUS_CODE in ('NEW','FOLLOW_UP','QUALIFIED')` | next follow-up required |
| `COND_TENDER_EDITABLE` | `P2201_STATUS_CODE in ('DRAFT','IN_PROGRESS','UNDER_REVIEW','RETURNED')` | tender edit controls |
| `COND_TENDER_APPROVED_OR_FINAL` | `P2202_STATUS_CODE in ('APPROVED','SUBMITTED','WON','LOST','CANCELLED')` | costing read-only |
| `COND_WON_TENDER` | `P2204_TENDER_STATUS = 'WON'` | convert to project controls |
| `COND_SITE_ISSUE_RESOLUTION` | `P2404_STATUS_CODE in ('RESOLVED','CLOSED')` | resolution note required |
| `COND_INSPECTION_REWORK` | `P2405_RESULT_CODE = 'REWORK_REQUIRED'` | corrective action and follow-up date |

## Client-Side Dynamic Conditions

| Page | Trigger | Action |
|---|---|---|
| 2101 | status change | toggle next follow-up required state |
| 2202 | IG rate/qty change | recalculate scenario amounts |
| 2203 | scenario change | refresh displayed analysis row |
| 2404 | severity change | highlight target resolution date |
| 2405 | result change | show/hide rework-only fields |

## Read-Only Conditions

| Page | Item/Region | Condition |
|---|---|---|
| 2101 | `P2101_OPPORTUNITY_NO` | existing row |
| 2201 | tender status and audit fields | existing row after approval |
| 2202 | costing IG | tender final statuses |
| 2203 | cost result items | always display-only |
| 2204 | submission number | existing row |
| 2401 | progress percent | non-admin users |
| 2402 | task header | always display-only |

## Authorization Matrix

| Authorization Scheme | Allowed Pages |
|---|---|
| `AUTH_PROJECT_MARKETING` | 2101, 2102, 2103 |
| `AUTH_PROJECT_TENDERING` | 2201, 2202, 2203, 2204, 2205 |
| `AUTH_PROJECT_OPERATIONS` | 2301, 2302 |
| `AUTH_PROJECT_SITE` | 2401, 2402, 2403, 2404, 2405 |
