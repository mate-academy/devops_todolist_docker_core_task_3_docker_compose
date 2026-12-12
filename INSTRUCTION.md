# Django ToDo App with MySQL using Docker Compose

This project uses Docker Compose to orchestrate a Django application and a MySQL database. It ensures that the database starts first, waits until it is healthy, and then runs the necessary migrations before starting the application.

## Prerequisites
* Docker and Docker Compose installed on your machine.

## How to run the application
1. Open your terminal in the root directory of the project (where `docker-compose.yml` is located).
2. Run the following command to build the images and start both containers in detached mode:
   ```bash
   docker-compose up -d --build
