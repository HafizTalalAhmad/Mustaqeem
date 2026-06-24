# Inventory, Procurement, Fixed Assets, and Gate Shared Components

## LOV_WAREHOUSES

```sql
select warehouse_code || ' - ' || warehouse_name d,
       warehouse_id r
from inv_warehouses
order by warehouse_code
```

## LOV_ITEMS_ACTIVE

```sql
select item_code || ' - ' || item_name d,
       item_id r
from inv_items
order by item_code
```

## LOV_SUPPLIERS

```sql
select party_code || ' - ' || party_name d,
       party_id r
from core_parties
where party_type = 'VENDOR'
  and is_active = 'Y'
order by party_name
```

## LOV_PROJECTS_ACTIVE

```sql
select project_code || ' - ' || project_name d,
       project_id r
from pm_projects
where status_code in ('DRAFT','ACTIVE','ONHOLD')
order by project_code
```

## LOV_COST_CODES

```sql
select cost_code || ' - ' || cost_code_name d,
       cost_code_id r
from core_cost_codes
order by cost_code
```

## LOV_REQUISITIONS_APPROVED

```sql
select requisition_no d,
       requisition_id r
from pr_requisition_headers
where status_code = 'APPROVED'
order by requisition_no desc
```

## LOV_PURCHASE_ORDERS_OPEN

```sql
select po_no d,
       po_id r
from pr_purchase_orders
where status_code in ('APPROVED','ISSUED')
order by po_no desc
```

## LOV_PROCUREMENT_STATUS

```text
STATIC2:Draft;DRAFT,Submitted;SUBMITTED,Approved;APPROVED,Rejected;REJECTED,Closed;CLOSED,Cancelled;CANCELLED
```

## LOV_GRN_STATUS

```text
STATIC2:Draft;DRAFT,Submitted;SUBMITTED,Approved;APPROVED,Posted;POSTED,Cancelled;CANCELLED
```

## LOV_WORKFLOW_ENTITY_PROCUREMENT

```text
STATIC2:Purchase Requisitions;PR_REQUISITION_HEADERS
```

## LOV_ASSETS_ACTIVE

```sql
select asset_code || ' - ' || asset_name d,
       asset_id r
from fa_assets
where status_code = 'ACTIVE'
order by asset_code
```

## Shared Validations

### VAL_REQUISITION_LINES_EXIST

```plsql
declare
    l_lines number;
begin
    select count(*)
      into l_lines
      from pr_requisition_lines
     where requisition_id = :P4201_REQUISITION_ID;

    if l_lines = 0 then
        return 'At least one requisition line is required.';
    end if;

    return null;
end;
```

### VAL_GRN_ACCEPTED_REJECTED

```plsql
return case
    when nvl(:ACCEPTED_QTY, 0) + nvl(:REJECTED_QTY, 0) <> nvl(:RECEIVED_QTY, 0)
    then 'Accepted quantity plus rejected quantity must equal received quantity.'
end;
```

### VAL_DEPRECIATION_PERIOD

```plsql
return case
    when :P4402_RUN_PERIOD is null
    then 'Run period is required.'
end;
```

## Shared Processes

### PROC_STOCK_REFRESH

Inference:
stock movement pages should eventually drive a richer inventory posting engine. For now, use controlled DML against `inv_transactions`.

### PROC_DEPRECIATION_RUN

```plsql
begin
    pkg_assets_ext.calculate_depreciation_run(
        p_company_id           => :P4402_COMPANY_ID,
        p_run_period           => :P4402_RUN_PERIOD,
        p_depreciation_run_id  => :P4402_DEPRECIATION_RUN_ID
    );
end;
```

### PROC_INIT_PROCUREMENT_WORKFLOW

```plsql
begin
    pkg_workflow.initialize_workflow(
        p_workflow_code => 'PR_REQ',
        p_entity_name   => 'PR_REQUISITION_HEADERS',
        p_entity_pk     => to_char(:P4201_REQUISITION_ID),
        p_company_id    => :P4201_COMPANY_ID,
        p_branch_id     => :P4201_BRANCH_ID
    );
end;
```

### PROC_PROCUREMENT_APPROVE_STEP

```plsql
declare
    l_user_id sec_users.user_id%type;
begin
    select user_id
      into l_user_id
      from sec_users
     where username = :APP_USER;

    pkg_workflow.approve_step(
        p_approval_txn_id   => :P4203_APPROVAL_TXN_ID,
        p_approver_user_id  => l_user_id,
        p_decision          => :P4203_DECISION,
        p_note              => :P4203_APPROVAL_NOTE
    );
end;
```

### PROC_CREATE_PO_FROM_REQUISITION

```plsql
begin
    pkg_procurement.create_purchase_order_from_requisition(
        p_requisition_id    => :P4204_SOURCE_REQUISITION_ID,
        p_supplier_party_id => :P4204_SUPPLIER_PARTY_ID,
        p_po_no             => :P4204_PO_NO,
        p_po_id             => :P4204_PO_ID
    );
end;
```

### PROC_POST_GRN

```plsql
begin
    pkg_procurement.post_goods_receipt(
        p_grn_id => :P4301_GRN_ID
    );
end;
```
