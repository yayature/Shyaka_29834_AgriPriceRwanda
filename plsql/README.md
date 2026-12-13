
# Phase V — PL/SQL Development

**Project:** AgriPrice Rwanda  
**Student Name:** Shyaka Ntaganda Yannick  
**Student ID:** 29834  
**Group:** D  
**Course:** Database Development with PL/SQL  
**Database:** Oracle 21c XE  
**Schema:** YANNICK_ADMIN

---

## 1. Overview

AgriPrice Rwanda is a database system for managing agricultural prices collected from markets in Rwanda.

The PL/SQL implementation will provide database operations for creating and managing market price records, maintaining product prices, retrieving price information, validating records, and analyzing price trends.

The implementation will use procedures, functions, a package, explicit cursors, bulk processing, exception handling, transaction control, and analytical window functions.

The existing database tables will be used:

- PROVINCE
- DISTRICT
- MARKET
- PRODUCT
- MARKET_PRICE_RECORD
- PRODUCT_PRICE
- FOOD_PRICE_INDEX

No additional tables or columns are required for this phase.

## 2. Planned Procedures

Four procedures will be developed.

| Procedure | Business purpose | Parameters |
|---|---|---|
| PRC_CREATE_PRICE_RECORD | Creates a new market price record. | IN: market ID, price date, currency. OUT: generated record ID. |
| PRC_ADD_PRODUCT_PRICE | Adds a product price to an existing market price record. | IN: record ID, product ID, observed price. |
| PRC_UPDATE_PRODUCT_PRICE | Updates an existing product price. | IN: product price ID. IN OUT: new observed price, normalized to the column's precision and returned to the caller. |
| PRC_DELETE_PRICE_RECORD | Deletes a market price record and its dependent records according to the existing foreign-key rules. | IN: record ID. |

The procedures will use the existing table relationships and constraints. Invalid references, invalid prices, and missing records will be handled with appropriate exceptions.

## 3. Planned Functions

Four functions will be developed.

| Function | Purpose |
|---|---|
| FN_GET_AVG_PRODUCT_PRICE | Calculates the average observed price for a product. |
| FN_GET_LATEST_PRODUCT_PRICE | Retrieves the latest observed price for a product at a specified market. |
| FN_GET_PRICE_CHANGE | Calculates the percentage change between two prices. |
| FN_VALIDATE_PRICE_RECORD | Checks whether a market price record has valid associated product-price data. |

The functions will return values that can be used by procedures, SQL queries, and other PL/SQL programs.

## 4. Package Design

One package named `PKG_AGRIPRICE` will group related public procedures and functions.

The package specification will expose the operations that other database users or programs need to call.

The package body will contain their implementations and at least one private helper procedure or function. The private helper will only be accessible inside the package.

This design improves organization, reuse, and maintainability.

## 5. Explicit Cursor and Bulk Processing

An explicit cursor will be used to retrieve multiple product-price records for validation.

The implementation will use `BULK COLLECT` to fetch records in batches and `FORALL` where appropriate to perform bulk DML operations.

This approach reduces repeated communication between the PL/SQL engine and SQL engine when processing multiple records.

The cursor and bulk-processing logic will be included in the PL/SQL package.

## 6. Design Questions

### 6.1 Which business problem does each procedure or function solve, and why is the logic implemented in the database?

The procedures and functions support the main operations of AgriPrice Rwanda.

- Creating market price records allows price observations to be organized by market and date.
- Adding product prices records the prices of individual agricultural products.
- Updating product prices allows corrections to existing observations.
- Deleting a market price record removes an unwanted record and its dependent data according to the database constraints.
- Average-price calculations help users understand typical product prices.
- Latest-price lookup provides recent price information for a market and product.
- Price-change calculation helps identify increases or decreases.
- Record validation helps identify incomplete or invalid price records.

These operations are implemented in the database to keep important rules close to the data, support reuse, and reduce the risk of different applications applying inconsistent rules.

### 6.2 How will the code adapt if a column's data type or size changes?

The implementation will use `%TYPE` to declare variables and parameters based on existing table columns.

Where complete table records are needed, `%ROWTYPE` will be used.

For example:

`PRODUCT_PRICE.OBSERVED_PRICE%TYPE`

This reduces dependence on manually repeating column data types and sizes in PL/SQL declarations.

### 6.3 Which values may change, and how will hardcoding be avoided?

Values such as market IDs, product IDs, record IDs, prices, dates, and currency will be passed through parameters.

The implementation will retrieve information from the database instead of assuming fixed IDs or values.

The code will avoid hardcoding specific product names, market names, and record IDs.

### 6.4 Which Oracle errors can each subprogram raise, and how will they be presented?

The implementation will handle relevant Oracle exceptions, including:

- `NO_DATA_FOUND` — when a requested record does not exist.
- `TOO_MANY_ROWS` — when a query expected to return one row returns multiple rows.
- `DUP_VAL_ON_INDEX` — when a duplicate value violates a unique constraint.
- `VALUE_ERROR` — when a value cannot be assigned or converted correctly.
- `ZERO_DIVIDE` — when a calculation attempts division by zero.
- `INVALID_NUMBER` — when an invalid numeric conversion occurs.

