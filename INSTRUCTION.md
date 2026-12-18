# Django ToDo App - Docker Compose Instructions

## Launching the Application and Database
```bash
docker-compose up --build -d
```

## Checking Container Status
To run the container in detached mode:
```bash
docker-compose ps
```

## Access the Application
Once the container is running, open your browser and go to:
- Main page: http://localhost:8000/
- API: http://localhost:8000/api/

## Stopping containers with data persistence (Volume):
```bash
docker-compose down
```

## Complete cleanup (stopping the service and deleting the database's stored data):
```bash
docker-compose down -v
```
