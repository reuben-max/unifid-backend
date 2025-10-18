ALTER TABLE `notifications` ADD `redirect` VARCHAR(150) NULL AFTER `is_read`;
ALTER TABLE `connections` ADD `connection_id` VARCHAR(30) NOT NULL AFTER `id`;
ALTER TABLE `company` CHANGE `logo` `logo` VARCHAR(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL;
