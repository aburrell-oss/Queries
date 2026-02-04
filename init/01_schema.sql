CREATE DATABASE IF NOT EXISTS world_db;
USE world_db;

CREATE TABLE continent (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE country (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    continent_id INT NOT NULL,
    population BIGINT NOT NULL,
    area_km2 DECIMAL(15,2) NOT NULL,
    FOREIGN KEY (continent_id) REFERENCES continent(id)
);

CREATE TABLE person (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL
);

CREATE TABLE person_country (
    person_id INT NOT NULL,
    country_id INT NOT NULL,
    PRIMARY KEY (person_id, country_id),
    FOREIGN KEY (person_id) REFERENCES person(id),
    FOREIGN KEY (country_id) REFERENCES country(id)
);
