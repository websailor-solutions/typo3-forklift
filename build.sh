#!/bin/bash

VERSION=${1:-"all"}
VARIANT=${2:-"all"}

# GitHub Container Registry
GITHUB_USER="websailor-solutions"
REGISTRY="ghcr.io/${GITHUB_USER}"

# VERSIONS=("8.2" "8.3" "8.4")
VERSIONS=("8.3" "8.4" "8.5")

# VARIANTS=("alpine" "debian")
VARIANTS=("alpine")

# Falls ein Parameter übergeben wurde, nur diese Version/Variante bauen
if [ ! -z "$1" ]; then
    VERSIONS=("$1")
fi

if [ ! -z "$2" ]; then
    VARIANTS=("$2")
fi

# Durch alle Versionen und Varianten iterieren
for version in "${VERSIONS[@]}"; do
    for variant in "${VARIANTS[@]}"; do
        IMAGE_NAME="$REGISTRY/typo3-forklift:${version}-${variant}"
        BUILD_DIR="${variant}-${version}"

        echo "🔨 Baue Image: ${IMAGE_NAME} aus ${BUILD_DIR}/Dockerfile..."
        docker build --platform linux/amd64 -t ${IMAGE_NAME} ${BUILD_DIR}

        echo "🚀 Pushe Image: ${IMAGE_NAME} zur Github Registry..."
        docker push ${IMAGE_NAME}

        echo "✅ Fertig: ${IMAGE_NAME}"
    done
done

echo "🎉 Alle Images erfolgreich gebaut und gepusht!"
