CREATE TABLE users (
    "id" INTEGER,
    "first_name" TEXT,
    "last_name" TEXT,
    "user_name" TEXT,
    "password" TEXT NOT NULL UNIQUE,
    PRIMARY KEY("id")
);

CREATE TABLE schools (
    "id" INTEGER,
    "name" TEXT,
    "type" TEXT,
    "location" TEXT,
    "year" TEXT,
    PRIMARY KEY("id")
);

CREATE TABLE companies (
    "id" INTEGER,
    "name" TEXT,
    "industry" TEXT,
    "location" TEXT,
    PRIMARY KEY("id")
);

CREATE TABLE connections_users (
    "user_id" INTEGER,
    "follows" INTEGER,
    "followed" INTEGER,
    FOREIGN KEY("user_id") REFERENCES "users"("id")
);

CREATE TABLE connections_schools (
    "school_id" INTEGER,
    "start" DATE,
    "end" DATE,
    "type" TEXT,
    FOREIGN KEY("school_id") REFERENCES "schools"("id")
);

CREATE TABLE connections_companies (
    "company_id" INTEGER,
    "start" DATE,
    "end" DATE,
    "title" TEXT,
    FOREIGN KEY("company_id") REFERENCES "companies"("id")
);
