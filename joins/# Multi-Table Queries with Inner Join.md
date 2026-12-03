# Multi-Table Queries with Inner Join

## 1. Overview
**Topic: Inner Join 
**Difficulty:** Beginner   
**Status:** Completed  

## 2. Definition
**What is it?**

An inner join connects two database tables within a normalized dataset on their primary and foreign keys. An inner join only keeps data that is shared between the two data sets. 

**Why is it useful?**

An inner join allows us to compare two datasets, filtering out unrelated data. It allows you to maintain clean results with no Nulls and maintains data integrity verification by spotting gaps and checking for existence.

## 3. Syntax
```sql
-- General syntax
SELECT column, another_table_column, …
FROM mytable
INNER JOIN another_table 
    ON mytable.id = another_table.id
WHERE condition(s)
ORDER BY column, … ASC/DESC
LIMIT num_limit OFFSET num_offset;
```

**Key components:**
- `INNER JOIN`: defines what kind of join you want, this join will only pull data that is located in BOTH tables
- `ON`: defines which tables specifically you want to join and what their primary and foreign keys are

## 4. Example

**Problem:**  
The BoxOffice table stores information about the ratings and sales of each particular Pixar movie, and the Movie_id column in that table corresponds with the Id column in the Movies table 1-to-1. Try and solve the tasks using the INNER JOIN introduced above.

**SQL query:**  
See `inner-join.sql`.

```sql
1. Find the domestic and international sales for each movie

SELECT
m.title,
b.domestic_sales,
b.international_sales
FROM movies as m
JOIN boxoffice as b
on m.id = b.movie_id;

2. Show the sales numbers for each movie that did better internationally rather than domestically

SELECT 
m.title, 
b.domestic_sales, 
b.international_sales
FROM movies as m
  JOIN boxoffice as b
    ON m.id = b.movie_id
WHERE international_sales > domestic_sales;

3. List all the movies by their ratings in descending order
SELECT 
m.title, 
b.rating
FROM movies as m
  JOIN boxoffice as b
    ON m.id = b.movie_id
ORDER BY b.rating DESC;

## 6. References
Learning Reference: https://sqlbolt.com/lesson/select_queries_with_joins