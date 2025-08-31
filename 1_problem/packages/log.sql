
-- *** The Lost Letter ***
SELECT * FROM "addresses"
WHERE "address" = '900 Somerville Avenue';

SELECT * FROM "addresses"
WHERE "address" = '2 Finnegan Street';

SELECT * FROM "scans"
WHERE "address_id" = 432;

SELECT * FROM "packages"
WHERE "from_address_id" = 432;

SELECT * FROM "packages"
WHERE "id" = 384;

SELECT * FROM "addresses"
WHERE "id" = 854;

-- *** The Devious Delivery ***
SELECT * FROM "packages"
WHERE "from_address_id" IS NULL;

SELECT * FROM "scans"
WHERE "package_id" = 5098;

SELECT * FROM "addresses"
WHERE "id" = 348;

-- *** The Forgotten Gift ***

SELECT "id" FROM "addresses"
WHERE "address" = '728 Maple Place';

SELECT "id" FROM "addresses"
WHERE "address" = '109 Tileston Street';

SELECT * FROM "scans"
WHERE "address_id" = (
    SELECT "id" FROM "addresses"
    WHERE "address" = '109 Tileston Street'
);

SELECT * FROM "packages"
WHERE "id" = (
    SELECT "package_id" FROM "scans"
    WHERE "address_id" = (
        SELECT "id" FROM "addresses"
        WHERE "address" = '109 Tileston Street'
)
);

SELECT * FROM "scans"
WHERE "package_id" = 9523;

SELECT * FROM "addresses"
WHERE "id" = 7432;

SELECT "name" FROM "drivers"
WHERE "id" = 17;
