SELECT "city", COUNT("type") FROM "schools" WHERE "type" = 'Public School' GROUP BY "city" HAVING COUNT("city") <= 3 ORDER BY COUNT("type") DESC, "city" ASC;
