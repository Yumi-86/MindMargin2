FROM php:8.2-fpm

# システム依存パッケージ
RUN apt-get update && apt-get install -y \
    git \
    curl \
    zip \
    unzip \
    libpng-dev \
    libonig-dev \
    libxml2-dev \
    libzip-dev \
    && docker-php-ext-install \
        pdo_mysql \
        mbstring \
        exif \
        pcntl \
        bcmath \
        gd \
        zip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Composer インストール
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Node.js & npm インストール（Tailwind CSS ビルド用）
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# 作業ディレクトリ
WORKDIR /var/www/html

# www-data ユーザーで実行（セキュリティ対策）
RUN chown -R www-data:www-data /var/www/html

USER www-data
