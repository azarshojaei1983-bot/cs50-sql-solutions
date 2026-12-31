
-- Store users.
CREATE TABLE `users` (
    `id` INT UNSIGNED AUTO_INCREMENT,
    `first_name` VARCHAR(50) NOT NULL,
    `last_name` VARCHAR(50) NOT NULL,
    `username` VARCHAR(50) NOT NULL UNIQUE,
    `password` VARCHAR(128) NOT NULL,
    PRIMARY KEY (`id`)
);

-- Store schools.
CREATE TABLE `schools` (
    `id` INT UNSIGNED AUTO_INCREMENT,
    `name` VARCHAR(100) NOT NULL,
    `type` ENUM('Primary', 'Secondary', 'Higher Education') NOT NULL,
    `location` VARCHAR(100) NOT NULL,
    `year_founded` SMALLINT UNSIGNED NOT NULL,
    PRIMARY KEY (`id`)
);

-- Store companies.
CREATE TABLE `companies` (
    `id` INT UNSIGNED AUTO_INCREMENT,
    `name` VARCHAR(100) NOT NULL,
    `industry` ENUM('Technology', 'Education', 'Business') NOT NULL,
    `location` VARCHAR(100) NOT NULL,
    PRIMARY KEY (`id`)
);

-- Store mutual connections between users.
CREATE TABLE `connections` (
    `user_id` INT UNSIGNED NOT NULL,
    `connected_user_id` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`user_id`, `connected_user_id`),
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
    FOREIGN KEY (`connected_user_id`) REFERENCES `users` (`id`),
    CHECK (`user_id` < `connected_user_id`)
);

-- Store users' school affiliations.
CREATE TABLE `school_connections` (
    `user_id` INT UNSIGNED NOT NULL,
    `school_id` INT UNSIGNED NOT NULL,
    `start_date` DATE NOT NULL,
    `end_date` DATE,
    `degree` VARCHAR(50) NOT NULL,
    PRIMARY KEY (`user_id`, `school_id`, `start_date`),
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
    FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`)
);

-- Store users' company affiliations.
CREATE TABLE `company_connections` (
    `user_id` INT UNSIGNED NOT NULL,
    `company_id` INT UNSIGNED NOT NULL,
    `start_date` DATE NOT NULL,
    `end_date` DATE,
    `title` VARCHAR(100) NOT NULL,
    PRIMARY KEY (`user_id`, `company_id`, `start_date`),
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
    FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`)
);
