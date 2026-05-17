#!/bin/sh

if [ -f /var/www/html/composer.json ] && [ ! -d /var/www/html/vendor ]; then
    composer install --no-interaction --prefer-dist
fi

if [ -f /var/www/html/artisan ]; then
    mkdir -p \
        storage/framework/cache/data \
        storage/framework/sessions \
        storage/framework/views \
        storage/logs \
        bootstrap/cache

    chown -R www-data:www-data storage bootstrap/cache 2>/dev/null \
        || chmod -R 777 storage bootstrap/cache

    php artisan config:clear 2>/dev/null || true
    php artisan route:clear 2>/dev/null || true
    php artisan view:clear 2>/dev/null || true
fi

if [ "$1" = "php-fpm" ]; then
    exec docker-php-entrypoint php-fpm
fi

exec "$@"
