#!/usr/bin/env bash
# Sanitized & Reproducible Mahara 25.04 Provisioning Script (Ubuntu/Debian)
# Security Note: All secrets and hostnames are injected via environment variables at runtime.
set -euo pipefail

: "${MAHARA_DOMAIN:?Set MAHARA_DOMAIN (e.g. mahara.example.edu)}"
: "${MAHARA_DB_PASS:?Set MAHARA_DB_PASS via secure secret store}"

PASSWORD_SALT=$(openssl rand -base64 48)
URL_SECRET=$(openssl rand -base64 48)

sudo apt-get update
sudo apt-get install -y apache2 postgresql php8.3-common php8.3-cli libapache2-mod-php8.3 \
  php8.3-curl php8.3-gd php8.3-pgsql php8.3-xmlrpc php8.3-zip php8.3-xml php8.3-mbstring php8.3-intl php-sqlite3

sudo mkdir -p /var/lib/maharadata/main
sudo chown -R www-data:www-data /var/lib/maharadata/main
echo "Provisioned isolated dataroot and generated 48-byte cryptographic salt & URL secret."
