# Inventory, Procurement, Fixed Assets, and Gate Condition Matrix

## Conditions

| Condition Code | Expression | Usage |
|---|---|---|
| `COND_ITEM_ASSET_TYPE` | `P4101_ITEM_TYPE = 'ASSET'` | asset-related item fields |
| `COND_GRN_QTY_MATCH` | `accepted + rejected = received` | GRN validation |
| `COND_MATERIAL_OUT` | `P4502_MOVEMENT_TYPE = 'MATERIAL_OUT'` | related document required |
| `COND_ASSET_ACTIVE` | `P4401_STATUS_CODE = 'ACTIVE'` | assignment and movement |

## Branches

| Page | Action | Target |
|---|---|---|
| 4201 | approved requisition | 4202 |
| 4203 | goods receipt | 4301 |
| 4401 | run depreciation | 4402 |
| 4502 | save success | gate register/report |
