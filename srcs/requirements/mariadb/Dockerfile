FROM debian:bullseye

RUN apt-get update && \
    apt-get install -y mariadb-server vim && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* && \
    mkdir -p /run/mysqld && \
    chown mysql:mysql /run/mysqld 


COPY conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf

COPY init-mariadb.sh /init-mariadb.sh
RUN chmod +x /init-mariadb.sh

CMD ["/init-mariadb.sh"]