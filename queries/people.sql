SELECT p.id, p.name, COUNT(pc.country_id) AS citizenships
FROM person p
JOIN person_country pc ON pc.person_id = p.id
GROUP BY p.id, p.name
ORDER BY citizenships DESC
LIMIT 1;

SELECT p.id, p.name
FROM person p
LEFT JOIN person_country pc ON pc.person_id = p.id
WHERE pc.country_id IS NULL;

SELECT c.name, COUNT(pc.person_id) AS people_count
FROM country c
LEFT JOIN person_country pc ON pc.country_id = c.id
GROUP BY c.id, c.name
ORDER BY people_count ASC
LIMIT 1;

SELECT ct.name AS continent, COUNT(pc.person_id) AS people_count
FROM continent ct
JOIN country c ON c.continent_id = ct.id
JOIN person_country pc ON pc.country_id = c.id
GROUP BY ct.id, ct.name
ORDER BY people_count DESC
LIMIT 1;

SELECT p1.id AS person1_id,
       p2.id AS person2_id,
       p1.name
FROM person p1
JOIN person p2
  ON p1.name = p2.name
 AND p1.id < p2.id;
