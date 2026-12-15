## 1. Build and Start Containers

1. Open a terminal in the root directory of the repository (where docker-compose.yml is located):
   cd devops_todolist_docker_core_task_3_docker_compose

2. Build the images and start both the mysql database and python-app web containers in detached mode:
   docker-compose up -d --build

On the first startup, python-app waits until the mysql service is healthy, runs database migrations (python manage.py migrate), and starts the Django server on port 8080.

## 2. Verify Running Services and Application

1. Check container status:
   docker-compose ps

2. View container logs (optional):
   docker-compose logs -f python-app

3. Open the application in your browser:
   - Web UI: http://localhost:8080/
   - REST API: http://localhost:8080/api/

## 3. Stop Containers

- Stop and remove containers while preserving saved todos in the persistent volume (db-data):
  docker-compose down

- Temporarily stop running containers without removing them:
  docker-compose stop

- Start previously stopped containers again:
  docker-compose start

- Stop and remove containers along with the persistent volume (deletes all database data):
  docker-compose down -v