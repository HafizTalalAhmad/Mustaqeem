# Phase 1 Forms

## P1-01 User Management

- `Page Type`: Form + Report
- `Purpose`: maintain application users and status
- `Regions`:
  - user search report
  - user form
  - assigned roles summary
- `Fields`:
  - username
  - full name
  - email
  - mobile number
  - active flag
- `Validations`:
  - username unique
  - email format valid
- `Actions`:
  - create user
  - activate or deactivate user
  - reset password hook if APEX local auth is used

## P1-02 Role Management

- `Page Type`: Form + Report
- `Purpose`: define authorization roles
- `Fields`:
  - role code
  - role name
  - description
  - active flag
- `Validations`:
  - role code unique
  - role name required

## P1-03 User Role Mapping

- `Page Type`: Form + Interactive Grid
- `Purpose`: map users to multiple roles
- `Header Fields`:
  - user
  - effective from
  - effective to
- `Grid Fields`:
  - role
  - active flag
- `Validations`:
  - no duplicate role for same user

## P1-04 Company Setup

- `Page Type`: Form + Report
- `Purpose`: maintain legal entities
- `Regions`:
  - company list
  - company details
  - address and tax details
  - control settings
- `Fields`:
  - company code
  - company name
  - short name
  - base currency
  - tax registration number
  - legal address
  - reporting calendar
  - active flag
- `Validations`:
  - company code unique
  - base currency required
  - tax registration required when tax enabled

## P1-05 Branch Setup

- `Page Type`: Form + Report
- `Purpose`: maintain company branches
- `Fields`:
  - company
  - branch code
  - branch name
  - city
  - country
  - address
  - active flag
- `Validations`:
  - unique branch code per company
  - branch requires parent company

## P1-06 Party Master

- `Page Type`: Form + Report
- `Purpose`: maintain client, vendor, subcontractor, and bank master records
- `Regions`:
  - party list
  - identity details
  - contact details
  - accounting and tax profile
- `Fields`:
  - party type
  - party code
  - party name
  - tax registration number
  - contact person
  - mobile
  - email
  - address
  - city
  - country
  - active flag
- `Dynamic Actions`:
  - show banking fields when party type is `BANK`
- `Validations`:
  - code unique within party type
  - valid email format

## P1-07 Cost Center Setup

- `Page Type`: Master Form Pattern
- `Purpose`: maintain cost centers
- `Fields`:
  - company
  - cost center code
  - cost center name
  - remarks
  - active flag

## P1-08 Cost Code Setup

- `Page Type`: Master Form Pattern
- `Purpose`: maintain detailed cost codes
- `Fields`:
  - company
  - cost code
  - cost code name
  - cost group
  - active flag
- `Validations`:
  - cost code unique by company

## P1-09 Activity Setup

- `Page Type`: Master Form Pattern
- `Purpose`: maintain project activities
- `Fields`:
  - company
  - activity code
  - activity name
  - active flag

## P1-10 Bank Account Setup

- `Page Type`: Form + Report
- `Purpose`: map operational bank accounts to GL accounts
- `Regions`:
  - bank account list
  - account details
  - integration settings
- `Fields`:
  - company
  - bank
  - GL account
  - account name
  - account number
  - IBAN
  - currency
  - direct feed enabled
  - feed provider
  - reconciliation rule set
- `Dynamic Actions`:
  - enable feed configuration fields only when direct feed enabled is `Y`
- `Validations`:
  - account number required
  - GL account required
  - GL account must be posting account

## P1-11 Chart of Accounts

- `Page Type`: Tree + Form
- `Purpose`: maintain hierarchical COA
- `Regions`:
  - account tree
  - account form
  - balance preview
- `Fields`:
  - company
  - account code
  - account name
  - parent account
  - account type
  - normal balance
  - posting allowed
  - active flag
- `Validations`:
  - parent cannot be self
  - posting account cannot have child accounts when transactions exist

## P1-12 Project Master

- `Page Type`: Master-Detail Form
- `Purpose`: create manpower and contracting projects
- `Regions`:
  - project header
  - commercial details
  - manpower project details
  - contracting project details
  - control settings
  - attachments
- `Fields`:
  - company
  - branch
  - project code
  - project name
  - project type
  - client
  - consultant
  - contractor
  - parent project
  - start date
  - end date
  - revised end date
  - contract value
  - currency
  - retention percent
  - billing method
  - costing method
  - city
  - site address
  - status
- `Manpower Fields`:
  - billing basis
  - overtime billing policy
  - billing cycle
  - camp required
  - transport allocation
- `Contracting Fields`:
  - BOQ reference
  - tender value
  - progress certification cycle
  - retention release terms
  - LD clause
- `Dynamic Actions`:
  - project type toggles manpower and contracting regions
- `Validations`:
  - end date must be after start date
  - client required
  - contract value non-negative

## P1-13 Project Control Setup

- `Page Type`: Form
- `Purpose`: configure project managers and control settings
- `Fields`:
  - project
  - cost center
  - project manager
  - project controller
  - site engineer
  - camp required
  - timesheet required
  - overtime billing policy
  - billing cycle
  - progress cert cycle

## P1-14 Employee Master

- `Page Type`: Master-Detail Form
- `Purpose`: maintain employee core profile
- `Regions`:
  - bio and identity
  - employment details
  - payroll details
  - bank details
  - documents summary
  - assignment history
- `Fields`:
  - employee code
  - full name
  - nationality
  - national ID
  - passport number
  - visa type
  - joining date
  - department
  - designation
  - employee category
  - skill category
  - branch
  - default project
  - basic salary
  - housing allowance
  - transport allowance
  - other allowance
  - bank
  - bank account number
  - overtime eligible
  - status
- `Validations`:
  - employee code unique
  - joining date required
  - default project must be active if provided

## P1-15 Employee Assignment

- `Page Type`: Form + Interactive Grid
- `Purpose`: assign employees to projects over time
- `Header Fields`:
  - employee
- `Grid Fields`:
  - project
  - branch
  - assignment start date
  - assignment end date
  - primary flag
- `Validations`:
  - start date required
  - end date cannot be before start date
  - only one active primary assignment per employee
