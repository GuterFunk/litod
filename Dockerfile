FROM alpine:latest

# Устанавливаем нужные пакеты
RUN apk add --no-cache unzip ca-certificates

# Скачиваем самую свежую версию PocketBase (автоматически)
ARG PB_VERSION=0.23.0
RUN wget https://github.com/pocketbase/pocketbase/releases/download/v${PB_VERSION}/pocketbase_${PB_VERSION}_linux_amd64.zip \
    -O /tmp/pb.zip && \
    unzip /tmp/pb.zip -d /pb/ && \
    rm /tmp/pb.zip && \
    chmod +x /pb/pocketbase

# Копируем твои данные (если они есть)
COPY pb_data /pb/pb_data
COPY pb_migrations /pb/pb_migrations

# Рабочая папка
WORKDIR /pb

# Запуск
CMD ["./pocketbase", "serve", "--http=0.0.0.0:$PORT", "--dir=./pb_data"]