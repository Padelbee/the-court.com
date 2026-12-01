FROM nginx:1.30.6-alpine@sha256:583b7f2fce1cdb8da5ad5c39ebd3c33b98b87d493190e548bdee1fa8c619c311
COPY . /usr/share/nginx/html
RUN mv /usr/share/nginx/html/nginx/default.conf /etc/nginx/conf.d/default.conf \
 && rm -rf /usr/share/nginx/html/nginx
