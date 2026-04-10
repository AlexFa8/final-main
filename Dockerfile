FROM golang:1.25-alpine AS builder

WORKDIR /app

COPY main.go .
COPY parcel.go .
COPY parcel_test.go .

RUN go mod init parcel-tracker 2>/dev/null || true
RUN go mod tidy
RUN go build -o parcel-tracker main.go parcel.go

FROM alpine:latest

WORKDIR /app

COPY --from=builder /app/parcel-tracker .
COPY tracker.db .

EXPOSE 8080

CMD ["./parcel-tracker"]