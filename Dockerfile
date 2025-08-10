FROM php:8.1-fpm-alpine

# Install required PHP extensions
RUN apk add --no-cache \
    libpng-dev \
    libjpeg-turbo-dev \
    libwebp-dev \
    freetype-dev \
    libzip-dev \
    icu-dev \
    zlib-dev \
    curl-dev \
    openssl-dev \
    oniguruma-dev \
    libxml2-dev \
    autoconf \
    build-base \
    && docker-php-ext-configure gd --with-freetype --with-jpeg --with-webp \
    && docker-php-ext-install -j$(nproc) \
    gd \
    pdo_mysql \
    zip \
    intl \
    opcache \
    bcmath \
    soap \
    sockets \
    && pecl install redis \
    && docker-php-ext-enable redis

# Install Composer
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# Set working directory
WORKDIR /var/www/html

# Add user for Magento installation
RUN addgroup -g 1000 -S www && \
    adduser -u 1000 -S www -G www

# Change ownership of our applications
RUN chown -R www:www /var/www/html

USER www

CMD ["php-fpm"]