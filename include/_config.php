<?php
if (!isset($_SESSION)) {
	session_start();
}
require_once __DIR__ . DIRECTORY_SEPARATOR . 'db_config.php';
$host = isset($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : 'localhost';
$https = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off');
defined("SITE_URL")
	|| define("SITE_URL", ($https ? "https://" : "http://").$host.SITE_BASE);
	
// directory separator
defined("DS")
	|| define("DS", DIRECTORY_SEPARATOR);

// root path
defined("ROOT_PATH")
	|| define("ROOT_PATH", realpath(dirname(__FILE__) . DS."..".DS));
	
// classes folder
defined("CLASSES_DIR")
	|| define("CLASSES_DIR", "classes");

// pages directory
defined("PAGES_DIR")
	|| define("PAGES_DIR", "pages");

// inc folder
defined("INC_DIR")
	|| define("INC_DIR", "include");
	
// templates folder
defined("TEMPLATE_DIR")
	|| define("TEMPLATE_DIR", "template");

// add all above directories to the include path
set_include_path(implode(PATH_SEPARATOR, array(
	realpath(ROOT_PATH.DS.CLASSES_DIR),
	realpath(ROOT_PATH.DS.PAGES_DIR),
	realpath(ROOT_PATH.DS.INC_DIR),
	realpath(ROOT_PATH.DS.TEMPLATE_DIR),
	get_include_path()
)));




?>