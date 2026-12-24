FROM registry.yandexcloud.net/crp9b8q3fv2ihqmah34i/golang:1.27.1
WORKDIR /app
COPY . .
RUN go mod download
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /finale_task
CMD ["/finale_task"]