# Running the App with Docker Compose

## Overview

The project consist of two services defined in `docker-compose.yml`

Both services are connected to the `db-data-network` bridge network, so the application reaches the database by service name `mysql`

## 1. Build and start the containers

Run all commands from the project root (the folder containing `docker-compose.yml`).

```bash
docker compose up --build
```

Or star in detached mode

```bash
docker compose up --build -d
```

## 2. Open the Application via Browser

1. Browse the API:

```
http://localhost:8080/api/
```

2. Start on the landing page:

```
http://localhost:8080/
```

## 3. Check the status and logs

```bash
docker compose ps
```

View logs

```bash
docker compose logs
docker compose logs app
docker compose logs -f mysql # view logs in real time
```

## 3. Stop the containers and clear (remove). Data in the volume is kept.

```bash
docker compose stop
```

```bash
docker compose down
```
