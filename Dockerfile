FROM nginx:1.27-alpine
COPY public/ /usr/share/nginx/html/
RUN printf 'pid /tmp/nginx.pid;\n' > /etc/nginx/nginx.conf && printf 'server { listen 8080; root /usr/share/nginx/html; index index.html; location / { try_files $uri $uri/ /index.html; } }\n' > /etc/nginx/conf.d/default.conf && mkdir -p /tmp/client_temp /tmp/proxy_temp /tmp/fastcgi_temp /tmp/uwsgi_temp /tmp/scgi_temp && chown -R 101:101 /tmp /var/cache/nginx
USER 101
EXPOSE 8080
