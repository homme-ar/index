FROM nginxinc/nginx-unprivileged:alpine-slim

COPY config/default.conf /etc/nginx/conf.d/default.conf
COPY web/ /usr/share/nginx/html/

EXPOSE 8080
