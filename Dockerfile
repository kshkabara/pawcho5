# Stage 1

# FROM golang:1.21-alpine AS builder
# ARG VERSION
# WORKDIR /app
# COPY main.go .
# RUN  CGO_ENABLED=0 GOOS=linux go build -ldflags "-X main.VERSION=${VERSION}" -o myapp main.go

# FROM scratch
# COPY --from=builder /app/myapp /myapp
# EXPOSE 8080
# ENTRYPOINT ["/myapp"]



# Stage 2

FROM golang:1.21-alpine AS builder
ARG VERSION
WORKDIR /app
COPY main.go .
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags "-X main.VERSION=${VERSION}" -o myapp main.go

FROM nginx:alpine
COPY --from=builder /app/myapp /usr/bin/myapp
RUN chmod +x /usr/bin/myapp
RUN apk add --no-cache curl

HEALTHCHECK --interval=10s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:8080/ || exit 1

EXPOSE 8080
ENTRYPOINT ["/usr/bin/myapp"]