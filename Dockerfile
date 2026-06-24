FROM php:8.2-apache

# Install necessary packages
RUN apt-get update && apt-get install -y \
    libzip-dev \
    zip \
    unzip \
    curl

# Install PHP zip extension
RUN docker-php-ext-install zip

# Enable Apache mod_rewrite for .htaccess
RUN a2enmod rewrite

# Apache ko root read karne ki permission do
RUN echo "<Directory /var/www/html>\n    Options Indexes FollowSymLinks\n    AllowOverride All\n    Require all granted\n</Directory>" >> /etc/apache2/apache2.conf

# Working directory set karo
WORKDIR /var/www/html

# GitHub se saara data (ai-hero.zip aur Dockerfile) container mein copy karo
COPY . /var/www/html/

# Zip ko extract karo, 'ai-hero' folder ka saara data (hidden files sahit) bahar lao, aur fir kachra saaf karo
RUN unzip ai-hero.zip \
    && cp -r ai-hero/. /var/www/html/ \
    && rm -rf ai-hero ai-hero.zip Dockerfile

# Files aur folders ke liye strict permissions set karo
RUN chown -R www-data:www-data /var/www/html \
    && find /var/www/html -type d -exec chmod 755 {} \; \
    && find /var/www/html -type f -exec chmod 644 {} \;

# Port 80 expose karo
EXPOSE 80
