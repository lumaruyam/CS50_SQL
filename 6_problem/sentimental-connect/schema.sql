CREATE TABLE `users` (
    `id` INT AUTO_INCREMENT,
    `first_name` VARCHAR NOT NULL,
    `last_name` VARCHAR NOT NULL,
    `username` VARCHAR NOT NULL UNIQUE,
    `password` VARCHAR(128) NOT NULL UNIQUE,
    PRIMARY KEY(`id`)
);

CREATE TABLE `schools` (
    `id` INT AUTO_INCREMENT,
    `name` VARCHAR NOT NULL UNIQUE,
    `type` ENUM('Primary', 'Secondary', 'Higher Education'),
    `location` VARCHAR,
    `year` INT UNSIGNED AUTO_INCREMENT,
    PRIMARY KEY(`id`)
);

CREATE TABLE `companies` (
    `id` INT AUTO_INCREMENT,
    `industry` ENUM('Technology', 'Education', 'Business'),
    `location` VARCHAR,
    PRIMARY KEY(`id`)
);

CREATE TABLE `connections_users` (
    `user_id` INT AUTO_INCREMENT,
    `follows` INT UNSIGNED AUTO_TNCREMENT,
    `followed` INT UNSIGNED AUTO_TNCREMENT,
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`)
);

CREATE TABLE `connections_schools` (
    `user_id` INT AUTO_INCREMENT,
    `school_id` INT AUTO_TNCREMENT,
    `start` DATE,
    `end` DATE,
    `type` ENUM('BA', 'MA', 'PhD'),
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`)
    FOREIGN KEY(`school_id`) REFERENCES `schools`(`id`)
);

CREATE TABLE `connections_schools` (
    `user_id` INT AUTO_INCREMENT,
    `company_id` INT AUTO_TNCREMENT,
    `start` DATE,
    `end` DATE,
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`)
    FOREIGN KEY(`company_id`) REFERENCES `companies`(`id`)
);
