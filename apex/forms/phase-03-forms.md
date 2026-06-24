# Phase 3 Forms

## P3-01 Item Master

- `Page Type`: Master-Detail Form
- `Purpose`: maintain stock, service, asset, and consumable items
- `Regions`:
  - item identity
  - costing and inventory controls
  - reorder policy
  - supplier defaults
- `Fields`:
  - item code
  - item name
  - item category
  - UOM
  - item type
  - standard cost
  - average cost
  - reorder level
  - minimum quantity
  - maximum quantity
  - serial tracking flag
  - batch tracking flag
  - active flag
- `Dynamic Actions`:
  - show asset control fields when item type is `ASSET`

## P3-02 Warehouse Master

- `Page Type`: Master Form Pattern
- `Purpose`: maintain warehouses and project stores
- `Fields`:
  - company
  - branch
  - project optional
  - warehouse code
  - warehouse name
  - location
  - active flag

## P3-03 Purchase Requisition

- `Page Type`: Transaction Header + Lines Pattern
- `Purpose`: request material or service procurement
- `Header Fields`:
  - company
  - branch
  - project
  - requisition date
  - required by date
  - requester
  - department
  - priority
  - status
- `Grid Fields`:
  - item
  - description
  - UOM
  - requested quantity
  - estimated rate
  - estimated amount
  - project
  - cost code
  - remarks
- `Validations`:
  - required by date not before requisition date
  - at least one line required

## P3-04 RFQ and Quotation Comparison

- `Page Type`: Master-Detail + Comparison Grid
- `Purpose`: collect supplier quotes and select best offer
- `Header Fields`:
  - RFQ number
  - requisition reference
  - issue date
  - close date
- `Quote Grid Fields`:
  - supplier
  - item
  - quoted quantity
  - rate
  - delivery days
  - payment terms
  - selected flag
- `Validations`:
  - only one selected quote per item line

## P3-05 Purchase Order

- `Page Type`: Transaction Header + Lines Pattern
- `Purpose`: issue formal purchase orders
- `Header Fields`:
  - company
  - supplier
  - PO number
  - PO date
  - currency
  - payment terms
  - delivery location
  - project optional
  - status
- `Grid Fields`:
  - item
  - description
  - ordered quantity
  - unit rate
  - amount
  - tax
  - warehouse
  - project
  - cost code

## P3-06 Goods Receipt Note

- `Page Type`: Transaction Header + Lines Pattern
- `Purpose`: receive purchased goods into stock
- `Header Fields`:
  - company
  - warehouse
  - supplier
  - PO reference
  - receipt date
  - invoice reference optional
  - status
- `Grid Fields`:
  - item
  - ordered quantity
  - received quantity
  - accepted quantity
  - rejected quantity
  - batch number
  - serial number
  - unit cost
- `Validations`:
  - accepted plus rejected must equal received
  - receipt quantity cannot exceed open PO quantity unless override

## P3-07 Material Issue

- `Page Type`: Transaction Header + Lines Pattern
- `Purpose`: issue stock to project consumption
- `Header Fields`:
  - company
  - warehouse
  - issue date
  - project
  - receiver
  - reference type
  - status
- `Grid Fields`:
  - item
  - available quantity
  - issue quantity
  - unit cost
  - amount
  - cost code
  - activity
  - remarks
- `Validations`:
  - issue quantity cannot exceed available quantity without authorization
  - project and cost code required

## P3-08 Stock Transfer and Adjustment

- `Page Type`: Transaction Header + Lines Pattern
- `Purpose`: move stock between warehouses or adjust balances
- `Header Fields`:
  - transaction type
  - from warehouse
  - to warehouse
  - transaction date
  - reason
  - status
- `Grid Fields`:
  - item
  - quantity
  - unit cost
  - remarks
- `Dynamic Actions`:
  - hide `to warehouse` for adjustments

## P3-09 Asset Register and Acquisition

- `Page Type`: Master-Detail Form
- `Purpose`: create and maintain asset master data
- `Regions`:
  - asset identity
  - acquisition details
  - depreciation settings
  - assignment details
- `Fields`:
  - asset code
  - asset name
  - asset category
  - asset class
  - purchase date
  - in-service date
  - acquisition cost
  - residual value
  - useful life months
  - depreciation method
  - project
  - custodian employee
  - location
  - status
- `Validations`:
  - in-service date not before purchase date
  - useful life required for depreciable assets

## P3-10 Depreciation Run

- `Page Type`: Wizard
- `Purpose`: calculate and confirm period depreciation
- `Steps`:
  - choose company and period
  - preview eligible assets
  - calculate depreciation
  - review journals
  - post results

## P3-11 Worker Entry and Exit

- `Page Type`: Quick Entry Form
- `Purpose`: capture worker site movement
- `Fields`:
  - movement datetime
  - movement type
  - branch
  - project
  - employee
  - gate pass number optional
  - remarks
- `Dynamic Actions`:
  - when employee selected, show current assignment and status

## P3-12 Material In and Out Gate Pass

- `Page Type`: Header + Interactive Grid
- `Purpose`: control material movement through gate
- `Header Fields`:
  - gate pass number
  - movement type
  - branch
  - project
  - vehicle number
  - requester
  - movement datetime
  - status
- `Grid Fields`:
  - item
  - quantity
  - unit
  - related document
  - remarks
- `Validations`:
  - material out must reference approved issue or dispatch document

## P3-13 Equipment Movement

- `Page Type`: Form + Report
- `Purpose`: record asset and equipment entry or exit
- `Fields`:
  - movement datetime
  - project
  - asset
  - vehicle number optional
  - movement type
  - gate pass number
  - remarks
