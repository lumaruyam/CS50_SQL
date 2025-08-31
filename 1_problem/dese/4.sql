SELECT "city", COUNT("type") FROM "schools"
WHERE "type" = 'Public School'
GROUP BY "city" HAVING COUNT("city")
ORDER BY COUNT("type") DESC, "city" ASC LIMIT 10;
