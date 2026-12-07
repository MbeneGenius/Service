FROM nginx:alpine

RUN rm -rf /usr/share/nginx/html/*

COPY ["Réception de service.html", "/usr/share/nginx/html/index.html"]

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
