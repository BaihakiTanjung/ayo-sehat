FROM nginx:1.27-alpine
COPY public/ /usr/share/nginx/html/
RUN printf 'server { listen 8080; root /usr/share/nginx/html; index index.html; location / { try_files $uri $uri/ /index.html; } }\n' > /etc/nginx/conf.d/default.conf
USER 101
EXPOSE 8080
