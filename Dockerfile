FROM wordpress:php8.2-apache

# Instalar dependencias necesarias
RUN apt-get update && apt-get install -y \
    less \
    mariadb-client \
    curl

# Instalar WP-CLI
RUN curl -o /usr/local/bin/wp https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x /usr/local/bin/wp

# Aumentar memoria para WooCommerce
RUN echo "memory_limit=512M" > /usr/local/etc/php/conf.d/memory-limit.ini
