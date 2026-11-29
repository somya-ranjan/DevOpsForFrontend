# Deploy Node.js App on AWS EC2 with Docker

## The Big Picture (How It Works)

Deploying a Node.js backend API on AWS EC2 with Docker follows a clear, simple path:

```text
[ Your Laptop ]                 [ Docker Hub ]                 [ AWS EC2 Server ]
  1. Build with Buildx  =======>  2. Store Image  =======>  3. Pull & Run API Container
  (docker buildx)                 (docker push)                (--restart unless-stopped)
```

1. **Local Machine:** Package your Node.js application into a Docker image built for `linux/amd64` and push it to Docker Hub.
2. **AWS EC2:** Launch an Amazon Linux 2023 virtual server and install Docker with `dnf`.
3. **Deploy:** Pull your image onto EC2, run it with automatic restarts, and your API is live for clients, mobile apps, or frontend websites!

---

## Prerequisites

- An [AWS Account](https://aws.amazon.com/) (Free Tier eligible).
- A [Docker Hub Account](https://hub.docker.com/).
- Your Node.js API code with a `Dockerfile` and `.dockerignore`.

---

## Step 1: Build & Push Image to Docker Hub

First, log in to Docker Hub from your terminal:
```bash
docker login
```

Choose one of the two ways to build and push your image:

### Option A: Direct Build & Push in One Command (Recommended)

Using **`docker buildx`** with the **`--push`** flag builds the image specifically for the EC2 server (`linux/amd64`) and pushes it **directly to Docker Hub** in one single step (no separate `docker push` needed):

```bash
docker buildx build --platform linux/amd64 -t <your-dockerhub-username>/node-api:1.0 --push .
```

> [!IMPORTANT]
> **Why `buildx --platform linux/amd64`?**
> If you develop on an **Apple Silicon Mac (M1/M2/M3)**, your laptop creates `arm64` images. Standard AWS EC2 instances (`t2.micro` or `t3.micro`) use **Intel/AMD (`amd64`)** processors. 
> Using `buildx` ensures your image runs smoothly on EC2 without the dreaded `exec format error`.

---

### Option B: The Traditional 2-Step Build & Push

If you prefer building locally first to test on your machine before pushing to Docker Hub:

```bash
# 1. Build locally on your machine
docker build -t <your-dockerhub-username>/node-api:1.0 .

# 2. Push the built image to Docker Hub
docker push <your-dockerhub-username>/node-api:1.0
```

---

### Option C: Automated Builds Directly on Docker Hub (Cloud Build)

You can also let Docker Hub build your images automatically in the cloud without using your local CPU:
1. Go to [hub.docker.com](https://hub.docker.com) $\rightarrow$ **Account Settings** $\rightarrow$ **Linked Accounts** $\rightarrow$ Connect your **GitHub** account.
2. In your Docker Hub repository, go to the **Builds** tab and link your GitHub repo.
3. Every time you run `git push origin main`, Docker Hub automatically builds your image on its cloud servers!

---

## Step 2: Launch an AWS EC2 Instance

1. Open the **AWS Console** $\rightarrow$ Navigate to **EC2** $\rightarrow$ Click **Launch Instance**.
2. Configure your server:
   - **Name:** `node-backend-api`
   - **OS (AMI):** Select **Amazon Linux 2023 AMI** (Free tier eligible).
   - **Instance Type:** `t2.micro` (or `t3.micro`).
   - **Key Pair:** Create a new key pair or select an existing one (e.g., `my-ec2-key.pem`).
3. **Security Group (Firewall Rules):**
   Under Network Settings, configure these **Inbound Rules**:
   - ✅ **SSH (Port 22):** Source: Anywhere (`0.0.0.0/0`) — *To connect to your server terminal.*
   - ✅ **HTTP (Port 80):** Source: Anywhere (`0.0.0.0/0`) — *If you map your API to port 80.*
   - ✅ **Custom TCP (e.g., Port 5000):** Source: Anywhere (`0.0.0.0/0`) — *If you want clients to access port 5000 directly.*
4. Click **Launch Instance**.

---

## Step 3: Connect to EC2 via SSH

Open your terminal on your computer, navigate to the folder with your `.pem` key, and connect:

```bash
# If on macOS / Linux, secure the key permissions:
chmod 400 my-ec2-key.pem

# Connect to Amazon Linux as 'ec2-user'
ssh -i "my-ec2-key.pem" ec2-user@<YOUR-EC2-PUBLIC-IP>
```

Type `yes` when prompted to verify the connection.

---

## Step 4: Install Docker on Amazon Linux (using `dnf`)

Run these commands inside your EC2 terminal:

```bash
# 1. Update installed packages
sudo dnf update -y

# 2. Install Docker
sudo dnf install -y docker

# 3. Start and enable Docker so it runs automatically on server reboots
sudo systemctl start docker
sudo systemctl enable docker

# 4. Allow 'ec2-user' to run Docker without typing 'sudo' every time
sudo usermod -aG docker ec2-user

# 5. Apply the group permissions immediately
newgrp docker
```

Verify that Docker is ready:
```bash
docker --version
```

---

## Step 5: Pull and Run Your Node.js Container

Run your API container on the server:

```bash
docker run -d \
  --name node-api \
  --restart unless-stopped \
  -p 5000:4500 \
  -e NODE_ENV=production \
  <your-dockerhub-username>/node-api:1.0
```

### Breaking Down the Flags:

| Flag | Meaning |
| :--- | :--- |
| `-d` | Runs the container in the background (detached mode). |
| `--name node-api` | Gives the container a clean, memorable name. |
| `--restart unless-stopped` | **Production essential:** If your Node server crashes or the EC2 instance restarts, Docker will automatically reboot your container! |
| `-p 5000:4500` | Maps host port `5000` to internal Node port `4500`. *(Or use `-p 80:4500` to serve directly on standard HTTP).* |
| `-e NODE_ENV=production` | Sets production mode for Node.js. |

---

## Step 6: Test Your Live API

### 1. Test from the EC2 Terminal:
```bash
curl http://localhost:5000/users
```

### 2. Test in Your Browser or Postman:
Open your browser and navigate to:
```text
http://<YOUR-EC2-PUBLIC-IP>:5000/users
```
*(Replace `<YOUR-EC2-PUBLIC-IP>` with the public IPv4 address shown in your AWS EC2 dashboard).*

You should see your JSON response immediately!

---

## How to Manage Your Running API

- **View Live Logs:**
  ```bash
  docker logs -f node-api
  ```
- **Check CPU and Memory Usage:**
  ```bash
  docker stats node-api
  ```
- **Restart the Server:**
  ```bash
  docker restart node-api
  ```
- **Stop the Server:**
  ```bash
  docker stop node-api
  ```

---

## How to Deploy Code Updates in the Future

When you update your Node.js code, deploy the new version with zero hassle:

### On your computer:
```bash
docker buildx build --platform linux/amd64 -t <your-dockerhub-username>/node-api:2.0 --push .
```

### On your EC2 server:
```bash
# 1. Stop and remove the old container
docker rm -f node-api

# 2. Run the new version
docker run -d \
  --name node-api \
  --restart unless-stopped \
  -p 5000:4500 \
  -e NODE_ENV=production \
  <your-dockerhub-username>/node-api:2.0
```

---

## Common Troubleshooting

| Problem | Cause & Fix |
| :--- | :--- |
| **Browser cannot connect (Timeout)** | Make sure your EC2 **Security Group** allows inbound traffic on the port you mapped (e.g. Port `5000` or `80`) from `0.0.0.0/0`. |
| **`exec /bin/sh: exec format error`** | Image was built for ARM (e.g. M1/M2/M3 Mac). Rebuild with `docker buildx build --platform linux/amd64 --push .` |
| **Browser shows "Site can't be reached"** | Ensure you are typing `http://` and **not** `https://` (since SSL/TLS is not configured yet). |
| **Container stops immediately after starting** | Run `docker logs node-api` to inspect crash errors (e.g., missing environment variables, port conflicts, or syntax bugs). |
| **Public IP changes after stopping EC2** | Allocate and associate an **Elastic IP** in AWS EC2 Console to keep your IP address static. |
