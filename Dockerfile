FROM alpine:latest

ARG APP_VERSION=v1
LABEL org.opencontainers.image.version=$APP_VERSION

RUN addgroup -S app && adduser -S app -G app \
    && mkdir -p /app /var/lib/course-app \
    && chown -R app:app /app /var/lib/course-app

WORKDIR /app

COPY --chown=app:app packaging/payload/memos /app/memos
RUN chmod +x /app/memos && echo "$APP_VERSION" > /app/version && chown app:app /app/version

USER app
EXPOSE 5230

CMD ["/app/memos", "--port", "5230", "--data", "/var/lib/course-app"]
