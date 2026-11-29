# Docker Documentation

## What Is Docker?

Docker is a platform for building and running applications in containers.

A container packages an application with the dependencies it needs. This makes the application behave consistently across development, testing, and production environments.

## Benefits of Docker

- **Portability:** Run the same container on different systems.
- **Isolation:** Applications run separately and do not interfere with each other.
- **Efficiency:** Containers share the host operating system kernel and use fewer resources than virtual machines.
- **Scalability:** Run multiple container instances to handle more traffic.

## Containerization vs. Virtualization

- **Containerization**: Containers run on the same operating system kernel. They are lightweight and start quickly.

- **Virtualization**: Virtual machines run separate operating systems using a hypervisor. They are isolated but use more resources and start more slowly.

## DockerHub Vs Docker Desktop

- **DockerHub:** A cloud-based registry service for sharing Docker images. It allows users to store and distribute container images.
- **Docker Desktop:** A desktop application that provides an easy-to-use interface for managing Docker containers and images on your local machine. It includes Docker Engine, Docker CLI, Docker Compose, and Kubernetes.

## Image

[./docker-img.md](./docker-img.md)

## Container

[./docker-container.md](./docker-container.md)

## Bind Mount

[./bind-mount.md](./bind-mount.md)

## Docker Volume

[./docker-volume.md](./docker-volume.md)

## Docker Compose

[./docker-compose.md](./docker-compose.md)

## Docker Hub

[./docker-hub.md](./docker-hub.md)

## Docker With Ec2 React App

[./deploy-react-app-aws-ec2-with-docker.md](./deploy-react-app-aws-ec2-with-docker.md)

## Docker With Node.js

[./docker-with-nodejs.md](./docker-with-nodejs.md)

## Docker With Ec2 Node.js App

[./deploy-nodejs-app-aws-ec2-with-docker.md](./deploy-nodejs-app-aws-ec2-with-docker.md)

## Important Docker Commands

- `docker system prune -a`: Remove all unused images, containers, and networks.
