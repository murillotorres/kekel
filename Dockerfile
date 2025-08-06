# Usar imagem oficial slim do PHP 8.1 com Apache
FROM php:8.1-apache-bullseye

# Metadados
LABEL maintainer="you@example.com"

# Instalar extensões e dependências necessárias para PostgreSQL
RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        libpq-dev \
        git \
    && docker-php-ext-install pdo_pgsql \
    && apt-get purge -y --auto-remove \
        git \
    && rm -rf /var/lib/apt/lists/*

# Definir diretório de trabalho
WORKDIR /var/www/html

# Expor porta HTTP padrão
EXPOSE 80

# Comando padrão já é iniciar o Apache em foreground