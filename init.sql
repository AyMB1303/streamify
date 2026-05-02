GRANT CREATE ON *.* TO 'user'@'%';
CREATE DATABASE IF NOT EXISTS `streamify_shadow`;
GRANT ALL PRIVILEGES ON `streamify_shadow`.* TO 'user'@'%';
GRANT ALL PRIVILEGES ON `streamify`.* TO 'user'@'%';
FLUSH PRIVILEGES;
