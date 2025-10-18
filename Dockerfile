# Étape : Nginx pour servir le build Flutter Web
FROM nginx:alpine

# Supprimer le contenu par défaut de Nginx
RUN rm -rf /usr/share/nginx/html/*

# Copier les fichiers du build Flutter dans le dossier de Nginx
COPY web /usr/share/nginx/html

# Copier une config nginx personnalisée (optionnelle)
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf

# Exposer le port 80
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
