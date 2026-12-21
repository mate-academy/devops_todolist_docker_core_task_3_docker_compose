# Docker Compose Instructions

## Start

From the project directory, build the images and start the app and MySQL:

```bash
docker compose up --build -d
```

Open the app at [http://localhost:8080](http://localhost:8080). To follow container logs:

```bash
docker compose logs -f
```

To rebuild without using the build cache:

```bash
docker compose build --no-cache
docker compose up -d --force-recreate
```

## Stop

Stop and remove the containers and network while keeping the database volume:

```bash
docker compose down
```

To also delete the stored database data, run `docker compose down --volumes`.
