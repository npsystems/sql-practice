# Self Joins

## 1. Overview
**Topic:**  
**Difficulty:** Intermediate  
**Status:** Completed  

## 2. Definition
**What is it?**

A SQL self join is a regular join where a table is joined with itself to compare rows within the same table. There is no SELF JOIN keyword in SQL. Instead, you use standard INNER JOIN or LEFT JOIN syntax and give the table two different aliases so the database treats it as two separate tables.


## 3. Syntax
```sql
-- General syntax
SELECT 
    a.column_name, 
    b.column_name
FROM table_name AS a
JOIN table_name AS b 
    ON a.common_field = b.common_field;
```
• Table Aliases. Giving the table two distinct aliases (like a and b) is mandatory so SQL knows which copy of the table you are referencing.
• Join Type. Use an INNER JOIN to only return rows that have a match in both instances, or a LEFT JOIN to keep all rows from the first instance even if they have no match.


## 4. Example

**SQL query:**  

```sql


## Example 1: Hierarchical Data (Employees and Managers)

Self joins are most commonly used when a table contains a hierarchy, such as an employees table where managers are also stored as employees.

### Sample `employees` Table

| employee_id | name | manager_id |
|---|---|---|
| 1 | Alice | NULL |
| 2 | Bob | 1 |
| 3 | Charlie | 1 |
| 4 | Diana | 2 |

**Goal:** Display each employee's name alongside their manager's name.

### SQL Query

```sql
SELECT 
    e.name AS employee,
    m.name AS manager
FROM employees AS e
LEFT JOIN employees AS m 
    ON e.manager_id = m.employee_id;
```

### Result

| employee | manager |
|---|---|
| Alice | NULL |
| Bob | Alice |
| Charlie | Alice |
| Diana | Bob |

**Why `LEFT JOIN`?**

Using a `LEFT JOIN` ensures Alice (the CEO with no manager) still appears in the results with a `NULL` manager. An `INNER JOIN` would exclude her.

---

## Example 2: Pairing Rows (Customers in the Same City)

You can also use a self join to find pairs of records that share a common attribute, such as customers living in the same city.

### Sample `customers` Table

| customer_id | name | city |
|---|---|---|
| 101 | Maria | Berlin |
| 102 | Ana | Madrid |
| 103 | Antonio | Madrid |

**Goal:** Find pairs of different customers who live in the same city.

### SQL Query

```sql
SELECT 
    a.name AS customer_1,
    b.name AS customer_2,
    a.city
FROM customers AS a
INNER JOIN customers AS b 
    ON a.city = b.city
WHERE a.customer_id < b.customer_id;
```

### Result

| customer_1 | customer_2 | city |
|---|---|---|
| Ana | Antonio | Madrid |

**Preventing Duplicate Pairs:**

- Using `a.customer_id <> b.customer_id` stops a customer from matching with themselves (e.g., Ana and Ana).
- Using `<` instead of `<>` goes one step further by preventing mirrored duplicates (showing "Ana & Antonio" without also showing "Antonio & Ana").

---

## Common Use Cases

- **Organizational Charts:** Link employees to supervisors or categories to parent categories.
- **Sequential Comparisons:** Compare a row to the previous or next row, such as comparing a user's current order date to their prior order date.
- **Finding Duplicates or Matches:** Identify records that share the same email address, location, or referral ID.

```
