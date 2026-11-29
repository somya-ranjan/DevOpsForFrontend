# Deploying a React App on AWS EC2 with Docker

## The Big Picture (How It Works)

Deploying with Docker on AWS EC2 follows a simple 3-step workflow:

```text
[ Your Computer ]              [ Docker Hub ]                [ AWS EC2 Server ]
  1. Build Image   =======>   2. Store Image   =======>   3. Pull & Run Container
  (docker build)              (docker push)                 (docker run)
```

1. **Your Computer:** Build your React app into a Docker image and push it to Docker Hub.
2. **AWS EC2:** Launch a virtual computer in the cloud and install Docker on it.
3. **Deploy:** Pull your image from Docker Hub onto the EC2 server and run it. Anyone with your EC2 public IP can now access your website!

---

## Prerequisites

- An [AWS Account](https://aws.amazon.com/) (Free Tier is fine).
- A [Docker Hub Account](https://hub.docker.com/).
- Your React project ready with a `Dockerfile`.

---

## Step 1: Build & Push Image to Docker Hub (Local Machine)

From your local project terminal:

```bash
# 1. Log in to Docker Hub
docker login

# 2. Standard Build & Push
docker build -t <your-dockerhub-username>/react-app:1.0 .
docker push <your-dockerhub-username>/react-app:1.0
```

### ⚠️ Important: Platform-Based Builds with `docker buildx`

If you build your image on an **Apple Silicon Mac (M1/M2/M3)** or an ARM computer, Docker builds an **`arm64`** image by default. 

Most EC2 instances (like `t2.micro` or `t3.micro`) use **Intel/AMD (`x86_64` / `linux/amd64`)** CPUs. If you run an `arm64` image on an `amd64` EC2 server, the container will crash immediately with this error:
> `exec /bin/sh: exec format error`

To avoid this, use **`docker buildx`** to build specifically for the EC2 target platform:

```bash
# Build for standard x86_64/amd64 EC2 instances and push directly:
docker buildx build --platform linux/amd64 -t <your-dockerhub-username>/react-app:1.0 --push .
```

> [!TIP]
> **Multi-Platform Support:** You can also build for both architectures at the same time:
> ```bash
> docker buildx build --platform linux/amd64,linux/arm64 -t <your-dockerhub-username>/react-app:1.0 --push .
> ```
> Adding `--push` builds and uploads the images directly to Docker Hub in one step.

---

## Step 2: Launch an AWS EC2 Instance

1. Log in to the **AWS Management Console** and go to **EC2**.
2. Click **Launch Instance**.
3. Configure the instance:
   - **Name:** `react-frontend-server`
   - **OS (AMI):** Select **Amazon Linux 2023 AMI** (Free tier eligible).
   - **Instance Type:** `t2.micro` (or `t3.micro` - Free tier).
   - **Key Pair:** Click **Create new key pair**, name it (e.g. `my-ec2-key`), choose `.pem`, and download it to your computer.
4. **Network Settings (Firewall / Security Group):**
   This is the most important setting. Check these boxes to allow traffic:
   - ✅ **Allow SSH traffic from:** Anywhere (`0.0.0.0/0`) — *To connect to server terminal.*
   - ✅ **Allow HTTP traffic from the internet:** (`0.0.0.0/0`) — *To let visitors open port 80.*
   - *(Optional)* Add a **Custom TCP Rule** for Port `3000` if you plan to expose port 3000 directly.
5. Click **Launch Instance**.

---

## Step 3: Connect to Your EC2 Server via SSH

Open your terminal on your computer (PowerShell, Git Bash, or Terminal), navigate to the folder where you saved `my-ec2-key.pem`, and connect:

```bash
# If on macOS / Linux, set key permissions first:
chmod 400 my-ec2-key.pem

# Connect to Amazon Linux EC2 (default username is ec2-user)
ssh -i "my-ec2-key.pem" ec2-user@<YOUR-EC2-PUBLIC-IP>
```

When asked `Are you sure you want to continue connecting?`, type `yes` and hit Enter.

---

## Step 4: Install Docker on Amazon Linux (using `dnf`)

Once connected to your Amazon Linux server as `ec2-user`, run these commands:

```bash
# 1. Update system packages
sudo dnf update -y

# 2. Install Docker using dnf
sudo dnf install -y docker

# 3. Start and enable Docker service
sudo systemctl start docker
sudo systemctl enable docker

# 4. Allow 'ec2-user' to run docker commands without 'sudo'
sudo usermod -aG docker ec2-user

# 5. Apply the new group permission immediately
newgrp docker
```

Verify that Docker works:
```bash
docker --version
```

<details>
<summary><b>Using Ubuntu instead of Amazon Linux? Click here</b></summary>

```bash
sudo apt update -y
sudo apt install -y docker.io
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker ubuntu
newgrp docker
```
</details>

---

## Step 5: Pull and Run Your Container

Now run your React container on the server:

```bash
docker run -d --name react-app -p 80:3000 <your-dockerhub-username>/react-app:1.0
```

### Why `-p 80:3000`?
- **`80` (Left side):** Port 80 is the default HTTP port for web browsers. Users will NOT have to type a port number in the URL!
- **`3000` (Right side):** The internal port where your React Vite app listens inside the container.

Check that the container is running:
```bash
docker ps
```

---

## Step 6: View Your Live App in the Browser

1. Go to the AWS Console $\rightarrow$ EC2 Instances.
2. Copy your **Public IPv4 address** (e.g., `54.210.120.45`).
3. Open your browser and visit:
   ```text
   http://<YOUR-EC2-PUBLIC-IP>
   ```

> [!WARNING]
> Web browsers often try to use `https://` by default. Since we haven't configured an SSL certificate yet, make sure your URL begins with plain **`http://`** and NOT `https://`.

---

## How to Deploy Code Updates in the Future

When you make changes to your React app in the future, follow this quick deployment routine:

### On your computer:
```bash
docker build -t <your-dockerhub-username>/react-app:2.0 .
docker push <your-dockerhub-username>/react-app:2.0
```

### On your EC2 server:
```bash
# Stop and remove the old container
docker rm -f react-app

# Pull and start the new version
docker run -d --name react-app -p 80:3000 <your-dockerhub-username>/react-app:2.0
```

---

## Common Troubleshooting

| Issue | Cause & Fix |
| :--- | :--- |
| **Site won't load / Times out** | Check your EC2 **Security Group**. Make sure an Inbound Rule exists for **HTTP (Port 80)** with Source `0.0.0.0/0`. |
| **Browser says "Connection Not Secure"** | You are visiting `https://`. Change the URL to `http://`. |
| **`exec /bin/sh: exec format error`** | CPU architecture mismatch (e.g. built on an M1/M2 Mac ARM chip). Rebuild with `docker buildx build --platform linux/amd64`. |
| **Permission denied (publickey)** | Make sure you are using the correct `.pem` file and connecting as `ec2-user@<ip>` (for Amazon Linux) or `ubuntu@<ip>` (for Ubuntu). |
| **Public IP changes after restart** | When you stop and start an EC2 instance, AWS assigns a new IP. To keep a permanent IP, assign an **Elastic IP** in the AWS console. |
