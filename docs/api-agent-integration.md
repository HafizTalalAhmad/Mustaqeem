# API and Agent Integration Strategy

## Objectives

- Enable secure integration with banks, biometric devices, mobile attendance apps, document systems, and third-party reporting tools.
- Allow future AI agents to read operational status, trigger approved workflows, and assist with analytics without bypassing controls.
- Keep all external communication observable, retryable, and auditable.

## Integration Patterns

### Inbound APIs

Use inbound APIs for:

- mobile attendance submissions
- biometric attendance imports
- bank statement pushes
- vendor or procurement integrations
- project progress updates from external site tools

Recommended pattern:

- ORDS endpoint
- request authentication
- payload validation
- insert to staging table
- business validation package
- success or error response with reference id

### Outbound APIs

Use outbound APIs for:

- bank account feed sync
- payment status checks
- employee or payroll exports
- client billing exports
- notifications to external apps

Recommended pattern:

- transaction creates outbound queue record
- job processes queue
- response stored in `int_message_log`
- retry rules for transient failures

## Bank Integration Design

Each bank account should optionally support:

- API provider
- client id / secret reference
- token expiry metadata
- statement fetch frequency
- posting date vs value date strategy
- auto-match tolerance rules
- narration parsing rules

Suggested flow:

1. Bank account is mapped to GL account.
2. Connection profile is configured and tested.
3. Statement lines are imported by API or file.
4. Auto-reconciliation suggests matches.
5. Finance user reviews exceptions.
6. Final reconciliation status is logged.

## Mobile Attendance Readiness

The later mobile app for site workers and supervisors should use APIs for:

- authentication
- assigned project list
- assigned worker list
- shift list
- attendance check-in/check-out
- geo-location capture
- selfie or biometric token reference
- offline sync queue

Required ERP-side entities already anticipated:

- employees
- project assignments
- attendance transactions
- gate movement logs
- API client credentials
- integration message log

## Agent Enablement

AI agents should not write directly to base tables. They should use:

- approved API endpoints
- controlled PL/SQL procedures
- reporting views
- task queues with approval rules

Safe agent use cases:

- prepare project status summaries
- identify missing attendance
- flag budget variance anomalies
- reconcile likely bank matches for review
- draft procurement follow-ups
- summarize expiring employee documents

Restricted agent actions:

- direct salary updates
- direct posting of vouchers
- unauthorized project budget revisions
- attachment deletion
- bank reconciliation final approval

## Recommended Service Catalog

- `POST /api/v1/attendance/check-in`
- `POST /api/v1/attendance/check-out`
- `POST /api/v1/attendance/import`
- `GET /api/v1/projects/{project_code}/summary`
- `GET /api/v1/projects/{project_code}/manpower`
- `GET /api/v1/employees/{employee_code}`
- `POST /api/v1/bank-statements/import`
- `POST /api/v1/vouchers/{voucher_no}/submit`
- `POST /api/v1/workflows/{entity}/{id}/approve`
- `GET /api/v1/reports/project-profitability`

## Security Controls

- OAuth2 or signed API keys
- IP allow-list for sensitive integrations
- encrypted secret storage
- payload signature support where required
- per-client rate limits
- API audit logging
- masking for salary and ID fields in agent-facing views
