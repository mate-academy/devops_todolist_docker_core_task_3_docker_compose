# ToDo app with MySQL: Docker Compose

## Run

Start the MySQL database and the app (the images are built automatically):

```
docker compose up --build
```

To run in the background:

```
docker compose up -d --build
```

Database migrations are applied automatically when the app container starts.

## Access the application

Open http://localhost:8000/ in your browser.
The API is available at http://localhost:8000/api/.

## Stop

Stop and remove the containers (the data is kept in the `mysql_data` volume):

```
docker compose down
```

Stop and remove the containers together with the database volume (all data is deleted):

```
docker compose down -v
```

## Data persistence

Todos are stored in MySQL. The data directory is mounted as the named volume `mysql_data`, so the data survives container restarts.
