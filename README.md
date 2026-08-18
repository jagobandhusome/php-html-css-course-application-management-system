# PHP / HTML / CSS Course Application System

A small PHP/MySQL form for collecting course applications (name, education, contact, optional payment slip upload) and sending an activation email.

> **Note:** This project was created in **2016** while I was first learning PHP, HTML, and CSS. It is beginner-level work. I am publishing it as a learning archive, not as production software.

## Features

- Public registration form for a short course
- Validation for required fields and duplicate email
- File upload for photo / bank draft
- Email activation link after signup
- MySQL storage of applications
- Local config file so database secrets stay off GitHub

## Tech stack

| Piece | Used here |
|---|---|
| Language | PHP 5-era code (runs on PHP 7/8 with `mysqli`) |
| Database | MySQL / MariaDB |
| Front end | HTML, Bootstrap 3, custom CSS, jQuery |
| Server | Apache or PHP built-in server (`router.php`) |

## Project layout

```text
├── classes/               # DB, form, user, upload helpers
├── css/  fonts/  images/  # Front-end assets
├── database/schema.sql    # Empty schema (no personal data)
├── include/               # Config + autoload
├── pages/                 # Registration and confirm pages
├── template/              # Header / footer
├── uploaded/              # Upload target (ignored except .htaccess)
├── index.php
└── router.php
```

## Requirements

- PHP 5.6+ (7.x or 8.x recommended)
- MySQL or MariaDB
- `mysqli` and `mail()` available if you test email

## Getting started

### 1. Config

```bash
cp include/db_config.local.php.example include/db_config.local.php
```

Edit the MySQL user/password if needed. Do **not** commit `include/db_config.local.php`.

### 2. Database

Import `database/schema.sql` in phpMyAdmin or:

```bash
mysql -u root < database/schema.sql
```

Tables are empty on purpose. Old applicant rows were removed before this public release.

## Run locally (no public hosting)

### XAMPP / Laragon / WAMP

1. Copy the project into `htdocs` (or `www`).
2. Start Apache and MySQL.
3. Import `database/schema.sql`.
4. If the folder is not the web root, set `SITE_BASE` in `include/db_config.local.php`, for example:

```php
define('SITE_BASE', '/php-html-css-course-application-management-system');
```

5. Open `http://localhost/php-html-css-course-application-management-system/`

### PHP built-in server

```bash
php -S localhost:8080 router.php
```

Keep `SITE_BASE` as `''`. Open [http://localhost:8080/](http://localhost:8080/). Stop with `Ctrl+C`.

## Known limitations (2016 beginner code)

- Not hardened for the public internet
- Passwords/hashes and SQL are old-style
- Email uses PHP `mail()`
- Treat this as a study project unless you rewrite the security parts

## License

MIT — use and modify freely. This is personal sample code, not an official product of any organisation.
