FROM ubuntu:latest
LABEL maintainer="kapil dhoundiyal"
RUN apt update -y 
RUN apt install apache2 iproute2 curl -y  
COPY index.html /var/www/html
EXPOSE 8080
WORKDIR kapilll
ENTRYPOINT ["apache2ctl", "-D", "FOREGROUND"]

