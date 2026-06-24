# Phase 3 - Inventory, Procurement, Fixed Assets, and Gate

## Goal

Extend the ERP into material control, procurement operations, asset lifecycle management, and physical gate/site controls.

## Business Outcomes

- Procurement teams can raise and approve purchasing transactions.
- Stores can receive, issue, transfer, and count stock.
- Project teams can trace material consumption by project and cost code.
- Asset controllers can manage fixed asset lifecycle and custodianship.
- Security and gate teams can record movement of workers, materials, vehicles, and equipment.

## Included Modules

- Item master
- Procurement workflow
- Inventory transactions
- Project material issue
- Tool issue register
- Fixed asset lifecycle
- Gate entry and exit controls

## Database Scope

Current schema objects used now:

- `inv_warehouses`
- `inv_items`
- `inv_transactions`
- `fa_assets`
- `gate_movements`

Recommended next object expansion:

- purchase requisition header and lines
- request for quotation header and lines
- purchase order header and lines
- GRN header and lines
- stock adjustment header and lines
- asset depreciation schedule
- gate pass header and lines

## APEX Pages

### Procurement and Inventory

- Item Master
- Warehouse Master
- Purchase Requisition
- RFQ
- Quotation Comparison
- Purchase Order
- GRN
- Material Issue
- Material Return
- Stock Transfer
- Stock Adjustment
- Physical Stock Count
- Inventory Dashboard

### Fixed Assets

- Asset Register
- Asset Acquisition
- Asset Assignment
- Asset Transfer
- Maintenance Log
- Depreciation Run
- Asset Disposal

### Gate

- Worker Entry and Exit
- Visitor Entry
- Vehicle Entry and Exit
- Material In Gate Pass
- Material Out Gate Pass
- Equipment Movement
- Security Incident Log

## Major Workflows

### Procure to Stock

1. User raises PR.
2. Approval is completed.
3. RFQ and quotation comparison are recorded.
4. PO is issued.
5. GRN updates stock.
6. AP invoice is matched later in finance.

### Stock to Project Consumption

1. Store receives material.
2. Material issue is created against project and cost code.
3. Inventory balance reduces.
4. Project consumption report updates.
5. Financial posting occurs per configuration if required.

### Asset Lifecycle

1. Asset acquired.
2. Asset capitalized.
3. Custodian and project assigned.
4. Maintenance recorded when needed.
5. Depreciation run processed.
6. Disposal handled with approval.

## Key Controls

- item type must distinguish stock, asset, service, and consumable items
- project issues should require project and cost code
- material-out gate pass should validate approved movement
- asset disposal should require approval and audit notes
- physical stock count variances should be logged and approved

## Reports in Phase 3

- item master list
- stock on hand by warehouse
- inventory valuation
- slow-moving stock
- PR to PO aging
- GRN pending invoice
- material issue by project
- fixed asset register
- depreciation schedule
- gate movement register
- material in and out summary

## Acceptance Criteria

- inventory can be received, issued, transferred, and adjusted
- procurement documents are traceable through their lifecycle
- project material consumption is visible in reports
- asset register and depreciation process are operational
- gate transactions are linked to site control activity

## UAT Scenarios

1. Raise a PR, issue a PO, receive goods, and verify stock balance.
2. Issue stock to a project and review consumption report.
3. Create an asset, assign it to a custodian, and run depreciation.
4. Log worker, material, and vehicle movement at the gate.

## Completion Gate

Phase 3 is complete when:

- store transactions run without manual spreadsheets
- procurement cycle is auditable
- asset and gate controls are accepted by operations
