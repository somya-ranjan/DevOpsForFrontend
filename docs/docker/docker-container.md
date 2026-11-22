# Docker Containers Documentation

## What Is a Docker Container?

- A running instance of an image.
- Containers are isolated from each other and the host system.

A Docker image is like a program file. A Docker container is like a running program.

## Container Lifecycle

- **Create:** Create a container from an image using `docker create`.
- **Start:** Start the container using `docker start`.
- **Stop:** Stop the container using `docker stop`.
- **Pause:** Temporarily suspend processes using `docker pause`.
- **Unpause:** Resume processes using `docker unpause`.

## Important Commands For Docker Containers

- `docker ps`: List running containers.
- `docker ps -a`: List all containers (running and stopped).
- `docker create <container-name>`: Create a new container from an image.
- `docker start <container-name>`: Start a stopped existing container.
- `docker stop <container-name>`: Stop a running existing container.
- `docker pause <container-name>`: Pause a running existing container.
- `docker unpause <container-name>`: Unpause a paused existing container.
- `docker run <container-name>`: Create and start a new container from an image.
- `docker run -d --name <container-name> -p <port> <image>`: Run a container in detached mode with a specific name and port mapping.
- `docker rm <container-name>`: Remove a container.
- `docker inspect <container-name>`: Get detailed information about a container.
- `docker stats <container-name>`: Display resource usage statistics for a container.
- `docker top <container-name>`: Display running processes in a container.
- `docker port <container-name>`: Display port mappings for a container.
- `docker logs <container-name>`: View logs from a container.
