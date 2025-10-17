#!/bin/bash
set -e

echo "=== Script auto_config.sh START ==="

WP_PATH="/var/www/wordpress"

echo "Waiting for MariaDB..."
until mysqladmin ping -h"${MYSQL_HOST:-mariadb}" --silent; do
    sleep 1
done
echo "MariaDB ready!"

if [ ! -f "$WP_PATH/wp-config.php" ]; then
    echo "Downloading WordPress..."
    wp core download --allow-root --path="$WP_PATH"

    echo "Generating wp-config.php..."
    wp config create \
        --allow-root \
        --dbname="$MYSQL_DATABASE" \
        --dbuser="$MYSQL_USER" \
        --dbpass="$MYSQL_PASSWORD" \
        --dbhost="${MYSQL_HOST:-mariadb}:3306" \
        --path="$WP_PATH"

    echo "Installing WordPress..."
    wp core install \
        --allow-root \
        --url="https://${DOMAIN_NAME}" \
        --title="MonSuperSite" \
        --admin_user="$WP_ADMIN_USER" \
        --admin_password="$WP_ADMIN_PASS" \
        --admin_email="$WP_ADMIN_EMAIL" \
        --path="$WP_PATH"

    echo "Creating secondary user..."
    wp user create \
        "$WP_USER" \
        "$WP_USER_EMAIL" \
        --user_pass="$WP_USER_PASS" \
        --role=author \
        --allow-root \
        --path="$WP_PATH"

    chown -R www-data:www-data "$WP_PATH"
    echo "WordPress install complete!"
else
    echo "WordPress already installed."
fi

mkdir -p /run/php
echo "Starting PHP-FPM..."
exec php-fpm7.4 -F