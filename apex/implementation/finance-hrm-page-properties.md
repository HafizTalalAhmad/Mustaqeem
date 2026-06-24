# Finance and HRM Page Properties

## Page 3101 - Employee Master

| Item | Type | Default | Read Only | LOV |
|---|---|---|---|---|
| `P3101_EMPLOYEE_ID` | Hidden | null | Always | |
| `P3101_EMPLOYEE_CODE` | Text Field | null via numbering/manual | Yes on edit | |
| `P3101_FULL_NAME` | Text Field | null | No | |
| `P3101_NATIONALITY_CODE` | Text Field | null | No | |
| `P3101_NATIONAL_ID_NO` | Text Field | null | No | |
| `P3101_PASSPORT_NO` | Text Field | null | No | |
| `P3101_VISA_TYPE` | Select List | `WORK VISA` | No | static |
| `P3101_DATE_OF_JOINING` | Date Picker | trunc(sysdate) | No | |
| `P3101_DEPARTMENT_ID` | Popup LOV | null | No | `LOV_DEPARTMENTS` |
| `P3101_BRANCH_ID` | Popup LOV | null | No | branches LOV |
| `P3101_DEFAULT_PROJECT_ID` | Popup LOV | null | No | `LOV_PROJECTS_ACTIVE` |
| `P3101_BASIC_SALARY` | Number Field | 0 | No | |
| `P3101_BANK_PARTY_ID` | Popup LOV | null | No | `LOV_BANKS` |
| `P3101_STATUS_CODE` | Select List | `ACTIVE` | No | static |

## Page 3104 - Attendance Register

| Column | Type | Default | Required |
|---|---|---|---|
| `ATTENDANCE_DATE` | Date Picker | null | Yes |
| `SHIFT_CODE` | Select List | `GENERAL` | No |
| `IN_TIME` | Time Picker | null | No |
| `OUT_TIME` | Time Picker | null | No |
| `NORMAL_HOURS` | Number Field | 0 | Yes |
| `OVERTIME_HOURS` | Number Field | 0 | No |
| `ATTENDANCE_STATUS` | Select List | `PRESENT` | Yes |
| `ATTENDANCE_SOURCE` | Select List | `MANUAL` | Yes |

## Page 3201 - Payroll Run

| Item | Type | Default | Read Only |
|---|---|---|---|
| `P3201_PAYROLL_RUN_ID` | Hidden | null | Always |
| `P3201_COMPANY_ID` | Popup LOV | current company | No |
| `P3201_PAYROLL_MONTH` | Month Picker | current month | No |
| `P3201_RUN_TYPE` | Select List | `REGULAR` | No |
| `P3201_STATUS_CODE` | Display Only | `DRAFT` | Always |
| `P3201_POSTED_FLAG` | Display Only | `N` | Always |

## Page 3302 - Journal Voucher

| Item/Column | Type | Default | Read Only | LOV |
|---|---|---|---|---|
| `P3302_VOUCHER_NO` | Text Field | null via numbering/manual | Yes on edit | |
| `P3302_VOUCHER_DATE` | Date Picker | trunc(sysdate) | No | |
| `P3302_VOUCHER_TYPE` | Select List | `JV` | No | static |
| `ACCOUNT_ID` | Popup LOV | null | No unless posted | `LOV_FIN_ACCOUNTS_POSTING` |
| `COST_CENTER_ID` | Popup LOV | null | No unless posted | `LOV_COST_CENTERS` |
| `COST_CODE_ID` | Popup LOV | null | No unless posted | `LOV_COST_CODES` |
| `DEBIT_AMOUNT` | Number Field | 0 | No unless posted | |
| `CREDIT_AMOUNT` | Number Field | 0 | No unless posted | |

## Page 3401 - Bank Account Setup

| Item | Type | Default | Read Only | LOV |
|---|---|---|---|---|
| `P3401_BANK_ACCOUNT_ID` | Hidden | null | Always | |
| `P3401_COMPANY_ID` | Popup LOV | current company | No | `LOV_COMPANIES` |
| `P3401_BANK_PARTY_ID` | Popup LOV | null | No | `LOV_BANKS` |
| `P3401_ACCOUNT_ID` | Popup LOV | null | No | `LOV_FIN_ACCOUNTS_POSTING` |
| `P3401_DIRECT_FEED_ENABLED` | Switch | `N` | No | |
| `P3401_FEED_PROVIDER` | Select List | null | No | static |

## Page 3403 - Bank Reconciliation Workbench

| Item | Type | Default | Read Only |
|---|---|---|---|
| `P3403_BANK_ACCOUNT_ID` | Popup LOV | null | No |
| `P3403_STATEMENT_DATE_FROM` | Date Picker | null | No |
| `P3403_STATEMENT_DATE_TO` | Date Picker | null | No |
| `P3403_MATCHED_AMOUNT` | Number Field | 0 | No |
