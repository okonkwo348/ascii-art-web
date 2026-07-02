# FROM golang:1.24

# WORKDIR /app

# COPY go.mod ./

# RUN go mod download 

# COPY . .

# EXPOSE 8080

# CMD ["go", "run", "."]


# stage 1 - Build the application
FROM golang:2.24 AS builder

WORKDIR /app

COPY go.mod ./

RUN go mod download

COPY . .

RUN go build -o ascii-art-web .

#stage 2 - Runtime image
FROM alpine

WORKDIR /app

COPY --from=builder /app/ascii-art-web .

COPY --from=builder  /app/banner ./banner

COPY --from=builder /app/templates  ./templates

COPY --from=builder  /app/static  ./static

EXPOSE 8080

CMD ["./ascii-art-web"]



