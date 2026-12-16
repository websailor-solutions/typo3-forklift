# Node 24 (LTS) aus dem offiziellen Image; auf 26 wechseln, sobald es LTS ist
FROM node:24-alpine AS node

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
    libstdc++ \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install gd intl \
    && rm -rf /var/cache/apk/*

# Node und npm aus dem node:24-alpine Image übernehmen
COPY --from=node /usr/local/bin/node /usr/local/bin/node
COPY --from=node /usr/local/lib/node_modules /usr/local/lib/node_modules
RUN ln -s ../lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm \
    && ln -s ../lib/node_modules/npm/bin/npx-cli.js /usr/local/bin/npx

# Composer installieren
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# Deployer und TYPO3 Surf in einem Schritt installieren (Surf 3.6 erlaubt nur Symfony <= 7,
# getrennt installiert würde Deployer 8 unter PHP >= 8.4 zuerst Symfony 8 wählen)
RUN composer global require deployer/deployer:^8.0 typo3/surf:^3.6

# PATH setzen für globale Composer-Binaries
ENV PATH="$PATH:/root/.composer/vendor/bin"

CMD ["php", "-a"]
