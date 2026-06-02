# Lab 3: Keys, Constraints, and Joins in Practice


**Student Name:** Sahasri Nunemuntala and Kelvin Idoko

**Student Number:** N10010782 and N01777723

**Course:** SQL Server Database Dev

**Database:** AdventureWorks2022

---

## Lab Overview

This lab demonstrates the implementation of foundational T-SQL scripting concepts using Microsoft SQL Server and the AdventureWorks2022 database.

The lab includes:

- Variables and dynamic reporting filters
- Conditional business logic using IF...ELSE
- Parameterized stored procedures
- Scalar-valued functions
- Inline table-valued functions
- SQLCMD variables
- Deployment automation using SQLCMD scripts

All database objects were created under the **OperationalReporting** schema following enterprise SQL Server development standards.

---

## File Structure

| File | Task(s) | Description |
|------|----------|-------------|
| create_schema.sql | Task 1 | Creates the OperationalReporting schema |
| variable_examples.sql | Tasks 2, 3 | Variables, reporting filters, and IF...ELSE logic |
| sqlcmd_examples.sql | Task 9 | SQLCMD variables and parameterized reporting |
| usp_GetEmployeesByJobTitle.sql | Task 4 | Employee reporting stored procedure |
| usp_GetInventoryAnalysis.sql | Task 5 | Inventory analysis stored procedure |
| ufn_GetFullName.sql | Task 6 | Scalar-valued function |
| ufn_GetProductsByColor.sql | Task 7, 8 | Inline table-valued function, Function validation and execution screenshots |
| deploy_all.sql | Task 10 | Deployment automation script |
| screenshots/ |


## Task Summary

### Task 1 – Create Operational Reporting Schema

Created the `OperationalReporting` schema with existence validation to ensure safe repeated execution.

### Task 2 – T-SQL Variables and Dynamic Reporting Filters

Implemented reusable variables using:

- DECLARE
- SET
- PRINT
- SELECT

Generated dynamic employee and product reports based on variable values.

### Task 3 – Conditional Business Logic

Implemented sales classification logic using IF...ELSE statements.

Sales categories:

| Sales Amount | Classification |
|-------------|---------------|
| Less than 1000 | Low Sales |
| 1000 – 5000 | Medium Sales |
| Greater than 5000 | High Sales |

### Task 4 – Employee Reporting Stored Procedure

Created:

```sql
OperationalReporting.usp_GetEmployeesByJobTitle
```

Features:

- Parameter validation
- Employee filtering by job title
- Vacation hour filtering
- Sorted results by vacation hours

### Task 5 – Inventory Analysis Stored Procedure

Created:

```sql
OperationalReporting.usp_GetInventoryAnalysis
```

Features:

- Reorder threshold parameter
- Inventory analysis reporting
- Parameter validation
- Sorted output

### Task 6 – Scalar-Valued Function

Created:

```sql
OperationalReporting.ufn_GetFullName
```

Features:

- Accepts first and last name
- Handles NULL values
- Returns formatted full name

### Task 7 – Inline Table-Valued Function

Created:

```sql
OperationalReporting.ufn_GetProductsByColor
```

Features:

- Product filtering by color
- Excludes NULL colors
- Returns reusable product reporting data

### Task 8 – Function Validation

Successfully executed:

```sql
SELECT OperationalReporting.ufn_GetFullName('John','Smith');
```

and

```sql
SELECT *
FROM OperationalReporting.ufn_GetProductsByColor('Red');
```

to validate functionality.

### Task 9 – SQLCMD Variables

Implemented SQLCMD variables:

```sql
:setvar ProductColor Red
:setvar MinPrice 1000
```

Used parameterized reporting based on user-defined values.

### Task 10 – Deployment Automation

Created deployment script:

```sql
deploy_all.sql
```

Utilized SQLCMD include statements:

```sql
:r
```

to automate deployment of schemas, procedures, functions, and reporting scripts.

---

## Execution Instructions

1. Connect to SQL Server.
2. Restore the AdventureWorks2022 database.
3. Execute `create_schema.sql`.
4. Execute scripts within the variables folder.
5. Execute stored procedure scripts.
6. Execute function scripts.
7. Enable SQLCMD Mode when running SQLCMD scripts.
8. Execute `deploy_all.sql` to deploy all components.

---

## Screenshots

Execution screenshots demonstrating successful completion of all tasks are included in the `screenshots` folder.

---

