# Finance and HRM Condition Matrix

## Conditions

| Condition Code | Expression | Usage |
|---|---|---|
| `COND_EMPLOYEE_EDITABLE` | `P3101_STATUS_CODE != 'INACTIVE'` | employee edits |
| `COND_PAYROLL_NOT_POSTED` | `P3201_POSTED_FLAG = 'N'` | payroll edits and submit |
| `COND_VOUCHER_NOT_POSTED` | `P3302_POSTED_FLAG = 'N'` | voucher line editability |
| `COND_BANK_FEED_ENABLED` | `P3401_DIRECT_FEED_ENABLED = 'Y'` | bank feed settings |

## Branches

| Page | Action | Target |
|---|---|---|
| 3101 | assign project | 3102 |
| 3103 | import complete | 3104 |
| 3201 | generate payroll | 3202 |
| 3402 | import complete | 3403 |
