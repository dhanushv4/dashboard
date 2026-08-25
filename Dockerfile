FROM nginx:latest

COPY webpages /usr/share/nginx/html
COPY start.sh /start.sh

RUN chmod +x /usr/share/nginx/html/rotate_pages.sh
RUN chmod +x /start.sh

RUN rm -f /usr/share/nginx/html/index.nginx-debian.html

CMD ["/start.sh"]
