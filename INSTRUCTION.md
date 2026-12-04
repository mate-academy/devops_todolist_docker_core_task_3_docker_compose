# Instruction

This project runs two containers with Docker Compose:
- **python-app** — the Django Todolist application
- **mysql** — the MySQL database (data is stored in a persistent volume)

## Requirements

Docker and Docker Compose must be installed, and Docker Desktop must be running.

## How to run

Build images and start both containers in the background:
```
docker compose up -d --build
```
This command builds the images, creates the network and the volume, and starts the database and the application.
On start, the app container runs database migrations and then starts the server.

## How to check

Show the status of the containers:
```
docker compose ps
```
Show the application logs:
```
docker compose logs -f python-app
```
Open the app in a browser: http://localhost:8080

Note: the app may restart once while the database is starting. This is normal.

## How to stop

Stop and remove the containers and the network:
```
docker compose down
```
The database data is kept in the volume, so todos will still be there after the next start.

To remove everything including the database data:
```
docker compose down -v
```
Warning: all todos will be deleted.