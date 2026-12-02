# Run with Docker Compose

Run from the folder that contains `docker-compose.yml`.

## Start

```bash
docker-compose up -d --build
```

App: http://localhost:8080/

## Check

```bash
docker-compose ps                                   # mysql should be healthy
docker-compose exec mysql mysqladmin ping -uapp_user -p1234   # "mysqld is alive"
docker-compose exec mysql mysql -uapp_user -p1234 app_db -e "SHOW TABLES;"
docker volume ls --filter name=db-data              # db-data volume exists
docker volume inspect --format '{{.Name}}' $(docker volume ls -q --filter name=db-data)
```

## Stop

```bash
docker-compose stop     # pause, keep containers and data
docker-compose down     # remove containers, keep data
docker-compose down -v  # remove containers and delete all data
```

## Logs

```bash
docker-compose logs -f python-app
```
