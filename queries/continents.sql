SELECT c.name AS continent, COUNT(co.id) AS country_count
FROM continent c
LEFT JOIN country co ON co.continent_id = c.id
GROUP BY c.id, c.name;

SELECT c.name AS continent, SUM(co.area_km2) AS total_area
FROM continent c
JOIN country co ON co.continent_id = c.id
GROUP BY c.id, c.name
ORDER BY total_area DESC;

SELECT c.name AS continent,
       AVG(co.population / co.area_km2) AS avg_density
FROM continent c
JOIN country co ON co.continent_id = c.id
GROUP BY c.id, c.name;

SELECT c.name AS continent,
       co.name AS country,
       co.area_km2
FROM continent c
JOIN country co ON co.continent_id = c.id
WHERE co.area_km2 = (
    SELECT MIN(area_km2)
    FROM country
    WHERE continent_id = c.id
);

SELECT c.name
FROM continent c
JOIN country co ON co.continent_id = c.id
GROUP BY c.id, c.name
HAVING AVG(co.population) < 20000000;
