CREATE TABLE temp (
    name TEXT,
    id INTEGER,
    nametype TEXT,
    class TEXT,
    mass REAL,
    discovery TEXT,
    year REAL,
    lat REAL,
    long REAL
);

.mode csv
.import meteorites.csv temp

DELETE FROM temp WHERE name = 'name';

CREATE TABLE meteorites (
    id INTEGER PRIMARY KEY,
    name TEXT,
    class TEXT,
    mass REAL,
    discovery TEXT,
    year INTEGER,
    lat REAL,
    long REAL
);

INSERT INTO meteorites (name, class, mass, discovery, year, lat, long)
SELECT
    name,
    class,
    ROUND(NULLIF(mass, ''), 2),
    discovery,
    CAST(NULLIF(year, '') AS INTEGER),
    ROUND(NULLIF(lat, ''), 2),
    ROUND(NULLIF(long, ''), 2)
FROM temp
WHERE nametype != 'Relict'
ORDER BY CAST(NULLIF(year, '') AS INTEGER), name;
DROP TABLE temp;
