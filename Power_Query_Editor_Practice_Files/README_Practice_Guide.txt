POWER QUERY EDITOR PRACTICE FILES

Files:
- Superstore_Practice.xlsx: practice data types, column quality, column distribution, and profiling.
  Intentional issues: OrderDate contains one invalid date; Sales contains one text value ("Check");
  Quantity has a blank value. Use Power Query to inspect and clean these.
- Employees.xlsx and Departments.xlsx: use for Inner Join and Left Outer Join on DepartmentID.
  Employees includes DepartmentID 104 (no matching department) and a blank DepartmentID.
  Departments includes DepartmentID 105 (no matching employee).
- Sales_2023.xlsx and Sales_2024.xlsx: append two yearly tables.
- Sales_January.xlsx, Sales_February.xlsx, Sales_March.xlsx: append three monthly tables.
- Sales_South.xlsx and Sales_West.xlsx: append regional tables.

Suggested workflow:
1. In Power BI Desktop, choose Home > Get data > Excel workbook.
2. Select a file and choose Transform Data.
3. Repeat to import the other files as separate queries where needed.
4. For Append, use Home > Append Queries.
5. For Merge, use Home > Merge Queries, select DepartmentID in both tables, then choose the join kind.
6. For data profiling, use the View tab and enable Column quality, Column distribution, and Column profile.
