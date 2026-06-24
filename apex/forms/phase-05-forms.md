# Phase 5 Forms

## P5-01 Executive Command Center Filters

- `Page Type`: Dashboard Parameter Form
- `Purpose`: drive executive dashboards by scope and period
- `Fields`:
  - company
  - branch
  - project portfolio
  - date from
  - date to
  - currency view
  - KPI layout

## P5-02 Project Health Dashboard Filters

- `Page Type`: Dashboard Parameter Form
- `Purpose`: analyze project risk and profitability
- `Fields`:
  - project
  - reporting month
  - compare against
  - show manpower metrics flag
  - show contracting metrics flag

## P5-03 Cash Forecast Parameters

- `Page Type`: Parameter Form
- `Purpose`: generate rolling cash forecast
- `Fields`:
  - company
  - forecast horizon months
  - include AP
  - include AR
  - include payroll
  - include retention
  - scenario

## P5-04 KPI Definition

- `Page Type`: Form + Report
- `Purpose`: define and govern KPI formulas
- `Fields`:
  - KPI code
  - KPI name
  - business owner
  - formula reference
  - calculation source view
  - threshold warning
  - threshold critical
  - active flag
- `Validations`:
  - source view required
  - thresholds numeric

## P5-05 Alert Rule Setup

- `Page Type`: Form + Report
- `Purpose`: configure automatic alerts
- `Fields`:
  - alert code
  - alert name
  - alert type
  - source KPI
  - threshold logic
  - recipient role
  - escalation days
  - active flag

## P5-06 Workforce Productivity Dashboard Filters

- `Page Type`: Parameter Form
- `Purpose`: filter workforce productivity analytics
- `Fields`:
  - project
  - employee category
  - skill category
  - reporting month
  - include overtime

## P5-07 AI Insight Review Queue

- `Page Type`: Interactive Report + Review Form
- `Purpose`: let human reviewers approve or dismiss system-generated insights
- `Columns`:
  - insight ID
  - domain
  - project
  - generated date
  - severity
  - recommendation summary
  - review status
- `Review Fields`:
  - reviewer note
  - action decision
  - assigned owner

## P5-08 Masked Reporting View Registry

- `Page Type`: Form + Report
- `Purpose`: govern reporting views exposed to APIs and agents
- `Fields`:
  - view code
  - view name
  - data domain
  - contains sensitive fields flag
  - masking policy
  - allowed client scope
  - active flag
