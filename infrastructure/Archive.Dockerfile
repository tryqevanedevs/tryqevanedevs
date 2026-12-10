FROM golang:1.22-alpine AS build
WORKDIR /src
COPY .qevane-build/archive/go.mod ./
COPY .qevane-build/archive/main.go ./
RUN CGO_ENABLED=0 go build -trimpath -o /qevane-archive .
FROM alpine:3.21
RUN addgroup -S qevane && adduser -S -G qevane qevane && mkdir /data && chown qevane:qevane /data
COPY --from=build /qevane-archive /usr/local/bin/qevane-archive
USER qevane
ENTRYPOINT ["/usr/local/bin/qevane-archive"]
