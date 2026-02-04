SELECT id, name
FROM country
ORDER BY population DESC
LIMIT 1;

SELECT name
FROM country
ORDER BY (population / area_km2) ASC
LIMIT 10;

SELECT name
FROM country
WHERE (population / area_km2) >
      (SELECT AVG(population / area_km2) FROM country);

SELECT name
FROM country
WHERE CHAR_LENGTH(name) =
      (SELECT MAX(CHAR_LENGTH(name)) FROM country);

SELECT name
FROM country
WHERE name LIKE '%F%'
ORDER BY name;

SELECT id, name
FROM country
ORDER BY ABS(
    population - (SELECT AVG(population) FROM country)
)
LIMIT 1;
