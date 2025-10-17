FROM debian:bullseye

RUN apt-get update && apt-get install -y nginx curl openssl

# Chemins harmonisés avec .env et nginx.conf
RUN mkdir -p /etc/ssl/certs /etc/ssl/private

RUN openssl req -x509 -nodes -days 365 \
    -out /etc/ssl/certs/nginx.crt \
    -keyout /etc/ssl/private/nginx.key \
    -subj "/C=FR/ST=IDF/L=Paris/O=42/OU=42/CN=efranco.42.fr/UID=efranco"

RUN mkdir -p /var/run/nginx

EXPOSE 443

COPY conf/nginx.conf /etc/nginx/nginx.conf

# Permissions sur le bon dossier (en fonction de ce que tu utilises réellement)
RUN mkdir -p /var/www/wordpress
RUN chmod 755 /var/www/wordpress
RUN chown -R www-data:www-data /var/www/wordpress

CMD ["nginx", "-g", "daemon off;"]