# Base image PHP 8.2 with Apache
FROM php:8.2-apache

# System packages update aur ZIP/UNZIP ke liye zaroori libraries install karo
RUN apt-get update && apt-get install -y \
    libzip-dev \
    zip \
    unzip \
    curl

# PHP extensions install karo (ZIP support ke liye bahut zaroori hai)
RUN docker-php-ext-install zip

# Apache mod_rewrite enable karo taaki tumhara .htaccess file sahi se kaam kare
RUN a2enmod rewrite

# Working directory set karo
WORKDIR /var/www/html

# Tumhare saare folders (js, includes) aur files ko Docker container mein copy karo
COPY . /var/www/html/

# Files aur folders ki permissions set karo taaki upload.php zip bana sake bina permission error ke
RUN chown -R www-data:www-data /var/www/html \
    && chmod -R 755 /var/www/html

# Render ke liye default web port expose karo
EXPOSE 80
