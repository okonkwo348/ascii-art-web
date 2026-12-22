# Stage 1: Build
FROM golang:1.24-alpine AS builder

WORKDIR /app

COPY go.mod ./

RUN go mod download

COPY . .

RUN CGO_ENABLED=0 go build -o ascii-art-web .

# Stage 2: Runtime
FROM alpine:3.22

WORKDIR /app

COPY --from=builder /app/ascii-art-web .
COPY --from=builder /app/banner ./banner
COPY --from=builder /app/templates ./templates
COPY --from=builder /app/static ./static

EXPOSE 8080

CMD ["./ascii-art-web"]
