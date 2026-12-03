# EXISTS

## 1. Overview
**Topic:**  
**Difficulty:** Intermediate 
**Status:** Completed  

## 2. Definition
**What is it?**

EXISTS checks whether a subquery returns at least one row that meets a specified condition. It returns TRUE if a matching row exists and FALSE if no matching row exists.

## 3. Syntax
```sql
-- General syntax

SELECT columns
FROM outer_table t
WHERE EXISTS (
  SELECT 1
  FROM other_table o
  WHERE o.foreign_key = t.id      -- the correlation
);

-- the opposite
WHERE NOT EXISTS ( ... );
```

## 4. Example

**Problem:**  
From the store sandbox, return first_name and last_name of customers who have placed at least one order. Use EXISTS. Order by last_name.


**SQL query:**  
See 'EXISTS.sql`.

```sql
SELECT first_name, last_name
FROM customers
WHERE EXISTS (
  SELECT 1
  FROM orders
  WHERE orders.customer_id = customers.id
)
ORDER BY last_name
```

## 6. References
- Resource 1: https://www.learnwithsql.com/courses/filtering-and-logic/exists-and-advanced