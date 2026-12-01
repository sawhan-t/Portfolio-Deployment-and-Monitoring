FROM nginx:1.27-alpine

# Remove the default page and add your site
RUN rm -rf /usr/share/nginx/html/*
COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

# nginx:alpine already starts nginx in the foreground, so no CMD is needed
