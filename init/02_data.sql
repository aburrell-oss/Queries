USE world_db;

INSERT INTO continent (name) VALUES
('Africa'),
('Europe'),
('Asia'),
('North America'),
('South America'),
('Oceania');

INSERT INTO country (name, continent_id, population, area_km2) VALUES
('France', 2, 67000000, 551695),
('Germany', 2, 83000000, 357588),
('Finland', 2, 5500000, 338455),
('Nigeria', 1, 223000000, 923768),
('Egypt', 1, 110000000, 1002450),
('China', 3, 1410000000, 9596961),
('Japan', 3, 125000000, 377975),
('United States of America', 4, 333000000, 9833517),
('Canada', 4, 39000000, 9984670),
('Brazil', 5, 215000000, 8515767),
('Argentina', 5, 46000000, 2780400),
('Australia', 6, 26000000, 7692024);

INSERT INTO person (name) VALUES
('John Smith'),
('Maria Garcia'),
('Wei Zhang'),
('Ahmed Ali'),
('John Smith'),
('Sofia Rossi'),
('Liam Brown');

INSERT INTO person_country (person_id, country_id) VALUES
(1, 8),
(1, 9),
(2, 1),
(2, 10),
(3, 6),
(4, 5),
(4, 4),
(6, 1),
(6, 2);
