# Phase Delivery Plan

This document turns the ERP roadmap into an execution sequence that can be implemented, tested, and approved phase by phase.

## Delivery Sequence

1. [Phase 1 - Foundation and Control Layer](phases/phase-01-foundation.md)
2. [Phase 2 - Project, HRM, Payroll, and Finance Core](phases/phase-02-core-operations.md)
3. [Phase 3 - Inventory, Procurement, Fixed Assets, and Gate](phases/phase-03-operations-control.md)
4. [Phase 4 - Integrations, Subcontracting, Billing, and Mobile Readiness](phases/phase-04-integrations-mobile.md)
5. [Phase 5 - Analytics, Forecasting, and Optimization](phases/phase-05-analytics-optimization.md)

## Phase Governance

Each phase should contain:

- approved functional scope
- finalized APEX page list
- database object list
- integration points
- reports and dashboards
- security roles
- UAT scenarios
- go-live acceptance criteria

## Program Rules

- No later phase should bypass controls designed in an earlier phase.
- All operational transactions that affect finance must have a posting rule or an explicit non-posting rule.
- Shared masters must be stabilized in Phase 1 before mass transaction entry begins.
- Project, cost center, and company dimensions should remain mandatory wherever financially relevant.

## Rollout Recommendation

- Use one pilot company and one pilot branch first.
- Use a limited number of projects in UAT:
  - one manpower project
  - one contracting project
- Use production-like users for Finance, HR, Projects, and Store during UAT.
- Freeze numbering rules and master data ownership before go-live.
