# Docker Compose

## What Is Docker Compose?

Think of Docker Compose as the **conductor of an orchestra** or an **all-in-one recipe**.

Without Docker Compose, if your project needs a **Frontend**, a **Backend API**, and a **Database**, you have to run three separate, long `docker run` commands with all their ports, volumes, and network settings every single time.

With **Docker Compose**:
- You write all your container settings once inside a single file named `docker-compose.yml` (or `compose.yaml`).
- You start your entire application stack with just **one single command**:
  ```bash
  docker compose up -d
  ```
- You shut everything down cleanly with:
  ```bash
  docker compose down
  ```

---

## Why Do We Use It?

1. **No More Typing Long Commands:** You don't have to remember `-p 3000:3000 -v ${PWD}:/app -v /app/node_modules ...` every day.
2. **Multi-Container Apps:** Run frontend, backend, and database together effortlessly.
3. **Automatic Networking:** Containers defined in the same Compose file can automatically talk to each other by name (e.g., your frontend can reach `http://api:5000` without configuring IP addresses).
4. **Team Friendly:** Commit `docker-compose.yml` to Git. Any teammate can clone the repo, run `docker compose up`, and the entire project runs on their machine immediately.

---

## How Long `docker run` Commands Turn Into Compose

Look at how everyday `docker run` flags become simple lines in YAML:

| `docker run` Flag | In `docker-compose.yml` | What It Means |
| :--- | :--- | :--- |
| `--name frontend` | `frontend:` under `services:` | Name of the container / service |
| `-p 3000:3000` | `ports: ["3000:3000"]` | Port mapping (`host:container`) |
| `-v ${PWD}:/app` | `volumes: [".:/app"]` | Bind mount for live code reload |
| `-v /app/node_modules` | `volumes: ["/app/node_modules"]` | Protect container's dependencies |
| `-d` | `docker compose up -d` | Run in the background (detached) |

---

## A Simple Example: `docker-compose.yml`

> [!NOTE]
> **Where is the `version:` field?**
> In older Docker tutorials, files started with `version: '3.8'`. In modern Docker Compose (Compose V2), the `version:` field is **obsolete and deprecated**. Docker automatically uses the latest version, so you start directly with `services:`.

Here is an example for our React/Vite frontend app:

```yaml
services:
  frontend:
    build: .
    container_name: react-frontend
    ports:
      - "3000:3000"
    volumes:
      - .:/app
      - /app/node_modules
    environment:
      - NODE_ENV=development
```

### Breaking Down the File:

- **`services:`** Lists all the containers you want to run.
- **`frontend:`** The name of this service.
- **`build: .`** Tells Docker to build the image using the `Dockerfile` in the current folder (`.`).
- **`ports:`** Maps host port `3000` to container port `3000`.
- **`volumes:`** 
  - `.:/app` links your project folder for live hot-reloading (Bind Mount).
  - `/app/node_modules` preserves container packages so `vite` isn't overwritten.
- **`environment:`** Passes environment variables into the container.

---

## Multi-Container Example (Frontend + Backend)

When your app grows to need a backend API or database, you just add another service to the same file:

```yaml
services:
  # 1. Frontend Web App
  frontend:
    build: .
    ports:
      - "3000:3000"
    volumes:
      - .:/app
      - /app/node_modules
    depends_on:
      - backend

  # 2. Backend API
  backend:
    image: node:18
    working_dir: /api
    ports:
      - "5000:4500"
    volumes:
      - ./api:/api
    command: node index.cjs
```

> [!TIP]
> **`depends_on:`** ensures `backend` starts first before `frontend` boots up.

---

## How to Use Image Tags in Compose

You can use the `image:` keyword in two different ways:

### 1. Pulling an Existing Image with a Tag (Backend)
Specify the exact image version from Docker Hub:
```yaml
backend:
  image: node:18           # Image is 'node', tag is '18'
```
- If you don't provide a tag (`image: node`), Docker defaults to `:latest`.
- You can specify exact versions like `node:18`, `node:20`, or `node:18-alpine`.

### 2. Naming and Tagging an Image You Build (Frontend)
When building a custom image with `build:`, you can also provide `image:` to give it a custom name and tag:
```yaml
frontend:
  build: .
  image: react-frontend:1.0   # ✅ Names and tags the image after building
```
When Docker builds this service, it will save it in your local `docker images` list under the name **`react-frontend:1.0`**.

---

## Important Docker Compose Commands

| Command | What It Does |
| :--- | :--- |
| `docker compose up -d` | Start all services in the background |
| `docker compose down` | Stop and remove all containers and networks |
| `docker compose down -v` | Stop containers **and** delete all volumes |
| `docker compose ps` | Check the status of all running services |
| `docker compose logs -f` | View live streaming logs from all services |
| `docker compose logs -f <service>` | View logs for one specific service (e.g. `frontend`) |
| `docker compose build` | Rebuild images after changing a `Dockerfile` |
| `docker compose restart` | Restart all running services |

---

## Quick Summary

- **`docker run`** is great for running a single, quick test container.
- **`docker compose`** is the standard way to run projects because all your ports, volumes, and services are saved in a clean file you can share with your team.
