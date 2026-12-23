FROM php:8.6
RUN apt-get update && apt-get -yq \
    install \
    git \
    unzip \
    zip \
    libzip-dev \
    zlib1g-dev \
    libicu-dev \
    libonig-dev
# PHPUnit requires mbstring, which is not bundled with the PHP 8.6 image
RUN docker-php-ext-install -j$(nproc) mbstring
COPY --from=ghcr.io/php/pie:bin /pie /usr/local/bin/pie
RUN pie install xdebug/xdebug:3.6.0alpha1 && pie install phpredis/phpredis
RUN php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');"
RUN php composer-setup.php --install-dir=/usr/local/bin --filename=composer
RUN echo 'memory_limit = 512M' >> /usr/local/etc/php/php.ini
WORKDIR /var/www/bundle
