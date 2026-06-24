# Future Objects Roadmap

This document tracks database objects that extend the current ERP foundation toward production completeness.

## Current Extension Script

- [db/schema_extensions.sql](/D:/Music/Blupoint/Mustaqeem/db/schema_extensions.sql)
- [db/packages_extensions.sql](/D:/Music/Blupoint/Mustaqeem/db/packages_extensions.sql)
- [db/seed_data_extensions.sql](/D:/Music/Blupoint/Mustaqeem/db/seed_data_extensions.sql)

## Object Groups Added

- workflow approval definitions and transactions
- HR leave requests and balances
- procurement requisition headers and lines
- purchase order headers and lines
- goods receipt headers and lines
- AP invoice headers and lines
- AR invoice headers and lines
- fixed asset depreciation run headers and lines

## Why These Are Separate

These objects are separated from the base schema so the project can:

- keep the core foundation readable
- stage incremental rollout by module
- review and revise operational document structures before folding them into a final production schema

## Recommended Next Enhancements

- procurement RFQ and quotation comparison tables
- inventory stock adjustment headers and lines
- payroll adjustments and loan tables
- customer receipts and supplier payments as distinct document tables
- asset maintenance detail tables
- notification queue tables
