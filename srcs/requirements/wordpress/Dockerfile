FROM debian:bullseye
RUN apt-get update && apt-get upgrade -y && \
    apt-get install -y wget php7.4 php-fpm php-mysql mariadb-client && \
    apt-get clean && rm -rf /var/lib/apt/lists/*
COPY www.conf /etc/php/7.4/fpm/pool.d/www.conf
RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x wp-cli.phar && mv wp-cli.phar /usr/local/bin/wp
COPY auto_config.sh /auto_config.sh
RUN chmod +x /auto_config.sh

CMD ["/auto_config.sh"]