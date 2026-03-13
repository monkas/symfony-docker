# ./docker/php/Dockerfile

FROM composer:2.9 AS composer

FROM php:8.5-fpm-alpine
RUN apk add --no-cache \
    bash \
    curl \
    git \
    icu-dev \
    make

RUN mkdir -p /var/www/app \
    && apk add --no-cache --virtual=.build-deps \
        autoconf \
        g++ \
    && docker-php-ext-configure intl \
    && docker-php-ext-install -j"$(nproc)" intl pdo_mysql \
    && pecl install apcu \
    && docker-php-ext-enable apcu intl \
    && pecl install redis  \
    && docker-php-ext-enable redis \
    && apk del .build-deps

WORKDIR /var/www/app/

RUN PATH=$PATH:/var/www/app/vendor/bin:bin
COPY --from=composer /usr/bin/composer /usr/bin/composer

COPY docker/php/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

RUN chown -R 1000:1000 /var/www/app
USER 1000:1000

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]



