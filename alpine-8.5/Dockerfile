# Alpine-basiertes PHP 8.5 CLI-Image
FROM php:8.5-cli-alpine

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

# Deployer und TYPO3 Surf in einem Schritt installieren (Surf 3.6 erlaubt nur Symfony <= 7,
# getrennt installiert würde Deployer 8 unter PHP >= 8.4 zuerst Symfony 8 wählen)
RUN composer global require deployer/deployer:^8.0 typo3/surf:^3.6

# PATH setzen für globale Composer-Binaries
ENV PATH="$PATH:/root/.composer/vendor/bin"

CMD ["php", "-a"]
