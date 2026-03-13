#!/bin/bash
set -e

APP_DIR=/var/www/app

if [ ! -f "$APP_DIR/composer.json" ]; then
    echo "No Symfony project detected. Creating a new Symfony project..."
    composer create-project symfony/skeleton /tmp/symfony-app --no-interaction
    cp -rT /tmp/symfony-app "$APP_DIR"
    rm -rf /tmp/symfony-app
    cd "$APP_DIR"
else
    cd "$APP_DIR"
    composer install --no-scripts
fi

exec php-fpm
