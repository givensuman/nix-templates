# Fully qualified, so that Podman does not have to guess the registry
FROM docker.io/library/alpine:3.24

WORKDIR /app

# Do not run as root
RUN adduser -D -u 1000 app
# A numeric ID, which the host can check without reading the image
USER 1000:1000

CMD ["echo", "Hello from the container"]
