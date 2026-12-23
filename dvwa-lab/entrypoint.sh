#!/bin/bash
chown -R mysql:mysql /var/lib/mysql /var/run/mysqld

echo '[+] Starting mysql...'
service mysql start

mysql -u root <<'SQL'
CREATE USER IF NOT EXISTS 'app'@'%' IDENTIFIED BY 'vulnerables';
GRANT ALL PRIVILEGES ON `dvwa`.* TO 'app'@'%';
FLUSH PRIVILEGES;
SQL

echo '[+] Starting apache'
exec apache2ctl -DFOREGROUND
