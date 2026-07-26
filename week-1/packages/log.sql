
-- *** The Lost Letter ***
-- To look at what info is available at the addresses table
SELECT * FROM "addresses" LIMIT 5;

-- Getting id of Anneke's address
SELECT "id" FROM "addresses" WHERE "address" = '900 Somerville Avenue'; -- id=432

-- To look at what info is available at the packages table
SELECT * FROM "packages" LIMIT 5;


-- To see what letters were sent from Anneke
SELECT * FROM "packages" WHERE "from_address_id" = 432;
-- Congratulatory letter was sent to address_id = 854, id = 384
-- Letter opener was sent to address_id = 585, id = 3529

-- To see what happened with the package
SELECT * FROM "scans" WHERE "package_id" = 384;
-- The package was dropped at address_id = 854

-- All about address_id = 854
SELECT * FROM "addresses" WHERE "id" = 854;




-- *** The Devious Delivery ***
-- looking at packages where there is no from address
SELECT * FROM "packages" WHERE "from_address_id" IS NULL;
-- id = 5098, content = Duck debugger, to_address_id = 50

-- Where is the package
SELECT * FROM "scans" WHERE "package_id" = 5098;

-- Type of the address it ended up to
SELECT * FROM "addresses" WHERE "id" = 348;

-- *** The Forgotten Gift ***

-- to get id of 728 Maple Place
SELECT * FROM "addresses" WHERE "address" = '728 Maple Place';
-- id = 4983, type= residential

-- to get id of 109 Tileston Street
SELECT * FROM "addresses" WHERE "address" = '109 Tileston Street';
-- id = 9873, type = residential

-- Finding the package with found from address_id and to_address_id
SELECT * FROM "packages" WHERE "from_address_id" = 9873 AND
"to_address_id" = 4983;
-- id = 9523, contents = flower

-- too see the condition of the package
SELECT * FROM "scans" WHERE "package_id" = 9523;
-- driver with id 17 picked it up from address_id = 7432

-- looking for the drivers
SELECT * FROM "drivers" WHERE "id" IN (11,17);
-- Mikel has the package
