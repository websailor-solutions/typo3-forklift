# Alpine-basiertes PHP 8.4 CLI-Image
FROM php:8.4-cli-alpine

# Arbeitsverzeichnis
WORKDIR /app

# Notwendige Pakete installieren
RUN set -eux; \
    apk add --no-cache \
    bash \
    git \
    openssh-client \
    zip \
    unzip \
    curl \
    icu-dev \
    rsync \
    freetype-dev \
    libjpeg-turbo-dev \
    libpng-dev \
    nodejs \
    npm \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install gd intl \
    && rm -rf /var/cache/apk/*

# Composer installieren
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# Deployer installieren
RUN composer global require deployer/deployer:^7.5

# TYPO3 Surf installieren
RUN composer global require typo3/surf:^3.6

# PATH setzen für globale Composer-Binaries
ENV PATH="$PATH:/root/.composer/vendor/bin"

CMD ["php", "-a"]
