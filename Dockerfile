FROM alpine:latest
RUN apk add --no-cache ca-certificates unzip wget
RUN wget https://github.com/pocketbase/pocketbase/releases/download/v0.22.19/pocketbase_0.22.19_linux_amd64.zip \
    && unzip pocketbase_0.22.19_linux_amd64.zip \
    && chmod +x pocketbase
EXPOSE 8080
CMD ["./pocketbase", "serve", "--http=0.0.0.0:8080"]
