# Docker Images

## What Is a Docker Image?

A Docker image is a read-only template used to create containers.

- A read-only template that contains application code, dependencies, and configuration.
- A `Dockerfile` contains instructions for building a Docker image.
- Images can be shared via DockerHub or other registries.
- Images not immutable; they can be versioned and updated.

An image contains:

- Application code
- Required libraries and dependencies
- Configuration files
- Instructions for starting the application

Docker images are stored in registries such as Docker Hub. They can have names and tags, for example `node:18` or `my-app:1.0`.

## How to Create an Image

1. Create a file named `Dockerfile`.
2. Write instructions for building the application in the Dockerfile.
3. Run `docker build` to create the image.
4. Optionally, push the image to a registry.

Example:

```bash
docker build -t my-app:1.0 .
docker push my-app:1.0
```

- `-t` gives the image a name and tag.
- `.` tells Docker to use the current directory as the build context.

## How to Use an Image

```bash
docker images             # List local images
docker run my-app:1.0     # Create and start a container
docker inspect my-app:1.0 # View image details
docker stop <container>   # Stop a container
docker rmi my-app:1.0     # Remove an image
```

## Images for Different Environments

- **Development:** Includes tools used while writing and testing code.
- **Testing:** Includes test frameworks, test data, and required services.
- **Production:** Contains only what is needed to run the application safely and efficiently.

## React Application Example

This example uses two stages:

1. Build the React application with Node.js.
2. Serve the built files with Nginx.

```Dockerfile
FROM node:18 AS build
WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .
RUN npm run build

FROM nginx:alpine
COPY --from=build /app/dist /usr/share/nginx/html
```

A typical Vite project places the production files in the `dist` directory. Use `build` instead if the project uses Create React App.

Build and run the image:

```bash
docker build -t react-app:1.0 .
docker run --rm -p 8080:80 react-app:1.0
```

Open `http://localhost:8080` in a browser.

## Node.js Application Example

```Dockerfile
FROM node:18
WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY . .

EXPOSE 3000
CMD ["node", "index.js"]
```

Build and run the image:

```bash
docker build -t node-app:1.0 .
docker run --rm -p 3000:3000 node-app:1.0
```

## Important Commands For Docker Images

- `docker image build -t <image-name>:<tag> <dockerfile path>`: Build an image from a Dockerfile.
- `docker images ls`: List all local images.
- `docker image inspect <image-name>`: View detailed information about an image.
- `docker image rm <image-name>`: Remove an image from the local system.
- `docker image pull <image-name>:<tag>`: Download an image from a registry.
- `docker image push <user_name>/<image-name>:<tag>`: Upload an image to a registry.
- `docker image tag <image-name> <new-tag>`: Add a new tag to an image
