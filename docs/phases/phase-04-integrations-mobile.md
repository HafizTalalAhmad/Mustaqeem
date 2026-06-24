# Phase 4 - Integrations, Subcontracting, Billing, and Mobile Readiness

## Goal

Connect the ERP to external systems and complete the advanced project-commercial capabilities required for a mature construction platform.

## Business Outcomes

- Bank feeds or bank API imports reduce manual reconciliation effort.
- Biometric and mobile attendance channels are prepared.
- Contracting projects support subcontract and billing workflows.
- External systems and agents can interact through governed APIs.

## Included Modules

- bank API integration
- biometric integration
- mobile attendance APIs
- subcontract management
- project billing and retention
- integration monitoring
- agent-safe service layer

## Integration Scope

- bank connection profiles
- statement fetch and import jobs
- biometric device or attendance vendor interface
- mobile app authentication and attendance endpoints
- outbound notifications and webhook logs
- staged external data import and error handling

## APEX Pages

- API Client Registry
- Integration Endpoint Setup
- Integration Message Log
- Error Queue Review
- Bank Feed Configuration
- Subcontractor Contract Register
- Subcontract Progress Entry
- Client Billing / IPC
- Retention Tracker
- Mobile Sync Monitor

## Major Workflows

### Mobile Attendance

1. Worker is assigned to project.
2. Mobile app authenticates through API.
3. Check-in includes employee, project, time, and location.
4. Staging and validation run.
5. Approved attendance updates HR and project views.

### Bank Feed Import

1. API or file fetch runs.
2. Statement lines land in import log.
3. Matching routine proposes reconciliation.
4. Exceptions routed to finance review.

### Subcontract Billing

1. Subcontract defined against project.
2. Progress entry captured.
3. Billing certified.
4. Retention calculated and tracked.
5. Payable and project cost updated.

## Key Controls

- all external requests must be authenticated and logged
- sensitive endpoints should be role-restricted and rate-limited
- mobile attendance should support anti-duplicate logic
- bank tokens and secrets should be stored securely outside page source
- subcontract certificates should preserve approval history

## Reports in Phase 4

- integration success and failure dashboard
- bank feed reconciliation summary
- biometric import exception report
- mobile attendance sync status
- subcontract liability summary
- project billing and collection status
- retention outstanding report

## Acceptance Criteria

- at least one pilot bank account supports automated statement ingestion
- mobile attendance APIs are documented and testable
- biometric or external attendance import works through staging
- project billing and retention flows support pilot contracting project
- integration logs and error queues are visible to administrators

## UAT Scenarios

1. Import bank statement through configured source and reconcile results.
2. Push sample attendance from external channel into staging and approve it.
3. Create subcontract progress and bill against a contracting project.
4. Review integration errors and retry failed messages.

## Completion Gate

Phase 4 is complete when:

- at least one external integration runs reliably
- contracting commercial workflow is accepted
- mobile attendance interface is ready for app team consumption
