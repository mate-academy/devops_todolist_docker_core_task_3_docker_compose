# Stage 1: Build stage
ARG PYTHON_VERSION=3.8
FROM python:${PYTHON_VERSION} AS builder

WORKDIR /app
COPY . .

# Stage 2: Runtime stage
FROM python:${PYTHON_VERSION} AS run

WORKDIR /app
ENV PYTHONUNBUFFERED=1

COPY --from=builder /app .

RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

EXPOSE 8080

# Run database migrations and start Django application
ENTRYPOINT ["sh", "-c", "python manage.py migrate && python manage.py runserver 0.0.0.0:8080"]