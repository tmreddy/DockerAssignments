FROM ubuntu
RUN apt update -y 
RUN apt install apache2 -y
RUN apt install systemctl -y
RUN systemctl start apache2
RUN systemctl enable apache2
WORKDIR /var/www/html
COPY . /var/www/html
CMD ["systemctl", "start", "apache2"]
EXPOSE 80

