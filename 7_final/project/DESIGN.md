# Design Document

By Luli Maruyama

Video overview: <https://youtu.be/9W5X1KoFj_M>

## Scope

The database for a music streaming platform includes all entities necessary to facilitate the process of searching and tracking the songs liked and played by users. As such, included in the database's scope is:

* Users, including basic identifying information
* Songs, including the name of the songs, the date of release, the duration of the songs, the album the song included
* Artists, including the basic information about them and list of the songs and albums they released
* Albums, which includes the name of albums, list of the songs included, the artist who made the album
* Playlists, which includes the name of the playlists, list of the songs included, the time of the update
* History played, including the list of songs played by which users
* History liked, including the list of songs liked by users

Out of scope are elements like lyrics, music videos, covers, number of liked to albums, number of liked to playlists.

## Functional Requirements

* CRUD operations for the platform operator
* Tracking the user engagement to songs
* Facilitates to make customized year-end summary

Note that in this iteration, the system will not support finding lyrics and music videos.

## Representation

Entities are captured in SQLite tables with the following schema.

### Entities

The database includes the following entities:

#### Users

The `users` table includes:

* `id`, which specifies the unique ID for the user as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `history_played_id`, which is the ID of the songs the user played as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `history_liked` table to ensure data integrity.
* `history_liked_id`, which is the ID of the songs the user liked as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `history_liked` table to ensure data integrity.
* `first_name`, which specifies the user's first name as `TEXT`, given `TEXT` is appropriate for name fields.
* `last_name`, which specifies the user's last name. `TEXT` is used for the same reason as `first_name`.
* `username`, which specifies the user's username on the platform. `TEXT` is used for the same reason as `first_name`. A `UNIQUE` constraint ensures no two users have the same username.
* `country`, which specifies thich country the user based. This information used for recommending the songs trending in the country. `TEXT` is appropriate.
* `city`, which specifies thich city the user based. This information used for recommending the songs trending in the city. `TEXT` is appropriate.
* `birth_day`, which specifies the date of user's birth as `DATE`. This information used for recommending the songs trending in their generation.

All columns in the `songs` table are required and hence should have the `NOT NULL` constraint applied.

#### Songs

The `songs` table includes:

* `id`, which specifies the ID for the song as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `artist_id`, which is the ID of the artist who sing the song as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `artists` table to ensure data integrity.
* `album_id`, which is the ID of the album the song belongs to, as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `albums` table to ensure data integrity.
* `name`, which specifies the name of the song as `TEXT`.
* `duration`, which specifies the duration of the song as `INTEGER`.
* `released`, which specifies the date of the song released as `DATE`.

All columns in the `songs` table are required and hence should have the `NOT NULL` constraint applied.

#### Artists

The `artists` table includes:

* `id`, which specifies the ID for the song as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `song_id`, which is the ID of the song the artist sing as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `songs` table to ensure data integrity.
* `album_id`, which is the ID of the album the artist produced as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `albums` table to ensure data integrity.
* `name`, which specifies the name of the artist as `TEXT`.
* `genre`, which specifies the genre of the music the artist typically produces as `TEXT`.
* `country`, which specifies the country the artist based as `TEXT`.

#### Albums

The `albums` table includes:

* `id`, which specifies the ID for the album as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `song_id`, which is the ID of the song the album has as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `songs` table to ensure data integrity.
* `artist_id`, which is the ID of the artist produced the album as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `artists` table to ensure data integrity.
* `name`, which specifies the name of the album as `TEXT`.
* `released`, which specifies the date the album released as `DATE`.

All columns in the `albums` table are required and hence should have the `NOT NULL` constraint applied.

#### Playlists

The `playlists` table includes:

* `id`, which specifies the ID for the playlist as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `song_id`, which is the ID of the song in the playlist as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `songs` table to ensure data integrity.
* `name`, which specifies the name of the playlist as `TEXT`.
* `updated`, which is the timestamp of the playlist updated as `TIMESTAMP`.

#### History played

The `history_played` table includes:

* `id`, which specifies the ID of history the users played the songs as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `user_id`, which specifies the ID of user who played the song as an `INTEGER`.This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `users` table to ensure data integrity.
* `song_id`, which is the ID of the song the users played as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `songs` table to ensure data integrity.
* `when_played`, which is the timestamp of the song played by the user as `TIMESTAMP`.

All columns in the `history_played` table are required and hence should have the `NOT NULL` constraint applied.

#### History liked

The `history_liked` table includes:

* `id`, which specifies the ID of history the users liked the songs as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `user_id`, which specifies the ID of user who liked the song as an `INTEGER`.This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `users` table to ensure data integrity.
* `song_id`, which is the ID of the song the users liked as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `songs` table to ensure data integrity.
* `when_liked`, which is the timestamp of the song liked by the user as `TIMESTAMP`.

All columns in the `history_played` table are required and hence should have the `NOT NULL` constraint applied.

### Relationships

The below entity relationship diagram describes the relationships among the entities in the database.

![ER Diagram](diagram.png)

As detailed by the diagram:

* One user is capable of make 0 to many histories of played and liked songs. 0, if they have yet to like nor play any song, and many if they like or play more than one song. A song is liked and played by one and only one user.
* The history of played and liked is associated with one and only one song. At the same time, a song can have 0 to many history to liked or played.
* One artist can make 0 to many albums and songs. At the same time, a song can be made by 0 to many artist and an album made by 0 to many artist.
* An album and a playlist can contain 0 to many songs and albums. At the same time, a song can be in 0 to many albums and playlists.

## Optimizations

Per the typical queries in `queries.sql`, it is common for the operators of the database to access songs, artists and albums popular (played or liked) among users of the music platform. For that reason, indexes are created on the `songs.name`, `artists.name`, and `albums.name` columns to speed the identification of students by those columns.

It is also common practice for user of the database to concerned with viewing how many times the song played by the user. As such, a view is created on the count for `history_played_id` column in the `history_played` table to speed the counting of the time the song played.

## Limitations

The current schema assumes one song made by one artist. Collaborated songs by several artists would require a shift to a many-to-many relationship between songs and artists.

The current schema does not included the information of lyrics and music videos related to the songs.
