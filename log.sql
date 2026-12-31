-- *** The Lost Letter ***

-- Find the ID of Anneke's address.
SELECT id
FROM addresses
WHERE address = '900 Somerville Avenue';

-- Find packages sent from Anneke's address.
SELECT *
FROM packages
WHERE from_address_id = 432;

-- Find the recipient's address.
SELECT *
FROM addresses
WHERE id = 854;

-- Find the scans for the congratulatory letter.
SELECT *
FROM scans
WHERE package_id = 384
ORDER BY timestamp DESC;

-- Find the address where the letter was dropped.
SELECT *
FROM addresses
WHERE id = 54;

-- Find the name of the driver.
SELECT *
FROM drivers
WHERE id = 1;


-- *** The Devious Delivery ***

-- Find packages containing duck-related items.
SELECT id, contents, from_address_id, to_address_id
FROM packages
WHERE contents LIKE '%duck%';

-- Find the scans for the Duck debugger package.
SELECT *
FROM scans
WHERE package_id = 5098;

-- Find the addresses where the package was scanned.
SELECT id, address, type
FROM addresses
WHERE id IN (50, 348);

-- Find the driver who handled the package.
SELECT name
FROM drivers
WHERE id = 10;

-- Check the package details.
SELECT id, contents, from_address_id, to_address_id
FROM packages
WHERE id = 5098;

-- Find all packages scanned by the driver that day.
SELECT package_id, address_id, action, timestamp
FROM scans
WHERE driver_id = 10
AND timestamp LIKE '2023-10-24%';

-- Find packages picked up at the initial address.
SELECT package_id, driver_id, action, timestamp
FROM scans
WHERE address_id = 50
AND action = 'Pick';

-- Check the initial address.
SELECT *
FROM addresses
WHERE id = 50;


-- *** The Forgotten Gift ***

-- Find addresses of the sender and recipient.
SELECT id, address
FROM addresses
WHERE address IN ('109 Tileston Street', '728 Maple Place');

-- Find the package sent from the grandparent to the granddaughter.
SELECT id, contents, from_address_id, to_address_id
FROM packages
WHERE from_address_id = 9873
AND to_address_id = 4983;

-- Find all scans of the Forgotten Gift.
SELECT address_id, action, timestamp
FROM scans
WHERE package_id = 9523
ORDER BY timestamp;

-- Find the address of the warehouse.
SELECT id, address, type
FROM addresses
WHERE id = 7432;

-- Find the drivers and scan history for the package.
SELECT driver_id, action, timestamp
FROM scans
WHERE package_id = 9523
ORDER BY timestamp DESC;

-- Find the name of the driver who picked up the package.
SELECT name
FROM drivers
WHERE id = 17;

-- Check the driver's scans on August 23.
SELECT address_id, action, timestamp
FROM scans
WHERE driver_id = 17
AND timestamp LIKE '2023-08-23%';

-- Check the driver's next scans after picking up the package.
SELECT address_id, action, timestamp
FROM scans
WHERE driver_id = 17
AND timestamp > '2023-08-23 19:41:47.913410'
ORDER BY timestamp
LIMIT 5;

-- Identify the package scanned at the next address.
SELECT package_id, address_id, action, timestamp
FROM scans
WHERE driver_id = 17
AND address_id = 9575
AND timestamp = '2023-08-24 08:12:39.889738';

-- Confirm the final scan history of the Forgotten Gift.
SELECT address_id, action, timestamp
FROM scans
WHERE package_id = 9523
ORDER BY timestamp DESC;
