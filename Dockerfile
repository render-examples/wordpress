FROM wordpress:apache

USER root

# Install necessary packages
RUN apt-get update \
    && apt-get install -y --no-install-recommends magic-wormhole \
    && rm -rf /var/lib/apt/lists/*

# Allow shell access for www-data
RUN usermod -s /bin/bash www-data

# Configure Apache memory management
COPY mpm_prefork.conf /etc/apache2/mods-available/mpm_prefork.conf

# Configure PHP memory management
COPY php-custom.ini /usr/local/etc/php/conf.d/zz-custom.ini

# Enable Apache modules
RUN a2enmod rewrite expires headers deflate

# Ensure proper ownership of web directory
RUN chown -R www-data:www-data /var/www/html

# Validate Apache configuration
RUN apache2ctl configtest

# Run as non-root user
USER www-data
