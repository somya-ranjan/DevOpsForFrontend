## Choose a base image with Bun installed
FROM oven/bun:latest

## Set working directory
WORKDIR /app

## Copy dependency files first for Docker caching
COPY package.json bun.lock ./

## Install dependencies
RUN bun install --frozen-lockfile

## Copy the rest of the application
COPY . .

## Expose the Vite development server port
EXPOSE 3000

## Start the Vite development server
CMD ["bun", "run", "dev", "--", "--host", "0.0.0.0", "--strictPort"]
