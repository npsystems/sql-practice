# Join three or more tables

## 1. Overview
**Topic:**  
**Difficulty:** Beginner / Intermediate / Advanced  
**Status:** Not Started / In Progress / Completed  

## 2. Definition
**What is it?**

Combine three or more tables in a safe, stepwise way without introducing duplicate-count bugs. Two tables may not always be enough to produce accaurte analysis comparisons. A query can contain as many joins as you like. Each one attaches one more table to the rows you have built so far, using its own ON condition.  


## 3. Syntax
```sql
-- General syntax
SELECT ...
FROM table_a a
JOIN table_b b ON b.id = a.b_id
JOIN table_c c ON c.id = b.c_id
LEFT JOIN table_d d ON d.c_id = c.id;
```

## 4. Example

**Problem:**  
From the HR sandbox, return first_name, last_name, department name (alias department), and job title (alias job_title) for every employee. Order by last_name.

**SQL query:**  
See `multiple-joins.sql`.

```sql
SELECT e.first_name, 
      e.last_name, 
      d.name AS department, 
      j.title AS job_title 
FROM employees e 
JOIN departments d ON d.id = e.department_id 
JOIN jobs j ON j.id = e.job_id 
ORDER BY e.last_name
```

## 6. References
- Reference 1: https://www.learnwithsql.com/courses/joins/multi-table-joins