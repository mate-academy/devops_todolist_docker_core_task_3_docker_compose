# Django Todo App: Docker Compose

My solution to a Mate Academy DevOps task: running a Django todo app with a MySQL database using Docker Compose.

**Tech:** Docker, Docker Compose, Django, MySQL 8.0

## What I did
- Wrote `docker-compose.yml` to build and start the app and the MySQL database
- Added a persistent volume so todos survive container restarts
- Moved database migrations from build time to container startup
- Documented how to run and stop the app in [INSTRUCTION.md](INSTRUCTION.md)

## Run
```bash
docker compose up --build
```
Then open http://localhost:8080

---

## About the app
Django-Todolist is a todo list web application with accounts, login, an API and an interactive UI.
CSS: [Skeleton](http://getskeleton.com/). JS: [jQuery](https://jquery.com/).

## Original task
1. Prepare a `docker-compose.yml` that builds and starts both the MySQL database and the app
2. Remove `RUN python manage.py migrate`, as the database is not available at build time
3. Refactor `ENTRYPOINT` to run the database migration and then start the app
4. The application should work with `docker-compose up`
5. Create `INSTRUCTION.md` with instructions on how to run and stop the containers
6. Store todos in MySQL with a persistent volume
7. Create a PR with the changes for validation
