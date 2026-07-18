# GitOps Example Backend

A robust, simple FastAPI backend application with an SQLite database, featuring CRUD operations for managing `Item`s. Designed to be easily deployed across various environments via Docker.

## Features

- **FastAPI Framework:** High-performance async REST API.
- **SQLite Database:** Zero-configuration local database using SQLAlchemy ORM.
- **Environment Parity:** Dockerfiles provided for `dev`, `staging`, and `prod` environments.
- **Testing & Linting:** Integrated `pytest`, `black`, `isort`, and `flake8` for code quality.
- **Automatic Documentation:** Swagger UI automatically generated at `/docs`.

## Getting Started

### Local Development Setup

To run the application locally without Docker, you can use the provided `Makefile` which handles virtual environment creation, dependencies, formatting, linting, and tests.

1. **Install dependencies:**

   ```bash
   make install
   ```

2. **Run the development server:**

   ```bash
   make dev
   ```

   The API will be available at `http://localhost:5000` (auto-reload is enabled).

3. **Format code:**

   ```bash
   make format
   ```

4. **Lint code:**

   ```bash
   make lint
   ```

5. **Run tests:**

   ```bash
   make test
   ```

6. **Clean up virtual environment and database:**
   ```bash
   make clean
   ```

### Docker Setup

You can build and run the application using Docker. There are separate Dockerfiles tailored for each stage of the lifecycle.

#### Development

Runs the app with Uvicorn auto-reload enabled.

```bash
docker build -t gitops-backend:dev -f Dockerfile.dev .
docker run -p 5000:5000 -v $(pwd):/app gitops-backend:dev
```

#### Staging

Runs the app normally without hot-reload.

```bash
docker build -t gitops-backend:staging -f Dockerfile.staging .
docker run -p 5000:5000 gitops-backend:staging
```

#### Production

Runs the app as a non-root user (`app`) for enhanced security.

```bash
docker build -t gitops-backend:prod -f Dockerfile.prod .
docker run -p 5000:5000 gitops-backend:prod
```

## API Endpoints

- `GET /health` : Returns a health check status (`{"status": "ok"}`).
- `GET /items` : List all items. (Supports `skip` and `limit` query parameters).
- `GET /items/{id}` : Get a specific item by its ID.
- `POST /items` : Create a new item.
- `PUT /items/{id}` : Update an existing item.
- `DELETE /items/{id}` : Delete an item.

Visit `http://localhost:5000/docs` to view the interactive Swagger UI and test the endpoints directly from your browser.
