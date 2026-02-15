# Use official Nginx image
FROM nginx:alpine

# Remove default html files
RUN rm -rf /usr/share/nginx/html/*

# Copy your login.html to default nginx html folder
COPY login.html /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
