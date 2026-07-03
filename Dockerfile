FROM nginx:alpine

RUN addgroup -S appgroup && \
    adduser -S appuser -G appgroup

COPY index.html /usr/share/nginx/html/

RUN chown -R appuser:appgroup /usr/share/nginx/html

USER appuser

EXPOSE 8080