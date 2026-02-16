#!/bin/bash
set -e

echo "🚀 Levantando contenedores..."
docker compose up -d

echo "⏳ Esperando MySQL..."
until docker compose exec db mysqladmin ping -h "localhost" --silent; do
  sleep 2
done

echo "⏳ Esperando WordPress..."
sleep 5

echo "🔎 Verificando instalación..."

if ! docker compose exec wordpress wp core is-installed --allow-root 2>/dev/null; then
  echo "🛠 Instalando WordPress..."
  docker compose exec wordpress wp core install \
    --url="http://localhost:8000" \
    --title="WooCommerce Dev" \
    --admin_user="admin" \
    --admin_password="admin123" \
    --admin_email="admin@test.com" \
    --skip-email \
    --allow-root
else
  echo "✅ WordPress ya está instalado."
fi

echo "🛒 Instalando WooCommerce..."
docker compose exec wordpress \
php -d memory_limit=512M \
/usr/local/bin/wp plugin install woocommerce --activate --allow-root || true

echo "🎉 Entorno listo en http://localhost:8000"
