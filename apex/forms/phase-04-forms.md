# Phase 4 Forms

## P4-01 API Client Registry

- `Page Type`: Form + Report
- `Purpose`: maintain authorized systems and apps
- `Fields`:
  - client code
  - client name
  - auth type
  - active flag
  - allowed scope
  - rate limit profile
- `Validations`:
  - client code unique

## P4-02 Integration Endpoint Setup

- `Page Type`: Form + Report
- `Purpose`: configure inbound and outbound interfaces
- `Fields`:
  - endpoint code
  - endpoint name
  - direction
  - endpoint URL
  - HTTP method
  - auth profile
  - active flag
  - retry policy
  - timeout seconds
- `Dynamic Actions`:
  - show URL and method only where required by protocol

## P4-03 Bank Feed Configuration

- `Page Type`: Form
- `Purpose`: configure direct bank integration per bank account
- `Fields`:
  - bank account
  - feed provider
  - API base URL
  - client credential reference
  - token expiry timestamp
  - fetch frequency
  - statement date strategy
  - auto-match tolerance
  - narration parsing rule set
  - active flag
- `Validations`:
  - direct feed enabled bank account required

## P4-04 Integration Message Log

- `Page Type`: Interactive Report + Modal Review
- `Purpose`: monitor inbound and outbound messages
- `Filters`:
  - endpoint
  - direction
  - processing status
  - date range
  - reference key
- `Columns`:
  - message ID
  - endpoint
  - direction
  - reference key
  - processing status
  - error message
  - created at
- `Actions`:
  - view payload
  - retry failed record
  - mark ignored

## P4-05 Subcontract Register

- `Page Type`: Master-Detail Form
- `Purpose`: maintain subcontract agreements under contracting projects
- `Header Fields`:
  - project
  - subcontract number
  - subcontractor
  - start date
  - end date
  - contract value
  - retention percent
  - payment terms
  - status
- `Grid Fields`:
  - BOQ or work package
  - quantity
  - rate
  - amount
- `Validations`:
  - project must be contracting type

## P4-06 Subcontract Progress Entry

- `Page Type`: Header + Interactive Grid
- `Purpose`: capture subcontract work completion
- `Header Fields`:
  - subcontract
  - progress period
  - certificate number
  - progress date
  - status
- `Grid Fields`:
  - work package
  - previous quantity
  - current quantity
  - cumulative quantity
  - certified amount
  - retention amount

## P4-07 Client Billing / IPC

- `Page Type`: Transaction Header + Lines Pattern
- `Purpose`: bill clients based on manpower or contracting progress
- `Header Fields`:
  - project
  - client
  - billing number
  - billing date
  - period from
  - period to
  - billing type
  - retention percent
  - status
- `Grid Fields`:
  - basis line
  - description
  - quantity
  - rate
  - amount
  - retention amount
  - net bill amount
- `Dynamic Actions`:
  - billing type toggles manpower basis versus progress basis fields

## P4-08 Retention Tracker

- `Page Type`: Form + Interactive Report
- `Purpose`: track retention deduction and release
- `Header Filters`:
  - project
  - client or subcontractor
  - document type
- `Columns`:
  - source document
  - gross amount
  - retention percent
  - retention amount
  - released amount
  - outstanding retention
  - due release date
  - status

## P4-09 Mobile Attendance Sync Monitor

- `Page Type`: Dashboard + Drilldown
- `Purpose`: monitor attendance submissions from mobile channels
- `Summary Cards`:
  - pending sync
  - failed sync
  - duplicate records
  - approved records
- `Drilldown Columns`:
  - batch ID
  - employee
  - project
  - check-in time
  - location captured
  - source
  - sync status
  - error reason

## P4-10 Error Queue Review

- `Page Type`: Interactive Report + Action Form
- `Purpose`: review and clear integration errors
- `Columns`:
  - queue type
  - reference key
  - source system
  - error message
  - retry count
  - last retry date
  - status
- `Actions`:
  - retry
  - assign issue
  - close
