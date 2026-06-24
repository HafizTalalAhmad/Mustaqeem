# Phase 1 - Foundation and Control Layer

## Goal

Establish the core ERP backbone required for every later module:

- security
- shared masters
- organization structure
- chart of accounts
- project and employee base records
- financial posting control
- APEX navigation shell

## Business Outcomes

- Users can log in with role-based access.
- Core master data exists in one controlled structure.
- Finance can define the chart of accounts and bank account mapping.
- HR can register employees at the master level.
- Projects team can register manpower and contracting projects.
- APEX application shell is ready for expansion in later phases.

## Included Modules

- Setup and administration
- Security
- Master data
- Project master
- Employee master
- Chart of accounts
- Bank account setup
- Posting engine foundation
- Dashboard shell

## Database Scope

Use and finalize these object groups first:

- `sec_*`
- `core_*`
- `pm_projects`
- `pm_project_controls`
- `hr_employees`
- `hr_employee_assignments`
- `fin_account_heads`
- `fin_bank_accounts`
- `sys_attachments`
- `int_api_clients`
- `int_integration_endpoints`

## APEX Pages

### Administration

- Login
- Home Dashboard Shell
- User Management
- Role Management
- User Role Mapping
- Navigation and Menu Control

### Setup

- Company Setup
- Branch Setup
- Department Setup
- Cost Center Setup
- Cost Code Setup
- Activity Setup
- UOM Setup
- Currency Setup
- Tax Setup
- Bank Setup
- Bank Account Setup
- Number Series Setup
- Approval Matrix Setup

### Core Operations

- Client Master
- Vendor Master
- Subcontractor Master
- Project Master
- Project Control Setup
- Employee Master
- Employee Assignment
- Chart of Accounts
- Financial Period Setup

## Important Form Fields

### Company Setup

- company code
- company name
- base currency
- tax registration
- legal address
- reporting calendar

### Bank Account Setup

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

### Employee Master

- employee code
- full name
- nationality
- ID and passport references
- joining date
- department
- designation
- default project
- salary summary
- bank details
- overtime eligibility
- active status

### Project Master

- project code
- project name
- project type
- client
- dates
- contract value
- currency
- billing method
- costing method
- city
- site address
- status

## Security Roles in Phase 1

- ERP_SUPER_ADMIN
- MASTER_DATA_ADMIN
- FINANCE_MANAGER
- HR_MANAGER
- PROJECT_MANAGER
- AUDITOR_VIEW

## Reports in Phase 1

- company register
- branch register
- project register
- employee register
- chart of accounts
- bank account mapping list
- user-role matrix
- missing master data audit

## Workflow Rules

- master records can be saved as draft if required by business
- critical masters must be approved before operational use when maker-checker is enabled
- project activation requires company, client, dates, and project type
- employee activation requires joining date, department, and status
- bank account activation requires linked GL account

## Acceptance Criteria

- users can access pages according to role
- company, branch, department, cost center, and cost code masters can be maintained
- project master supports manpower and contracting project types
- employee master can be created and assigned to a project
- chart of accounts supports parent-child structure and posting flag
- bank accounts are mapped to GL accounts
- base dashboard and navigation are usable on desktop and tablet

## UAT Scenarios

1. Create a company, branch, and department structure.
2. Define a chart of accounts and map at least one bank account.
3. Create one manpower project and one contracting project.
4. Create five sample employees and assign them to projects.
5. Confirm role-based access across admin, finance, HR, and project users.

## Completion Gate

Phase 1 is complete when:

- core masters are approved
- role design is signed off
- finance opening structure is accepted
- pilot users can navigate the application without blockers
