FROM nginx:1.31.11-alpine@sha256:25a0ee122bb000ec1286aa01f6dd34c8e01fb1a2c730e723398c513093cdc2c8

# Pick up Alpine security fixes released after the pinned base image.
RUN apk upgrade --no-cache \
    && apk add --no-cache "zlib>=1.4-r0"

COPY default.conf /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/nginx.conf
COPY www /var/www
#nginxを扱うためのdockerfile
CMD ["nginx", "-g", "daemon off;"]
