# Inventory, Procurement, Fixed Assets, and Gate Pages

## Navigation Groups

- `Procurement`
- `Inventory`
- `Fixed Assets`
- `Gate`

## Page Numbering Block

- `4100-4199`: Inventory Masters
- `4200-4299`: Procurement
- `4300-4399`: Stock Transactions
- `4400-4499`: Fixed Assets
- `4500-4599`: Gate

## Page 4101 - Item Master

- `Page Type`: Report + Form
- `Primary Table`: `inv_items`

### Items

- `P4101_ITEM_ID`
- `P4101_ITEM_CODE`
- `P4101_ITEM_NAME`
- `P4101_ITEM_CATEGORY`
- `P4101_UOM_CODE`
- `P4101_ITEM_TYPE`
- `P4101_STANDARD_COST`
- `P4101_AVERAGE_COST`
- `P4101_REORDER_LEVEL`
- `P4101_SERIAL_TRACKING_FLAG`
- `P4101_BATCH_TRACKING_FLAG`

## Page 4102 - Warehouse Master

- `Page Type`: Report + Form
- `Primary Table`: `inv_warehouses`

## Page 4201 - Purchase Requisition

- `Page Type`: Header + Lines
- `Primary Tables`: `pr_requisition_headers`, `pr_requisition_lines`

### Header Items

- `P4201_REQUISITION_ID`
- `P4201_COMPANY_ID`
- `P4201_BRANCH_ID`
- `P4201_PROJECT_ID`
- `P4201_REQUISITION_NO`
- `P4201_REQUISITION_DATE`
- `P4201_REQUIRED_BY_DATE`
- `P4201_REQUESTER_USER_ID`
- `P4201_DEPARTMENT_ID`
- `P4201_PRIORITY_CODE`
- `P4201_STATUS_CODE`
- `P4201_REMARKS`

### Line Columns

- `LINE_NO`
- `ITEM_ID`
- `ITEM_DESCRIPTION`
- `UOM_CODE`
- `REQUESTED_QTY`
- `ESTIMATED_RATE`
- `ESTIMATED_AMOUNT`
- `PROJECT_ID`
- `COST_CODE_ID`
- `REMARKS`

### Processes

- header DML on `pr_requisition_headers`
- line IG DML on `pr_requisition_lines`
- on submit for approval:
  - call `pkg_workflow.initialize_workflow`

## Page 4202 - RFQ / Quotation Comparison

- `Page Type`: Comparison Workbench
- `Logical Source`: future RFQ and quotation tables

## Page 4203 - Procurement Approval Workbench

- `Page Type`: Workbench
- `Primary Table`: `wf_approval_transactions`
- `Default Use`: requisitions and future RFQ or PO approvals

## Page 4204 - Purchase Order

- `Page Type`: Header + Lines
- `Primary Tables`: `pr_purchase_orders`, `pr_purchase_order_lines`

### Header Items

- `P4204_PO_ID`
- `P4204_COMPANY_ID`
- `P4204_BRANCH_ID`
- `P4204_SUPPLIER_PARTY_ID`
- `P4204_PO_NO`
- `P4204_PO_DATE`
- `P4204_CURRENCY_CODE`
- `P4204_PAYMENT_TERMS`
- `P4204_DELIVERY_LOCATION`
- `P4204_PROJECT_ID`
- `P4204_STATUS_CODE`
- `P4204_REMARKS`

### Line Columns

- `LINE_NO`
- `ITEM_ID`
- `ITEM_DESCRIPTION`
- `ORDERED_QTY`
- `UNIT_RATE`
- `LINE_AMOUNT`
- `WAREHOUSE_ID`
- `PROJECT_ID`
- `COST_CODE_ID`

### Processes

- standard DML for manual PO entry
- optional button `CREATE_FROM_REQ`
  - call `pkg_procurement.create_purchase_order_from_requisition`

## Page 4301 - Goods Receipt Note

- `Page Type`: Header + Lines
- `Primary Tables`: `pr_goods_receipt_headers`, `pr_goods_receipt_lines`
- `Operational Link`: feeds `inv_transactions`

### Header Items

- `P4301_GRN_ID`
- `P4301_COMPANY_ID`
- `P4301_WAREHOUSE_ID`
- `P4301_SUPPLIER_PARTY_ID`
- `P4301_PO_ID`
- `P4301_GRN_NO`
- `P4301_RECEIPT_DATE`
- `P4301_INVOICE_REFERENCE`
- `P4301_STATUS_CODE`

### Line Columns

- `LINE_NO`
- `ITEM_ID`
- `ORDERED_QTY`
- `RECEIVED_QTY`
- `ACCEPTED_QTY`
- `REJECTED_QTY`
- `BATCH_NO`
- `SERIAL_NO`
- `UNIT_COST`

### Processes

- header DML on `pr_goods_receipt_headers`
- line IG DML on `pr_goods_receipt_lines`
- on post:
  - call `pkg_procurement.post_goods_receipt`

## Page 4302 - Material Issue

- `Page Type`: Header + Lines
- `Operational Link`: feeds `inv_transactions`

## Page 4303 - Stock Transfer / Adjustment

- `Page Type`: Header + Lines

## Page 4401 - Asset Register

- `Page Type`: Report + Form
- `Primary Table`: `fa_assets`

## Page 4402 - Depreciation Run

- `Page Type`: Wizard
- `Primary Tables`: `fa_depreciation_runs`, `fa_depreciation_lines`

### Steps

- select company and run period
- calculate depreciation
- review generated lines
- approve or mark ready for posting

### Process Hooks

- calculate:
  - call `pkg_assets_ext.calculate_depreciation_run`
- review detail grid from `fa_depreciation_lines`

## Page 4501 - Worker Entry and Exit

- `Page Type`: Quick Entry Form
- `Primary Table`: `gate_movements`

## Page 4502 - Material In / Out Gate Pass

- `Page Type`: Header + Lines
- `Primary Table`: `gate_movements`

## Page 4503 - Equipment Movement

- `Page Type`: Report + Form
- `Primary Table`: `gate_movements`
