FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt install -y \
    openjdk-21-jdk \
    nginx \
    openssh-server \
    git \
    php-cli \
    php-mysql

RUN mkdir /var/run/sshd

COPY nginx/default.conf /etc/nginx/sites-enabled/default

EXPOSE 8080
EXPOSE 8443
EXPOSE 22

CMD service ssh start && nginx -g "daemon off;"
