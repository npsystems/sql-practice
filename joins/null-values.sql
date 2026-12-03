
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