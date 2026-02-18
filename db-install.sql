CREATE TABLE IF NOT EXISTS `society_location` (
	`id` int UNSIGNED NOT NULL AUTO_INCREMENT,
	`location_name` varchar(200) NOT NULL,
	`city` varchar(30) NOT NULL,
	`type` enum('GeneralDirection', 'Agency') NOT NULL DEFAULT 'Agency',
	PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=1;

CREATE TABLE IF NOT EXISTS `customer` (
	`id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
	`fname` varchar(110) NOT NULL,
	`lname` varchar(110) NOT NULL,
	`gender` enum('M', 'F') NOT NULL,
	`dob` varchar(110) NOT NULL,
	`email` varchar(200),
	`tel` varchar(200) NOT NULL,
	`city` varchar(200) NOT NULL,
	`address` varchar(200) NOT NULL,
	`registration_location` int UNSIGNED NOT NULL,
	`created_at` datetime NOT NULL DEFAULT '2001-01-01 00:00:00',
	`last_update` datetime NOT NULL DEFAULT '2001-01-01 00:00:00',
	`created_by` int NOT NULL DEFAULT 0,
	`last_update_by` int NOT NULL DEFAULT 0,
	PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=1;

CREATE TABLE IF NOT EXISTS `assurance` (
	`id` int UNSIGNED NOT NULL AUTO_INCREMENT,
	`label` varchar(200) NOT NULL,
	`description` text,
	`price` decimal(10, 2) NOT NULL DEFAULT 0,
	`created_at` datetime NOT NULL DEFAULT '2001-01-01 00:00:00',
	`last_update` datetime NOT NULL DEFAULT '2001-01-01 00:00:00',
	`created_by` int NOT NULL DEFAULT 0,
	`last_update_by` int NOT NULL DEFAULT 0,
	PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=1;

CREATE TABLE IF NOT EXISTS `subscription` (
	`id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
	`customer_id` bigint UNSIGNED NOT NULL,
	`assurance_id` bigint UNSIGNED NOT NULL,
	`created_at` datetime NOT NULL DEFAULT '2001-01-01 00:00:00',
	`last_update` datetime NOT NULL DEFAULT '2001-01-01 00:00:00',
	`created_by` int NOT NULL DEFAULT 0,
	`last_update_by` int NOT NULL DEFAULT 0,
	PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=1;

CREATE TABLE IF NOT EXISTS `users` (
	`id` int UNSIGNED NOT NULL AUTO_INCREMENT,
	`location_id` int UNSIGNED NOT NULL,
	`username` varchar(50) NOT NULL,
	`fname` varchar(110) NOT NULL,
	`lname` varchar(110) NOT NULL,
	`email` varchar(200) NOT NULL,
	`password` varchar(254) NOT NULL,
	`token` varchar(254) NOT NULL DEFAULT '',
	`token_generation_time` datetime NOT NULL default '2001-01-01 00:00:00',
	`created_at` datetime NOT NULL DEFAULT '2001-01-01 00:00:00',
	`last_update` datetime NOT NULL DEFAULT '2001-01-01 00:00:00',
	`created_by` int NOT NULL DEFAULT 0,
	`last_update_by` int NOT NULL DEFAULT 0,
	`last_connection` datetime NOT NULL default '2001-01-01 00:00:00',
	PRIMARY KEY (`id`),
	UNIQUE (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=1;

INSERT INTO `society_location`(`location_name`, `city`, `type`) VALUES 
('Direction générale', 'Douala', 'GeneralDirection'),
('INTIA-Douala', 'Douala', 'Agency'),
('INTIA-Yaoundé', 'Yaoundé', 'Agency');

INSERT INTO `users`(`location_id`, `username`, `fname`, `lname`, `email`, `password`, `created_at`, `last_update`) VALUES (1, 'superadmin', 'Super', 'Admin', 'superadmin@email.com', MD5('fbs001w4d5a2dh5r86s94jsff2ffgts5mwtpnw7u12345678'), NOW(), NOW());
INSERT INTO `users`(`location_id`, `username`, `fname`, `lname`, `email`, `password`, `created_at`, `last_update`) VALUES (2, 'usertest', 'User', 'Test', 'usertest@email.com', MD5('fbs001w4d5a2dh5r86s94jsff2ffgts5mwtpnw7u11111111'), NOW(), NOW());
INSERT INTO `users`(`location_id`, `username`, `fname`, `lname`, `email`, `password`, `created_at`, `last_update`) VALUES (3, 'usertoto', 'User', 'Tota', 'usertoto@email.com', MD5('fbs001w4d5a2dh5r86s94jsff2ffgts5mwtpnw7u00000000'), NOW(), NOW());