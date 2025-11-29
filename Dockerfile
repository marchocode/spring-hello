FROM nginx:stable-alpine

# Copy built static files to nginx html directory
COPY ./dist /usr/share/nginx/html

# Use custom nginx config (if present) for SPA fallback and caching
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]

