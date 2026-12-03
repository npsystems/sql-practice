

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
