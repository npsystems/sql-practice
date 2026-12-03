# Null Values in Joins

## 1. Overview
**Topic:**  
**Difficulty:** Beginner   
**Status:** Completed  

## 2. Definition

Reducing null values is beneficial since they require special attention when constructing queries since they behave differently in constraints and processing values. Null alternatives include data-type appropriate default values; such as 0 for numerical data, empty strings for text. If the database needs incomplete data, Null works if default values will skew later analysis. 

## 3. Syntax
```sql

SELECT column, another_column, …
FROM mytable
WHERE column IS/IS NOT NULL
AND/OR another_condition
AND/OR …;

```

## 4. Example

**Problem:**  
This exercise will be a sort of review of the last few lessons. We're using the same Employees and Buildings table from the last lesson, but we've hired a few more people, who haven't yet been assigned a building.

**SQL query:**  
See `null-values.sql`.

```sql
1. Find the name and role of all employees who have not been assigned to a building 

SELECT name, role
FROM employees
LEFT JOIN buildings
ON buildings.building_name = employees.building
WHERE building_name IS NULL;

2. Find the names of the buildings that hold no employees

SELECT building_name
FROM buildings
LEFT JOIN employees
ON buildings.building_name = employees.building
WHERE name IS NULL;
```

## 6. References
Learning Reference: https://sqlbolt.com/lesson/select_queries_with_nulls