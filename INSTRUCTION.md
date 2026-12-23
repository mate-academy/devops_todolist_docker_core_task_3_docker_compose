# Django ToDo List + MySQL: Docker Compose Instructions
 
This project runs two containers with Docker Compose:
 
- `mysql` is the MySQL database (data is stored in the persistent volume `db-data`)
- `app` is the Django ToDo application
 
## Prerequisites
 
- Docker and Docker Compose installed and running
- In `todolist/settings.py` the database host must be the name of the MySQL service:
 
```python
'HOST': 'mysql',
```
 
## Run the containers
 
From the project folder (where `docker-compose.yml` is located) run:
 
```bash
docker-compose up -d --build
```
 
> With newer Docker versions you can use `docker compose` (without the dash) instead of `docker-compose`.
 
- `--build` builds the images before starting
- `-d` runs the containers in the background
 
On start the app container applies the database migrations and then starts the Django server. If MySQL is not ready yet, the app container restarts automatically (`restart: on-failure`) until the database is available. This can take a few seconds.
 
## Check that everything works
 
```bash
docker-compose ps
docker-compose logs -f app
```
 
In the logs you should see `Starting development server at http://0.0.0.0:8080/`.
 
## Open the app in a browser
 
- App: http://localhost:8080/
- API: http://localhost:8080/api/
 
Todos are saved in the MySQL database. The data stays in the `db-data` volume even after the containers are removed.
 
## Stop the containers
 
Stop the containers (they can be started again with `docker-compose start`):
 
```bash
docker-compose stop
```
 
Stop and remove the containers and the network (the data in the volume is kept):
 
```bash
docker-compose down
```
 
Stop and remove everything including the volume with the database data:
 
```bash
docker-compose down -v
```