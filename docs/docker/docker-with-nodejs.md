# Docker with Node.js

## Why Run Node.js in Docker?

- **No Node Version Conflicts:** Developer A has Node 16, Developer B has Node 22, and the server runs Node 18. Docker eliminates this—everyone runs the exact same Node.js runtime and OS.
- **Isolates Dependencies:** Global packages and local libraries live inside the container, keeping your computer clean.
- **Easy Deployment:** Package your backend code into an image once and run it on AWS, GCP, or any server without installing Node or npm on the host.

---

## 1. Choosing the Right Node.js Base Image

When picking an official image from Docker Hub (`FROM node:...`), you usually have 3 choices:

| Image Variant | Approximate Size | Best Used For |
| :--- | :--- | :--- |
| **`node:20`** (Default) | ~1 GB | Large apps needing system build tools (Python, C++ compilers, `gcc`). |
| **`node:20-slim`** | ~200 MB | Minimal Debian image without extra build utilities. |
| **`node:20-alpine`** | ~170 MB | **Recommended for most APIs.** Super lightweight, fast to download, highly secure. |

---

## 2. The Standard Node.js `Dockerfile`

Create a file named `Dockerfile` in your Node.js project:

```dockerfile
# 1. Use lightweight Node.js Linux image
FROM node:20-alpine

# 2. Set working directory inside container
WORKDIR /app

# 3. Copy package files first (for Docker layer caching)
COPY package*.json ./

# 4. Install production dependencies
RUN npm ci --omit=dev

# 5. Copy the rest of the application code
COPY . .

# 6. Run as non-root user for security
USER node

# 7. Document the port the app listens on
EXPOSE 4500

# 8. Start the application
CMD ["node", "index.cjs"]
```

---

## 3. Why `COPY package*.json` Comes First (Docker Caching Trick)

Notice steps 3 and 4 in the Dockerfile:

```dockerfile
COPY package*.json ./
RUN npm ci --omit=dev
COPY . .
```

Docker builds images in **cached layers**:
- If you copy everything (`COPY . .`) first, any tiny change to a `.js` file will force Docker to re-run `npm install`, taking several minutes.
- By copying `package.json` first, Docker **reuses the cached `node_modules` layer**. As long as `package.json` didn't change, your image builds in **seconds**!

---

## 4. The Essential `.dockerignore` File

Always create a `.dockerignore` file next to your `Dockerfile`:

```text
node_modules
npm-debug.log
.git
.env
dist
```

### Why is this critical?
1. **`node_modules`:** Your computer's local dependencies might be compiled for Windows or macOS. Copying them into a Linux container causes crashes. Let the container install its own Linux dependencies.
2. **`.env`:** Never bake database passwords or secret API keys into an image that might be shared publicly.

---

## 5. Security Best Practice: Don't Run as `root`

By default, Docker containers run commands as the superuser (`root`). If your Node server gets hacked, the attacker has root privileges inside the container.

Official Node images include a pre-created non-root user named **`node`**:

```dockerfile
# Switch away from root
USER node
```

Always put `USER node` right before your `CMD` instruction.

---

## 6. How to Build and Run Your Node App

### Build the Image:
```bash
docker build -t node-api:1.0 .
```

### Run the Container in the Background:
```bash
docker run -d --name my-api -p 5000:4500 node-api:1.0
```

- **`5000` (Left):** Your computer's browser / Postman port: `http://localhost:5000/`.
- **`4500` (Right):** The internal port your Node server listens on (`server.listen(4500)`).

Check live logs:
```bash
docker logs -f my-api
```

---

## 7. Passing Environment Variables

Never hardcode secrets inside your `Dockerfile`. Pass them when starting the container:

### Option A: Inline `-e` Flag
```bash
docker run -d -p 5000:4500 -e PORT=4500 -e NODE_ENV=production node-api:1.0
```

### Option B: Using an `.env` File
```bash
docker run -d -p 5000:4500 --env-file .env node-api:1.0
```

---

## 8. Live Development with Hot Reloading (Bind Mount)

If you are developing locally and want the container to restart when you edit code:

```bash
docker run -d \
  --name node-dev \
  -p 5000:4500 \
  -v ${PWD}:/app \
  -v /app/node_modules \
  node-api:1.0
```

- `-v ${PWD}:/app` shares your local code into the container.
- `-v /app/node_modules` prevents your host's local folder from overwriting the container's installed packages.

---

## 9. Graceful Shutdown (`CMD ["node", ...]` vs `CMD ["npm", ...]`)

Always use the **exec form** with `node`:

```dockerfile
# ✅ GOOD: Forwards SIGTERM / SIGINT signals properly
CMD ["node", "index.cjs"]

# ❌ AVOID: npm does not forward termination signals to child processes
CMD ["npm", "start"]
```

When you stop a container (`docker stop`), Docker sends a `SIGTERM` signal. Using `["node", "index.cjs"]` ensures your server stops cleanly, closes open database connections, and finishes in-flight HTTP requests.

---

## Quick Cheatsheet

| Command | What It Does |
| :--- | :--- |
| `docker build -t <name>:<tag> .` | Build the Node.js Docker image |
| `docker run -d -p <host>:<container> <name>:<tag>` | Run the Node container in detached mode |
| `docker run --env-file .env ...` | Run container with environment variables |
| `docker logs -f <container-name>` | Stream live console logs from the Node app |
| `docker exec -it <container-name> sh` | Open an interactive terminal inside the running container |
