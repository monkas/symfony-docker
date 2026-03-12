# ./docker/php/Dockerfile

FROM composer:2.9 AS composer

FROM php:8.5-fpm-alpine
RUN apk add --no-cache \
    bash=~5.3 \
    git=~2.53 \
    icu-dev=~78.1 \
    make

RUN mkdir -p /var/www/app \
    && apk add --no-cache --virtual=.build-deps \
        autoconf=~2.72 \
        g++=~15.2 \
    && docker-php-ext-configure intl \
    && docker-php-ext-install -j"$(nproc)" intl pdo_mysql \
    && pecl install apcu \
    && docker-php-ext-enable apcu intl \
    && pecl install redis  \
    && docker-php-ext-enable redis \
    && apk del .build-deps

WORKDIR /var/www/app/
COPY app .

RUN PATH=$PATH:/var/www/app/vendor/bin:bin
COPY --from=composer /usr/bin/composer /usr/bin/composer

RUN chown -R 1000:1000 /var/www/app
USER 1000:1000

CMD bash -c 'composer install --no-scripts --ignore-platform-reqs && php-fpm'