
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


