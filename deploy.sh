#!/usr/bin/env bash
set -euo pipefail

# Laravel Production Deploy Script for DirectAdmin Hosting (Arya Gostaran)
# Usage: ./deploy.sh

PHP_BIN="${PHP_BIN:-php}"
COMPOSER_BIN="${COMPOSER_BIN:-composer}"

echo "==> [1/6] Checking PHP & Composer versions..."
$PHP_BIN -v | head -n 1
$COMPOSER_BIN --version

echo "==> [2/6] Installing production dependencies..."
$COMPOSER_BIN install --no-dev --optimize-autoloader --no-interaction

echo "==> [3/6] Putting application into maintenance mode (if available)..."
$PHP_BIN artisan down --retry=30 || true

trap '$PHP_BIN artisan up || true' EXIT

echo "==> [4/6] Running database migrations..."
$PHP_BIN artisan migrate --force

echo "==> [5/6] Rebuilding Laravel caches..."
$PHP_BIN artisan config:cache
$PHP_BIN artisan route:cache
$PHP_BIN artisan view:cache
$PHP_BIN artisan event:cache || true

echo "==> [6/6] Restarting queue workers & bringing app online..."
$PHP_BIN artisan queue:restart
$PHP_BIN artisan up

echo "==> Deployment finished successfully."
