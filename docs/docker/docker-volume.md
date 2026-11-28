# Docker Volumes

## What Is a Docker Volume?

Think of a Docker container like a **rental car**. 

When you delete a container, anything you created inside it disappears forever—just like anything you leave behind when returning a rental car.

A **Docker Volume** is like plugging an **external hard drive (USB stick)** into the container:
- It safely stores your data outside the container.
- When the container stops or is deleted, **your data is NOT lost**.
- You can plug that same "external hard drive" into a brand-new container, and all your files/database records are still there.

---

## Why Do We Use Volumes?

1. **Data Persistence:** Save data permanently (e.g., database records, user uploads, logs).
2. **Sharing Data:** Multiple containers can read and write to the same volume at the same time.
3. **Managed by Docker:** You don't have to worry about where the files live on your computer—Docker handles all file permissions and storage for you safely.

---

## Docker Volume vs. Bind Mount

| Feature | Docker Volume | Bind Mount |
| :--- | :--- | :--- |
| **Analogy** | External hard drive managed by Docker | Sharing a folder directly from your desktop |
| **Where it lives** | Docker's own private storage area | Any folder you choose on your computer |
| **Best used for** | Databases, permanent data, production | Live code editing & hot reloading in development |
| **File Management** | Docker takes care of everything | You manage the files and folders manually |

---

## How Docker Reads the `-v` Flag

Docker uses the same `-v` flag for Bind Mounts, Named Volumes, and Anonymous Volumes. It determines what to do based on what you put on the left side of the colon (`:`):

| Format | Example | What Docker Does |
| :--- | :--- | :--- |
| **Path on Left** | `-v ${PWD}:/app` | **Bind Mount** (links a folder from your computer) |
| **Name on Left** | `-v my-storage:/app` | **Named Volume** (creates Docker-managed safe storage) |
| **No Colon** | `-v /app/node_modules` | **Anonymous Volume** (protects an internal container folder) |

---

## Types of Volumes

### 1. Named Volume (Most Common)
You give it a name (e.g., `my-database-data`). It is easy to find, reuse, and backup.

```bash
docker run -d --name my-db -v my-database-data:/var/lib/mysql mysql:latest
```

### 2. Anonymous Volume
It has no custom name. Docker gives it a long random ID. 
Usually used to protect folders (like `node_modules` in our Vite frontend app):

```bash
docker run -d -v /app/node_modules react-app:1.0
```

---

## How to Use a Named Volume

### Step 1: Create a Volume (Optional)
You can create one manually:
```bash
docker volume create my-data
```
*(Docker will also create it automatically if it doesn't already exist when you run a container).*

### Step 2: Attach the Volume to a Container
Run your container with the `-v` flag:

```bash
docker run -d --name <container-name> -v <volume-name>:<container-folder> <image-name>
```

**Real Example (MongoDB Database):**
```bash
docker run -d --name my-mongo -p 27017:27017 -v mongo-storage:/data/db mongo:latest
```

Even if you delete `my-mongo` with `docker rm -f my-mongo`, the `mongo-storage` volume remains completely intact. Start a new container with the same volume, and all database records are back!

---

## Important Docker Volume Commands

| Command | What It Does |
| :--- | :--- |
| `docker volume create <name>` | Create a new named volume |
| `docker volume ls` | List all volumes on your machine |
| `docker volume inspect <name>` | View details (e.g., where Docker stores it) |
| `docker volume rm <name>` | Delete a specific volume (container must be removed first) |
| `docker volume prune` | Delete all unused volumes (frees up disk space) |

---

## Quick Summary

- **Without a volume:** Delete container → All data is deleted (gone forever).
- **With a volume:** Delete container → Data stays safe on your machine and can be reused.
