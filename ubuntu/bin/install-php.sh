#!/bin/bash

set -e

PHP_VERSION="$1"

if [ -z "$PHP_VERSION" ]; then
echo "Usage: $0 <PHP_VERSION>"
echo "Example: $0 8.3"
exit 1
fi

curl -fsSL \
  https://packages.sury.org/debsuryorg-archive-keyring.deb \
  -o /tmp/debsuryorg-archive-keyring.deb && \
  dpkg -i /tmp/debsuryorg-archive-keyring.deb && \
  rm /tmp/debsuryorg-archive-keyring.deb

source /etc/os-release

cat > /etc/apt/sources.list.d/php.sources <<EOF
Types: deb
URIs: https://packages.sury.org/php/
Suites: ${VERSION_CODENAME}
Components: main
Signed-By: /usr/share/keyrings/debsuryorg-archive-keyring.gpg
EOF

apt-get update && \
    apt-get install -y --no-install-recommends \
        php${PHP_VERSION}-cli \
        php${PHP_VERSION}-common \
        php${PHP_VERSION}-xml \
        php${PHP_VERSION}-sqlite3 \
        php${PHP_VERSION}-mbstring \
        php${PHP_VERSION}-curl \
        php${PHP_VERSION}-zip \
        php${PHP_VERSION}-bcmath \
        php${PHP_VERSION}-intl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');"
php composer-setup.php --install-dir=/usr/local/bin --filename=composer
php -r "unlink('composer-setup.php');"

apt-get clean
rm -rf /var/lib/apt/lists/*

php --version
composer --version

