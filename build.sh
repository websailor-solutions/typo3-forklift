#!/bin/bash

VERSION=${1:-"all"}
VARIANT=${2:-"all"}

# VERSIONS=("8.2" "8.3" "8.4")
VERSIONS=("8.4")

# VARIANTS=("alpine" "debian")
VARIANTS=("alpine")

# Falls eine spezielle Version oder Variante angegeben wurde, nur diese bauen
if [ "$VERSION" != "all" ]; then
    VERSIONS=("$VERSION")
fi

if [ "$VARIANT" != "all" ]; then
    VARIANTS=("$VARIANT")
fi

# Durch alle Versionen und Varianten iterieren
for version in "${VERSIONS[@]}"; do
    for variant in "${VARIANTS[@]}"; do
        IMAGE_NAME="typo3-forklift:${version}-${variant}"
        BUILD_DIR="${variant}-${version}"
        echo "🔨 Baue Image: ${IMAGE_NAME} aus ${BUILD_DIR}/Dockerfile..."
        docker build -t ${IMAGE_NAME} ${BUILD_DIR}
        echo "✅ Fertig: ${IMAGE_NAME}"
    done
done
