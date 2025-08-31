CREATE TABLE passengers (
    "id" INTEGER,
    "first_name" TEXT,
    "last_name" TEXT,
    "age" INTEGER
);

CREATE TABLE checkins (
    "id" INTEGER,
    "date" DATE,
    "time" NUMERIC NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "passenger_id" INTEGER,
    "flight_id" INTEGER,
    PRIMARY KEY("id"),
    FOREIGN KEY("passenger_id") REFERENCES "passengers"("id"),
    FOREIGN KEY("flight_id") REFERENCES "flights"("id")
);

CREATE TABLE airlines (
    "id" INTEGER,
    "name" TEXT,
    "concours" TEXT NOT NULL CHECK("concours" IN ('A', 'B', 'C', 'D', 'E', 'F', 'T')),
    "passenger_id" INTEGER
);

CREATE TABLE flights (
    "id" INTEGER,
    "number" INTEGER,
    "airline_id" INTEGER,
    "depart" TEXT,
    "arrive" TEXT,
    "time_depart" TIMESTAMP,
    "time_arrive" TIMESTAMP,
    PRIMARY KEY("id"),
    FOREIGN KEY("airline_id") REFERENCES "airlines"("id")
);
