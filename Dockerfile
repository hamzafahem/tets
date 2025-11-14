FROM php:8.2-apache

# Installer extensions PHP 7asb lbesoin
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Copier projet
COPY . /var/www/html/

# Donner permissions
RUN chown -R www-data:www-data /var/www/html

# Exposer port
EXPOSE 80
