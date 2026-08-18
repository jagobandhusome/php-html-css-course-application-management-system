<?php
if (file_exists(__DIR__ . DIRECTORY_SEPARATOR . 'db_config.local.php')) {
	require_once __DIR__ . DIRECTORY_SEPARATOR . 'db_config.local.php';
}

if (!defined('DB_HOST')) {
	define('DB_HOST', 'localhost');
}
if (!defined('DB_USER')) {
	define('DB_USER', 'root');
}
if (!defined('DB_PASS')) {
	define('DB_PASS', '');
}
if (!defined('DB_NAME')) {
	define('DB_NAME', 'course_applications');
}
if (!defined('MAIL_FROM')) {
	define('MAIL_FROM', 'noreply@example.com');
}
if (!defined('MAIL_ADMIN')) {
	define('MAIL_ADMIN', 'admin@example.com');
}
if (!defined('SITE_BASE')) {
	define('SITE_BASE', '');
}