User-defined exceptions will also be used for invalid business conditions, such as a negative observed price or an invalid market-price relationship.

Each subprogram will handle errors with clear messages that explain the problem.

### 6.5 Should COMMIT be inside a procedure or controlled by the caller?

The caller will normally control `COMMIT` and `ROLLBACK`.

This allows multiple related operations to be treated as one transaction. For example, a caller can create a market price record and add its product prices before committing.

If one operation fails, the caller can roll back the transaction so that incomplete work is not saved.

Savepoints will be used in transaction tests to demonstrate controlled rollback.

### 6.6 What will the window functions tell the business, and what decisions can they support?

Four analytical queries will be implemented.

1. **RANK() — Price ranking across markets:** Identifies markets with higher or lower prices for a selected product. This can help users compare market prices.
2. **LAG() — Previous price comparison:** Retrieves the previous recorded price and helps identify price increases or decreases over time.
3. **LEAD() — Next price comparison:** Retrieves the next recorded price and helps examine how prices change between consecutive observations.
4. **AVG() OVER() — Running average:** Calculates an average price over a sequence of observations. This helps users understand price trends over time.

These analyses will use the existing market and product price data.

### 6.7 How will all PL/SQL objects be proven to compile without errors?

After creating the PL/SQL objects, compilation will be checked using Oracle data dictionary views such as `USER_OBJECTS` and `USER_ERRORS`.

The implementation will verify that all required procedures, functions, package specifications, and package bodies have a `VALID` status.

Any compilation errors will be corrected before testing.

### 6.8 What naming convention will be used?

The following naming conventions will be applied consistently:

| Object or identifier | Convention | Example |
|---|---|---|
| Procedures | PRC_ | PRC_CREATE_PRICE_RECORD |
| Functions | FN_ | FN_GET_AVG_PRODUCT_PRICE |
| Packages | PKG_ | PKG_AGRIPRICE |
| Explicit cursors | CUR_ | CUR_PRICE_RECORDS |
| Exceptions | EX_ | EX_INVALID_PRICE |
| Parameters | P_ | P_MARKET_ID |
| Local variables | V_ | V_TOTAL_PRICE |
| Constants | C_ | C_MAX_PRICE |

Names will be descriptive and use uppercase letters with underscores.

## 7. Window Function Scripts

The following analytical scripts will be created in `plsql/analytics/`:

| Script | Business question | Window function |
|---|---|---|
| 01_price_ranking.sql | Which markets have the highest prices for a product? | RANK() |
| 02_previous_price.sql | How does the current price compare with the previous observation? | LAG() |
| 03_next_price.sql | What is the next recorded price for a product? | LEAD() |
| 04_running_average.sql | How does the average price develop over time? | AVG() OVER() |

Each script will include the business question it answers and a query using the existing database tables.

## 8. Testing Plan

Testing will cover all procedures, functions, package operations, and analytical queries.

The following questions will guide testing:

1. Do normal inputs produce the expected results?
2. Do edge cases and boundary values behave correctly?
3. Are invalid inputs rejected with understandable error messages?
4. Do the actual results match the expected results?
5. If an operation fails during a transaction, does rollback leave the database unchanged?

Tests will cover valid and invalid market IDs, product IDs, record IDs, prices, missing records, duplicate data where applicable, and calculations involving zero or missing values.

Transaction tests will use savepoints and rollback to verify that failed operations do not leave unintended changes.

## 9. Project Folder Structure

The Phase V files will be organized as follows:

```text
plsql/
│
├── README.md
│
├── procedures/
│   ├── 01_create_price_record.sql
│   ├── 02_add_product_price.sql
│   ├── 03_update_product_price.sql
│   └── 04_delete_price_record.sql
│
├── functions/
│   ├── 01_get_avg_product_price.sql
│   ├── 02_get_latest_product_price.sql
│   ├── 03_get_price_change.sql
│   └── 04_validate_price_record.sql
│
├── packages/
│   ├── 01_pkg_agriprice_spec.sql
│   └── 02_pkg_agriprice_body.sql
│
└── analytics/
    ├── 01_price_ranking.sql
    ├── 02_previous_price.sql
    ├── 03_next_price.sql
    └── 04_running_average.sql

tests/
├── procedure_tests.sql
├── function_tests.sql
├── package_tests.sql
├── cursor_bulk_tests.sql
└── transaction_rollback_test.sql

screenshots/
```

## 10. Compilation and Final Verification

Before submission, the following checks will be completed:

- All procedures compile successfully.
- All functions compile successfully.
- The package specification and body compile successfully.
- The explicit cursor and bulk-processing implementation works correctly.
- All four analytical queries execute successfully.
- Normal, edge, and invalid-input tests are completed.
- Transaction rollback is demonstrated.
- Screenshots show the correct database/PDB identity.
- All scripts include the student's name, student ID, group, and project name in their comment headers.

**End of Phase V Design Document**
