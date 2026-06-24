# Inventory, Procurement, Fixed Assets, and Gate Page Properties

## Page 4101 - Item Master

| Item | Type | Default | Read Only | LOV |
|---|---|---|---|---|
| `P4101_ITEM_ID` | Hidden | null | Always | |
| `P4101_ITEM_CODE` | Text Field | null via numbering/manual | Yes on edit | |
| `P4101_ITEM_NAME` | Text Field | null | No | |
| `P4101_ITEM_CATEGORY` | Text Field | null | No | |
| `P4101_UOM_CODE` | Text Field | null | No | |
| `P4101_ITEM_TYPE` | Select List | `STOCK` | No | static |
| `P4101_STANDARD_COST` | Number Field | 0 | No | |
| `P4101_AVERAGE_COST` | Number Field | 0 | No | |
| `P4101_REORDER_LEVEL` | Number Field | null | No | |
| `P4101_SERIAL_TRACKING_FLAG` | Switch | `N` | No | |
| `P4101_BATCH_TRACKING_FLAG` | Switch | `N` | No | |

## Page 4102 - Warehouse Master

| Item | Type | Default | Read Only |
|---|---|---|---|
| `P4102_WAREHOUSE_ID` | Hidden | null | Always |
| `P4102_COMPANY_ID` | Popup LOV | current company | No |
| `P4102_BRANCH_ID` | Popup LOV | null | No |
| `P4102_PROJECT_ID` | Popup LOV | null | No |
| `P4102_WAREHOUSE_CODE` | Text Field | null | Yes on edit |
| `P4102_WAREHOUSE_NAME` | Text Field | null | No |

## Page 4301 - Goods Receipt Note

| Field | Type | Default | Required | LOV |
|---|---|---|---|---|
| Warehouse | Popup LOV | null | Yes | `LOV_WAREHOUSES` |
| Supplier | Popup LOV | null | Yes | `LOV_VENDORS` |
| Receipt Date | Date Picker | trunc(sysdate) | Yes | |
| Item | Popup LOV | null | Yes | `LOV_ITEMS_ACTIVE` |
| Received Quantity | Number Field | 0 | Yes | |
| Accepted Quantity | Number Field | 0 | Yes | |
| Rejected Quantity | Number Field | 0 | Yes | |

## Page 4302 - Material Issue

| Field | Type | Default | Required | LOV |
|---|---|---|---|---|
| Project | Popup LOV | null | Yes | `LOV_PROJECTS_ACTIVE` |
| Warehouse | Popup LOV | null | Yes | `LOV_WAREHOUSES` |
| Item | Popup LOV | null | Yes | `LOV_ITEMS_ACTIVE` |
| Issue Quantity | Number Field | 0 | Yes | |
| Cost Code | Popup LOV | null | Yes | `LOV_COST_CODES` |
| Activity | Popup LOV | null | No | `LOV_ACTIVITIES` |

## Page 4401 - Asset Register

| Item | Type | Default | Read Only | LOV |
|---|---|---|---|---|
| `P4401_ASSET_ID` | Hidden | null | Always | |
| `P4401_ASSET_CODE` | Text Field | null via numbering/manual | Yes on edit | |
| `P4401_ASSET_NAME` | Text Field | null | No | |
| `P4401_PURCHASE_DATE` | Date Picker | null | No | |
| `P4401_IN_SERVICE_DATE` | Date Picker | null | No | |
| `P4401_PROJECT_ID` | Popup LOV | null | No | `LOV_PROJECTS_ACTIVE` |
| `P4401_CUSTODIAN_EMPLOYEE_ID` | Popup LOV | null | No | `LOV_EMPLOYEES_ACTIVE` |

## Page 4501 - Worker Entry and Exit

| Item | Type | Default | Read Only | LOV |
|---|---|---|---|---|
| `P4501_MOVEMENT_DATETIME` | Date/Time Picker | systimestamp | No | |
| `P4501_MOVEMENT_TYPE` | Select List | `WORKER_IN` | No | static |
| `P4501_BRANCH_ID` | Popup LOV | null | No | branches LOV |
| `P4501_PROJECT_ID` | Popup LOV | null | No | `LOV_PROJECTS_ACTIVE` |
| `P4501_EMPLOYEE_ID` | Popup LOV | null | No | `LOV_EMPLOYEES_ACTIVE` |

## Page 4502 - Material In / Out Gate Pass

| Item | Type | Default | Read Only | LOV |
|---|---|---|---|---|
| `P4502_MOVEMENT_TYPE` | Select List | `MATERIAL_OUT` | No | static |
| `P4502_PROJECT_ID` | Popup LOV | null | No | `LOV_PROJECTS_ACTIVE` |
| `P4502_ITEM_ID` | Popup LOV | null | No | `LOV_ITEMS_ACTIVE` |
| `P4502_VEHICLE_NO` | Text Field | null | No | |
