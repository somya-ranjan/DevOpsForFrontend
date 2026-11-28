# Docker Bind Mounts

## What Is a Bind Mount?

Think of a **bind mount** as a live shared folder between your computer (the host) and your Docker container.

Normally, when you build a Docker image, your code is copied inside it. If you change a line of code on your computer, the container does not see that change unless you rebuild the entire image.

With a **bind mount**:

- A folder on your computer is linked directly to a folder inside the container.
- When you edit and save a file in VS Code on your computer, the container sees the change immediately.
- There is **no need to rebuild the image** every time you make changes.

---

## Why Do We Use It?

- **Hot Reloading / Live Development:** Write code on your computer, and your React/Vite development server inside the container updates instantly in your browser.
- **Convenience:** You can use your favorite code editor and tools on your machine while the app runs inside Docker.

---

## How to Use It

Run your container with the `-v` flag:

### 1. General Command

```bash
docker run -d --name <container-name> -p 3000:3000 -v ${PWD}:/app <image-name>:<tag>
```

### 2. For Vite / Node.js Applications (Recommended)

```bash
docker run -d --name <container-name> -p 3000:3000 -v ${PWD}:/app -v /app/node_modules <image-name>:<tag>
```

---

### What Does `-v ${PWD}:/app` Mean?

It has two sides separated by a colon (`:`):

| Side                          | Example  | Meaning                                        |
| :---------------------------- | :------- | :--------------------------------------------- |
| **Left side** (Your computer) | `${PWD}` | "Current folder on my computer"                |
| **Right side** (Container)    | `/app`   | "Folder inside the container where code lives" |

Whenever anything changes in `${PWD}` on your computer, `/app` in the container updates at the same moment.

> [!TIP]
> **How Docker knows this is a Bind Mount:**
> Because the left side starts with a **folder path** (`${PWD}` or `C:\...` or `/Users/...`), Docker treats it as a Bind Mount. If you gave it a plain name like `my-storage:/app`, Docker would create a Named Volume instead.

---

## Why Does Vite Need `-v /app/node_modules`?

When you mount your entire project folder (`${PWD}:/app`), your computer's local folder overwrites everything in `/app` inside the container—including `/app/node_modules`.

If your host machine doesn't have the Linux dependencies installed inside `node_modules`, you will get errors like:

```text
vite: command not found
```

Adding the second volume flag:

```bash
-v /app/node_modules
```

tells Docker: _"Keep the container's own installed `node_modules` separate. Do not overwrite it with the host's folder."_

---

## Important for Windows Users: Vite Polling

On Windows, file system changes do not always pass through Docker automatically. To ensure hot reload works reliably when you save a file, make sure `watch.usePolling` is enabled in `vite.config.js`:

```javascript
export default defineConfig({
  server: {
    port: 3000,
    watch: {
      usePolling: true,
    },
  },
});
```

---

## Quick Summary

- **Without bind mount:** Edit code → stop container → rebuild image → run container again (slow).
- **With bind mount:** Edit code → save → container updates immediately (fast).
