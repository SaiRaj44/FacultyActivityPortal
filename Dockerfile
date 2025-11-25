FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# ------------------------------
# Install dependencies
# ------------------------------
RUN apt update && \
    apt install -y software-properties-common lsb-release curl gnupg2 ca-certificates tzdata && \
    ln -fs /usr/share/zoneinfo/UTC /etc/localtime && dpkg-reconfigure --frontend noninteractive tzdata

# ------------------------------
# Add Ondrej PHP PPA (for PHP 7.0)
# ------------------------------
RUN add-apt-repository ppa:ondrej/php -y

# ------------------------------
# Install Apache + PHP 7.0 + common extensions
# ------------------------------
RUN apt-get -o Acquire::Check-Valid-Until=false update && \
    apt-get install -y apache2 \
                       php7.0 \
                       php7.0-cli \
                       php7.0-common \
                       php7.0-mysql \
                       php7.0-xml \
                       php7.0-mbstring \
                       php7.0-curl \
                       php7.0-zip \
                       php7.0-gd \
                       php7.0-opcache

# Enable Apache modules
RUN a2enmod php7.0 rewrite

# Expose Apache port
EXPOSE 80

# Set working directory
WORKDIR /var/www/html

# Start Apache in foreground
CMD ["/usr/sbin/apache2ctl", "-D", "FOREGROUND"]
