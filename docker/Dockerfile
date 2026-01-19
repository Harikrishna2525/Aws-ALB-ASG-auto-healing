FROM nginx:alpine

# Remove default config if required
# RUN rm /etc/nginx/conf.d/default.conf

# Copy application files
COPY . /usr/share/nginx/html

EXPOSE 3000

CMD ["nginx", "-g", "daemon off;"]
