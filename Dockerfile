FROM nginx:1.30.9-alpine@sha256:83cc137be6094da4a311e2882a048eb15d463ff06250f4c05dd611d27468bdce

# Pick up Alpine security fixes released after the pinned base image.
RUN apk upgrade --no-cache \
    && apk add --no-cache "zlib>=1.4-r0"

COPY default.conf /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/nginx.conf
COPY www /var/www
#nginxを扱うためのdockerfile
CMD ["nginx", "-g", "daemon off;"]
