Running the TodoList application with Docker Compose

This setup starts two containers:
- app — the Django TodoList application, exposed at http://localhost:8080.
- db — MySQL 8.0, with its data stored in the named Docker volume mysql_data.
The application container waits until MySQL passes its health check. Its entrypoint then runs Django migrations and starts the development server.

Prerequisites
- Docker Engine or Docker Desktop installed and running.
- Docker Compose v2 (docker compose command).
- The project root contains Dockerfile, docker-compose.yml, requirements.txt, and manage.py.

1. Configure Django to use MySQL
The Compose file passes these environment variables to the application:
Variable	Value
DB_HOST	db
DB_PORT	3306
DB_NAME	app_db
DB_USER	app_user
DB_PASSWORD	1234
In settings.py, configure the Django database connection to read these variables. Since the supplied requirements include mysql-connector-python, the corresponding Django backend can be configured as follows:
import os

DATABASES = {
    "default": {
        "ENGINE": "mysql.connector.django",
        "NAME": os.environ.get("DB_NAME", "app_db"),
        "USER": os.environ.get("DB_USER", "app_user"),
        "PASSWORD": os.environ.get("DB_PASSWORD", "1234"),
        "HOST": os.environ.get("DB_HOST", "db"),
        "PORT": os.environ.get("DB_PORT", "3306"),
    }
}
If the project already has a MySQL DATABASES configuration, update it to use the Compose service hostname db and the environment variables above. Do not use localhost as the database host from inside the app container: localhost would refer to the app container itself.

2. Build and start the containers
Run these commands from the directory containing docker-compose.yml:
docker compose up --build
Compose builds the Django image, creates the MySQL container and persistent volume if they do not exist, waits for the database health check, and then starts the app. The app entrypoint runs:
python manage.py migrate
python manage.py runserver 0.0.0.0:8080
Open http://localhost:8080 in your browser.

To start the containers in the background:
docker compose up --build -d
3. Check status and view logs
Show container status:
docker compose ps
Follow logs from both services:
docker compose logs -f
Follow only the application logs:
docker compose logs -f app
Follow only the MySQL logs:
docker compose logs -f db

4. Stop the containers
Stop and remove the containers and Compose-created network, while preserving the MySQL volume:
docker compose down
If you started the stack in the foreground with docker compose up, press Ctrl+C, then run docker compose down if you also want Compose to remove the stopped containers and network.

Start it again later with:
docker compose up -d
The existing mysql_data volume is reused, so stored todos remain available.

5. Stop the containers and delete the database data
Warning: the following command also deletes the named MySQL volume and permanently removes the todos stored in it:
docker compose down --volumes
Use this only when you intentionally want a clean database.
Notes
- The database is not built into the Django image. Compose runs the official mysql:8.0 image directly, so a separate Dockerfile.mysql is not required.
- The named volume mysql_data is mounted at /var/lib/mysql; it persists across ordinary docker compose down and container recreation.
- depends_on with condition: service_healthy prevents the app from starting before MySQL is ready to accept connections.
- The credentials shown here are suitable only for local development. Use secrets or externally supplied environment variables for production.
- Django's runserver is a development server. Use a production WSGI/ASGI server and appropriate security settings for deployment.