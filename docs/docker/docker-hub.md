# Docker Hub

## What Is Docker Hub?

Think of **Docker Hub** as the **GitHub of Docker images**.

- Just like you use **GitHub** to store, share, and version your source code...
- You use **Docker Hub** to store, share, and version your **Docker images**.

Docker Hub is a cloud-based registry (an online library). Anyone in the world—or your production server—can download your Docker image and run your application in seconds without needing your source code or `Dockerfile`.

---

## Why Do We Use Docker Hub?

1. **Use Pre-Made Official Images:** Download ready-to-use software like `node`, `nginx`, `mongo`, `python`, or `oven/bun` with a single command.
2. **Easy Team Collaboration:** Teammates don't have to spend 15 minutes building images from scratch. They just pull the ready-made image from Docker Hub.
3. **Production Deployment:** Cloud servers (AWS, DigitalOcean, Azure, Google Cloud) pull your image directly from Docker Hub to deploy your live website.
4. **Image Versioning:** Store multiple versions of your app using tags (e.g., `my-app:1.0`, `my-app:2.0`, `my-app:latest`).

---

## Public vs. Private Repositories

- **Public Repository (Free & Default):** Anyone on the internet can search for and download (`docker pull`) your image.
- **Private Repository:** Only you and invited teammates can view and pull your image. Perfect for proprietary company code.

---

## Understanding Image Names

Notice the difference between these two:

| Image Name | Type | What It Means |
| :--- | :--- | :--- |
| `node:18` | **Official Image** | Maintained directly by the Node.js team. No username prefix needed. |
| `john/react-app:1.0` | **User Image** | Created by user `john`. Must include the Docker Hub username prefix. |

> [!IMPORTANT]
> When you push your own images to Docker Hub, you **must** prefix the image name with your **Docker Hub username**:
> `<your-dockerhub-username>/<image-name>:<tag>`

---

## How to Push an Image to Docker Hub (Step-by-Step)

### Step 1: Create an Account
Sign up for a free account at [hub.docker.com](https://hub.docker.com) if you don't have one.

### Step 2: Log in from Your Terminal
Run this command and enter your Docker Hub username and password:

```bash
docker login
```
*(You will see `Login Succeeded` once authenticated).*

### Step 3: Tag Your Image with Your Username
If you built an image named `react-app:1.0`, you must add a new tag that includes your Docker Hub username:

```bash
docker tag react-app:1.0 <your-username>/react-app:1.0
```

*Example with username `somyars`:*
```bash
docker tag react-app:1.0 somyars/react-app:1.0
```

### Step 4: Push the Image to Docker Hub
Upload the image to your Docker Hub repository:

```bash
docker push <your-username>/react-app:1.0
```

> [!TIP]
> **Build for Multiple Architectures (`docker buildx`):**
> If you are on an Apple Silicon Mac (`arm64`) building for an Intel/AMD cloud server (`amd64`), build and push in one command using `buildx`:
> ```bash
> docker buildx build --platform linux/amd64 -t <your-username>/react-app:1.0 --push .
> ```

Once uploaded, you can visit [hub.docker.com](https://hub.docker.com) and see your repository listed!

---

## How to Pull and Run an Image on Any Machine

Now, anyone (or your cloud server) can run your app without even having the source code:

```bash
# Download the image
docker pull <your-username>/react-app:1.0

# Run the container
docker run -d -p 3000:3000 <your-username>/react-app:1.0
```

---

## Important Docker Hub Commands

| Command | What It Does |
| :--- | :--- |
| `docker login` | Log in to your Docker Hub account |
| `docker logout` | Log out from Docker Hub |
| `docker tag <local-img> <username>/<img-name>:<tag>` | Tag an image so it is ready to push |
| `docker push <username>/<img-name>:<tag>` | Upload an image to Docker Hub |
| `docker pull <username>/<img-name>:<tag>` | Download an image from Docker Hub |
| `docker search <keyword>` | Search Docker Hub for public images from terminal |

---

## Quick Summary

- **GitHub:** `git commit` $\rightarrow$ `git push` (shares code).
- **Docker Hub:** `docker build` $\rightarrow$ `docker tag` $\rightarrow$ `docker push` (shares ready-to-run container images).
