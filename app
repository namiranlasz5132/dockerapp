# Use the official nginx image as a base
FROM nginx:alpine

# Copy the local static website files to the container's web server directory
COPY src/html /usr/share/nginx/html

# Expose port 80, the default for web traffic
EXPOSE 80

# The default command runs Nginx (implied by the base image, but can be explicit)
CMD ["nginx", "-g", "daemon off;"]
