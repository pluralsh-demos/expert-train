# Chrono Escape is a single self-contained HTML file, so the image is just unprivileged nginx serving it.
FROM nginxinc/nginx-unprivileged:1.27-alpine
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY chrono-escape.html /usr/share/nginx/html/index.html
EXPOSE 8080
