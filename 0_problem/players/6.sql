SELECT "debut", "first_name", "last_name" FROM "players" WHERE "birth_city" = 'Pittsburgh' AND "birth_state" = 'PA' AND "debut" IS NOT NULL ORDER BY "debut" DESC, "first_name" ASC, "last_name" ASC;
