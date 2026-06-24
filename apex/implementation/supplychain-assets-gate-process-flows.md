# Inventory, Procurement, Fixed Assets, and Gate Process Flows

## Item Master

- create item
- save controls
- if asset type selected, show asset-related controls

## Purchase Requisition

- save draft
- validate at least one line
- submit
- initialize approval workflow
- approve from procurement workbench
- branch to RFQ

## Purchase Order

- create from approved requisition/RFQ
- default supplier, project, and delivery details
- approve
- print/send
- branch to GRN

## Goods Receipt Note

- receive quantities
- validate accepted vs rejected
- save
- post stock movement through `PROC_POST_GRN`

## Procurement Approval Workbench

- filter pending requisitions by approver
- open source requisition
- capture decision and note
- call `PROC_PROCUREMENT_APPROVE_STEP`
- refresh requisition status summary

## Material Issue

- select project and warehouse
- validate available stock
- save
- post stock movement

## Asset Register

- create asset
- assign project/custodian
- save
- branch to depreciation or maintenance pages

## Depreciation Run

- select company and run period
- validate run inputs
- call `PROC_DEPRECIATION_RUN`
- review generated depreciation lines
- approve or hold for finance review

## Worker / Material / Equipment Gate

- capture movement
- validate linked employee/item/asset where required
- save
