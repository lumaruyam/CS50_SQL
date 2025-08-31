CREATE TABLE ingredients (
    "id" INTEGER,
    "name" TEXT,
    "price_pound" REAL,
    PRIMARY KEY("id")
);

CREATE TABLE donuts (
    "id" INTEGER,
    "name" TEXT,
    "gruten" TEXT,
    "price" INTEGER,
    PRIMARY KEY("id")
);

CREATE TABLE orders (
    "id" INTEGER,
    "donut_id" INTEGER,
    "customer_id" INTEGER,
    PRIMARY KEY("id"),
    FOREIGN KEY("donut_id") REFERENCES "donuts"("id"),
    FOREIGN KEY("customer_id") REFERENCES "customers"("id")
);

CREATE TABLE customers (
    "id" INTEGER,
    "first_name" TEXT,
    "last_name" TEXT,
    "history_id" INTEGER,
    PRIMARY KEY("id"),
    FOREIGN KEY("history_id") REFERENCES "histories"("id")
);

CREATE TABLE histories (
    "id" INTEGER,
    "donut_id" INTEGER,
    "customer_id" INTEGER,
    "quantity" INTEGER,
    PRIMARY KEY("id"),
    FOREIGN KEY("donut_id") REFERENCES "donuts"("id"),
    FOREIGN KEY("customer_id") REFERENCES "customers"("id")
);
