# Running the Todolist App with Docker Compose

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/) installed
- [Docker Compose](https://docs.docker.com/compose/install/) installed (included with Docker Desktop)

## Start the application

From the project root directory, run:

```bash
docker-compose up --build
```

This will:
1. Build the MySQL image from `Dockerfile.mysql`
2. Build the Django app image from `Dockerfile`
3. Start both containers on a shared network
4. Run database migrations automatically on app startup
5. Serve the app at http://localhost:8080

To run in detached (background) mode:

```bash
docker-compose up --build -d
```

## Stop the application

```bash
docker-compose down
```

This stops and removes the containers but **preserves** the `db-data` volume (todos are not lost).

To stop and also delete all data (the MySQL volume):

```bash
docker-compose down -v
```

## View logs

```bash
docker-compose logs -f
```
