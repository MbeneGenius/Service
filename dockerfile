FROM nginxinc/nginx-unprivileged:1.27-alpine

# Le nom d'origine contient des espaces et des accents : on le renomme en index.html
COPY "index.html" /usr/share/nginx/html/index.html

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget -qO- http://localhost:8080/ >/dev/null || exit 1
