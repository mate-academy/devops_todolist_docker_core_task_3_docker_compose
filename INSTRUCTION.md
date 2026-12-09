# Running the Todolist with Docker Compose

The stack has two services:

- `db` — MySQL 8, built from `Dockerfile.mysql`. Todos and the rest of the Django data are stored in the `app_db` database.
- `web` — the Django Todolist app, built from `Dockerfile`. On startup it applies migrations and then serves the site on port 8080.

Database files live in the named volume `mysql_data`, mounted at `/var/lib/mysql`. Data survives container restarts and `docker compose down`. It is removed only when the volume itself is deleted.

## Prerequisites

- Docker Engine with the Compose plugin (`docker compose`) or Docker Compose V2 (`docker-compose`)
- Ports `8080` (application) free on the host. MySQL is not published to the host; the app reaches it on the Compose network as hostname `db`.

From the project root (the directory that contains `docker-compose.yml`):

## Start

Build the images and start both containers in the background:

```bash
docker compose up --build -d
```

`web` waits until MySQL passes its healthcheck, then runs `python manage.py migrate` and starts the development server.

Open the application:

- Landing page: http://localhost:8080/
- API: http://localhost:8080/api/

Follow logs (Ctrl+C stops following logs, it does not stop the containers):

```bash
docker compose logs -f
```

Logs of one service:

```bash
docker compose logs -f web
docker compose logs -f db
```

Check that both containers are running:

```bash
docker compose ps
```

## Stop

Stop containers and keep the MySQL volume (todos stay on disk):

```bash
docker compose stop
```

Start the same containers again without rebuilding:

```bash
docker compose start
```

Stop and remove containers and the network, but keep the database volume:

```bash
docker compose down
```

Stop and remove containers, the network, and the database volume (this deletes all todos):

```bash
docker compose down -v
```

## Database

| Setting | Value |
| --- | --- |
| Database | `app_db` |
| User | `app_user` |
| Password | `1234` |
| Root password | `1234` |
| Host inside Compose | `db` |
| Port inside Compose | `3306` |

The volume name in this project is `mysql_data`. Docker stores it as `<project>_mysql_data`. List it with:

```bash
docker volume ls
```
