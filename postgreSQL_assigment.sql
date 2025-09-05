-- Active: 1756319126481@@127.0.0.1@5432@conservation_db

CREATE TABLE rangers (
  ranger_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  region VARCHAR(100) NOT NULL
);

SELECT * FROM rangers;

-- insert data into rangers table
INSERT INTO rangers (name, region) VALUES
('Abu bakar', 'sondorbon'),
('riaz uddin', 'Chittagong Hill Tracts'),
('sohag sarkar', 'Sylhet Forests');


CREATE TABLE species (
  species_id SERIAL PRIMARY KEY,
  common_name VARCHAR(100) NOT NULL,
  scientific_name VARCHAR(150) NOT NULL,
  discovery_date DATE NOT NULL,
  conservation_status VARCHAR(50) DEFAULT 'Unknown'
);

SELECT * FROM species;

-- insert data into species table

-- Species
INSERT INTO species (common_name, scientific_name, discovery_date, conservation_status) VALUES
('Royal Bengal Tiger', 'Panthera tigris tigris', '1758-01-01', 'Endangered'),
('Asian Elephant', 'Elephas maximus indicus', '1758-01-01', 'Endangered'),
('Fishing Cat', 'Prionailurus viverrinus', '1832-01-01', 'Vulnerable'),
('Hoolock Gibbon', 'Hoolock hoolock', '1834-01-01', 'Endangered');


CREATE TABLE sightings (
  sighting_id SERIAL PRIMARY KEY,
  species_id INT REFERENCES species(species_id),
  ranger_id INT REFERENCES rangers(ranger_id),
  sighting_time TIMESTAMP NOT NULL,
  location VARCHAR(150) NOT NULL,
  notes TEXT
);

SELECT * FROM sightings;

-- Sightings
INSERT INTO sightings (species_id, ranger_id, location, sighting_time, notes) VALUES
(1, 1, 'Sundarbans Tiger Point', '2024-05-10 07:45:00', 'Tiger footprint found'),
(2, 2, 'Bandarban Hills', '2024-05-12 16:20:00', 'Elephant herd crossing'),
(3, 3, 'Ratargul Swamp Forest', '2024-05-15 09:10:00', 'Fishing cat near water'),
(1, 2, 'Karamjal Watch Tower', '2024-05-18 18:30:00', NULL);



-- Problem 1️
INSERT INTO rangers (name, region)
VALUES ('kamal', 'Chittagong Hill Tracts');

-- Problem 2️
SELECT COUNT(DISTINCT species_id) AS unique_species_count
FROM sightings;

-- Problem 3️
SELECT *
FROM sightings
WHERE location LIKE '%Pass%';

-- Problem 4️
-- List each ranger's name and their total number of sightings.
SELECT r.name, COUNT(s.sighting_id) AS total_sightings
FROM rangers r
JOIN sightings s ON r.ranger_id = s.ranger_id
GROUP BY r.name;


-- Problem 5️ 
-- List species that have never been sighted.

SELECT sp.common_name
FROM species sp
LEFT JOIN sightings s ON sp.species_id = s.species_id
WHERE s.sighting_id IS NULL;

-- Problem 6️
SELECT sp.common_name, s.sighting_time, r.name
FROM sightings s
JOIN species sp ON s.species_id = sp.species_id
JOIN rangers r ON s.ranger_id = r.ranger_id
ORDER BY s.sighting_time DESC
LIMIT 2;

-- problem 7️
UPDATE species
SET conservation_status = 'Historic'
WHERE discovery_date < '1800-01-01';
SELECT * FROM species;

-- Problem 8️
SELECT sighting_id,
  CASE
    WHEN EXTRACT(HOUR FROM sighting_time) < 12 THEN 'Morning'
    WHEN EXTRACT(HOUR FROM sighting_time) BETWEEN 12 AND 17 THEN 'Afternoon'
    ELSE 'Evening'
  END AS time_of_day
FROM sightings;

-- problem 9️
DELETE FROM rangers
WHERE ranger_id NOT IN (SELECT DISTINCT ranger_id FROM sightings);
SELECT * FROM rangers;

