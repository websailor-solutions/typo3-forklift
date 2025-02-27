# Alpine-basiertes PHP 8.4 CLI-Image
FROM php:8.4-cli-alpine

# Arbeitsverzeichnis
WORKDIR /app

# Notwendige Pakete installieren
RUN apk add --no-cache \
    bash \
    git \
    openssh-client \
    zip \
    unzip \
    curl \
    && rm -rf /var/cache/apk/*

# Composer installieren
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# Deployer installieren
RUN curl -LO https://deployer.org/deployer.phar \
    && chmod +x deployer.phar \
    && mv deployer.phar /usr/local/bin/dep

# PATH setzen für globale Composer-Binaries
ENV PATH="$PATH:/root/.composer/vendor/bin"

CMD ["php", "-a"]
