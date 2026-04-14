FROM alpine:latest

RUN apk add --no-cache unzip ca-certificates wget

# Скачиваем самую свежую версию PocketBase (на апрель 2026 — v0.36.x)
ARG PB_VERSION=0.36.9
RUN wget https://github.com/pocketbase/pocketbase/releases/download/v${PB_VERSION}/pocketbase_${PB_VERSION}_linux_amd64.zip \
    -O /tmp/pb.zip && \
    unzip /tmp/pb.zip -d /pb/ && \
    rm /tmp/pb.zip && \
    chmod +x /pb/pocketbase

# Копируем твои папки
COPY pb_data /pb/pb_data
COPY pb_migrations /pb/pb_migrations

WORKDIR /pb

# Создаём суперпользователя + запускаем сервер
CMD ./pocketbase superuser upsert "artemonk@internet.ru" "254254254art254" && ./pocketbase serve --http=0.0.0.0:$PORT --dir=./pb_data
