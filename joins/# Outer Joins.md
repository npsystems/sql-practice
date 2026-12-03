# Outer Joins

## 1. Overview
**Topic: Outer Joins
**Difficulty:** Beginner  
**Status:** Completed  

## 2. Definition
**What is it?**

When joining table A to table B, a LEFT JOIN simply includes rows from A regardless of whether a matching row is found in B. The RIGHT JOIN is the same, but reversed, keeping rows in B regardless of whether a match is found in A. Finally, a FULL JOIN simply means that rows from both tables are kept, regardless of whether a matching row exists in the other table.

Inner joins include strictly matched rows while, full joins include both matched and unmatched rows.

A CROSS JOIN in SQL combines every single row from a first table with every single row from a second table, creating a Cartesian product. If Table A has m rows and Table B has n rows, the result will contain m × n rows. For example, 10 rows crossed with 50 rows produces 500 rows.

**Why is it useful?**

Outer joins are used when we want to compare tables that have asymmetric data - which can be helpful when the data are in two different stages.

A Cross Join is useful for testing combinations and building large sets of dummy data.

## 3. Syntax
```sql

SELECT column, another_column, …
FROM mytable
INNER/LEFT/RIGHT/FULL JOIN another_table 
    ON mytable.id = another_table.matching_id
WHERE condition(s)
ORDER BY column, … ASC/DESC
LIMIT num_limit OFFSET num_offset
```

## 4. Example

**Problem:**  
In this exercise, you are going to be working with a new table which stores fictional data about Employees in the film studio and their assigned office Buildings. Some of the buildings are new, so they don't have any employees in them yet, but we need to find some information about them regardless.

Since our browser SQL database is somewhat limited, only the LEFT JOIN is supported in the exercise below.

**SQL query:**  
See `outer-joins.sql`.

```sql
1. Find the list of all buildings that have employees 

SELECT building_name, COUNT(name)
FROM buildings
LEFT JOIN employees
ON buildings.building_name = employees.building
WHERE name > '0'
GROUP BY building;

2. Find the list of all buildings and their capacity

SELECT building_name, capacity 
FROM buildings;

3. List all buildings and the distinct employee roles in each building (including empty buildings)

SELECT DISTINCT building_name, role 
FROM buildings 
  LEFT JOIN employees
    ON building_name = building;

```

## 6. References
Learning Reference: https://sqlbolt.com/lesson/select_queries_with_outer_joins