
#!/bin/bash

set -e

echo "Aguardando PostgreSQL..."

until docker compose exec -T db pg_isready -U movieflix -d movieflix >/dev/null 2>&1; do
    sleep 2
done

echo "Aguardando aplicação Spring Boot..."

until docker compose exec -T app sh -c \
    'curl -fsS http://localhost:8080/actuator/health >/dev/null 2>&1'; do
    sleep 2
done

echo "Executando carga inicial..."

docker compose exec -T db \
    psql -v ON_ERROR_STOP=1 \
    -U movieflix \
    -d movieflix < database/init.sql

echo "Carga inicial concluída!"
