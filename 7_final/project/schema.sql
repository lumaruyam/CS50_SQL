-- Represent users on the music platform
CREATE TABLE "users" (
    "id" INTEGER,
    "history_played_id" INTEGER,
    "history_liked_id" INTEGER,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "username" TEXT NOT NULL UNIQUE,
    "country" TEXT NOT NULL,
    "city" TEXT NOT NULL,
    "birth_day" DATE NOT NULL,
    PRIMARY KEY("id")
    FOREIGN KEY("history_liked_id") REFERENCES "history_liked"("id"),
    FOREIGN KEY("history_played_id") REFERENCES "history_played"("id")
);

-- Represent songs on the platform
CREATE TABLE "songs" (
    "id" INTEGER,
    "artist_id" INTEGER,
    "album_id" INTEGER,
    "name" TEXT NOT NULL,
    "duration" INTEGER NOT NULL,
    "released" DATE NOT NULL,
    PRIMARY KEY("id"),
    FOREIGN KEY("artist_id") REFERENCES "artists"("id"),
    FOREIGN KEY("album_id") REFERENCES "albums"("id")
);

-- Represent artists on the platform
CREATE TABLE "artists" (
    "id" INTEGER,
    "song_id" INTEGER,
    "album_id" INTEGER,
    "name" TEXT NOT NULL,
    "genre" TEXT,
    "country" TEXT,
    PRIMARY KEY("id")
    FOREIGN KEY("song_id") REFERENCES "songs"("id"),
    FOREIGN KEY("album_id") REFERENCES "albums"("id")
);

-- Represent albums on the platform
CREATE TABLE "albums" (
    "id" INTEGER,
    "song_id" INTEGER,
    "artist_id" INTEGER,
    "name" TEXT NOT NULL,
    "released" DATE NOT NULL,
    PRIMARY KEY("id"),
    FOREIGN KEY("song_id") REFERENCES "songs"("id"),
    FOREIGN KEY("artist_id") REFERENCES "artists"("id")
);

-- Represent playlists on the platform
CREATE TABLE "playlists" (
    "id" INTEGER,
    "song_id" INTEGER,
    "name" TEXT NOT NULL,
    "updated" TIMESTAMP NOT NULL,
    PRIMARY KEY("id"),
    FOREIGN KEY("song_id") REFERENCES "songs"("id")
);

-- Represent history of played by users on the platform
CREATE TABLE "history_played" (
    "id" INTEGER,
    "user_id" INTEGER,
    "song_id" INTEGER,
    "when_played" TIMESTAMP NOT NULL,
    PRIMARY KEY("id"),
    FOREIGN KEY("user_id") REFERENCES "users"("id"),
    FOREIGN KEY("song_id") REFERENCES "songs"("id")
);

-- Represent history of liked by users on the platform
CREATE TABLE "history_liked" (
    "id" INTEGER,
    "user_id" INTEGER,
    "song_id" INTEGER,
    "when_liked" TIMESTAMP NOT NULL,
    PRIMARY KEY("id"),
    FOREIGN KEY("user_id") REFERENCES "users"("id"),
    FOREIGN KEY("song_id") REFERENCES "songs"("id")
);

-- Create indexes to speed common searches
CREATE INDEX "song_name_search" ON "songs" ("name");
CREATE INDEX "artist_name_search" ON "artists" ("name");
CREATE INDEX "album_name_search" ON "albums" ("name");

-- Create views to facilitate temporary search
-- Create views to shows the number of the times played of given song by given user
CREATE VIEW
SELECT COUNT("history_played_id") AS "times played"
FROM "users"
JOIN "history_played" ON "history_played"."id" = "users"."history_played_id"
WHERE "users"."id" = 1
AND "history_played"."song_id" = 1
GROUP BY "history_played"."song_id";
