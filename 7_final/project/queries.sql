-- Find all songs liked by given username
SELECT "songs"."name"
FROM "songs"
JOIN "users" ON "users"."history_liked_id" = "songs"."id"
WHERE "username" = 'peter_01'
);

-- Find 10 most played songs in 2023 by given username

SELECT "songs"."name"
FROM "songs"
JOIN "history_played" ON "history_played"."song_id" = "songs"."id"
JOIN "users" ON "users"."history_played_id" = "history_played"."id"
WHERE "users"."id" = 'peter_01'
AND "history_played"."when_played" LIKE '2023%'
GROUP BY "history_played"."song_id"
ORDER BY COUNT("history_played"."song_id") DESC
LIMIT 10
);

-- Find 5 most played artist by given username
SELECT "artists"."name"
FROM "artists"
JOIN "history_played" ON "history_played"."song_id" = "songs"."id"
JOIN "users" ON "users"."id" = "history_played"."user_id"
WHERE "history_played"."user_id" = 'peter_01'
GROUP BY "songs"."artist_id"
ORDER BY COUNT("history_played"."song_id") DESC
LIMIT 5
);

-- Add a new user
INSERT INTO "users" ("first_name", "last_name", "username", "country", "city", "birth_day")
VALUES ('Peter', 'Parker', 'peter_01', 'USA', 'New York', '2001-08-10');

-- Add a new song
INSERT INTO "songs" ("name", "duration", "released")
VALUES ('Sunflower', '2:32', '2018-10-19');

-- Add a new liked song
INSERT INTO "history_liked" ("user_id", "song_id", "when_liked")
VALUES (1, 1, '2018-10-20 09:41:03');

-- Update name of the song
UPDATE "songs"
SET "name" = 'Sunflower ft. Swae Lee'
WHERE "id" = 1;

