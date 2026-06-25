FROM golang:1.21.13-alpine AS builder

WORKDIR /app
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -trimpath -ldflags "-s -w" -o /main main.go

FROM scratch
COPY --from=builder /main /main
CMD ["/main"]