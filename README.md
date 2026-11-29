# DevOps Practices for Frontend Development

This repository contains examples of building, testing, and deploying a frontend application with Docker, AWS, and GitHub Actions.

## Get Started

Install [Bun](https://bun.sh/), then run these commands from the project folder:

```bash
bun install
bun run dev
```

Open the local URL shown in the terminal (usually `http://localhost:3000`).

## Topics Covered

Each topic links to its related guide (`.md`) or GitHub Actions workflow (`.yml`).

### GitHub Actions

| Topic                                 | Related guide or workflow                                                                                                                                                                                            |
| ------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Build the React app                   | [CI workflow](./.github/workflows/%2313-react-app-ci.yml)                                                                                                                                                            |
| Run tests and create a build artifact | [Test workflow](./.github/workflows/%2316-run-react-test-cases.yml)                                                                                                                                                  |
| Check code with ESLint                | [ESLint workflow](./.github/workflows/%2315-run-eslint-in-react-app.yml)                                                                                                                                             |
| Run a workflow for a pull request     | [Pull request workflow](./.github/workflows/%2314-pull-request-event.yml)                                                                                                                                            |
| Start a workflow manually             | [Manual trigger workflow](./.github/workflows/manual-trigger-workflow.yml)                                                                                                                                           |
| Run jobs only when conditions are met | [Conditional jobs](./.github/workflows/%2312-conditional-jobs.yml), [setup and conditional jobs](./.github/workflows/%2312-setup-conditional-jobs.yml)                                                               |
| Run jobs in sequence or in parallel   | [Sequential jobs](./.github/workflows/sequentially-worflow.yml), [setup and sequential jobs](./.github/workflows/setup-sequentially-worflow.yml), [parallel jobs](./.github/workflows/sequentially-parallel-job.yml) |
| Respond to workflow events            | [Event workflow](./.github/workflows/on-envent-workflow.yml), [Actions workflow](./.github/workflows/actions.yml)                                                                                                    |
| Deploy the site to Vercel             | [Vercel workflow](./.github/workflows/%2319-deploy-react-to-vercel.yml)                                                                                                                                              |
| Deploy the site to an AWS S3 bucket   | [S3 deployment workflow](./.github/workflows/%2326-deploy-website-to-AWS%20S3-with-gitHub-actions.yml), [S3 permissions guide](./docs/aws/S3.md)                                                                     |
| Deploy a static site to EC2           | [Static site workflow](./.github/workflows/%2333-ec2-static-website.yml), [static website guide](./docs/aws/StaticWebsite.md)                                                                                        |
| Deploy a React app to EC2 with Nginx  | [EC2 deployment workflow](./.github/workflows/%23%2034-deploy-react-app-to-AWSEC2-with-nginx.yml), [Nginx guide](./docs/aws/Nginx.md)                                                                                |

### AWS and EC2

| Topic                            | Related guide                                                                                                                                    |
| -------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| Create an EC2 instance           | [EC2 setup](./docs/aws/EC2.md)                                                                                                                   |
| Connect to EC2 with SSH          | [SSH key guide](./docs/aws/Local%20Terminal%20Using%20SSH%20Key%20Pair.md)                                                                       |
| Install and configure Nginx      | [Nginx guide](./docs/aws/Nginx.md)                                                                                                               |
| Host a static website on EC2             | [Static website guide](./docs/aws/StaticWebsite.md)                                                                                              |
| Run the Node.js API on EC2               | [Node.js guide](./docs/aws/Nodejs.md)                                                                                                            |
| Deploy React app with Docker on EC2      | [React with Docker on EC2](./docs/docker/deploy-react-app-aws-ec2-with-docker.md)                                                                 |
| Deploy Node.js API with Docker on EC2    | [Node.js with Docker on EC2](./docs/docker/deploy-nodejs-app-aws-ec2-with-docker.md)                                                               |
| Give GitHub Actions access to S3         | [S3 permissions guide](./docs/aws/S3.md), [S3 deployment workflow](./.github/workflows/%2326-deploy-website-to-AWS%20S3-with-gitHub-actions.yml) |

### Docker

| Topic                                    | Related guide or file                                                                 |
| ---------------------------------------- | ------------------------------------------------------------------------------------- |
| Docker basics                            | [Docker guide](./docs/docker/README.md)                                               |
| Build and use Docker images              | [Image guide](./docs/docker/docker-img.md), [Dockerfile](./dockerfile)                |
| Create and manage containers             | [Container guide](./docs/docker/docker-container.md)                                  |
| Live code reloading with Bind Mounts     | [Bind mount guide](./docs/docker/bind-mount.md)                                       |
| Persistent storage with Docker Volumes   | [Volume guide](./docs/docker/docker-volume.md)                                        |
| Multi-container orchestration with Compose | [Docker Compose guide](./docs/docker/docker-compose.md)                               |
| Store & share images on Docker Hub       | [Docker Hub guide](./docs/docker/docker-hub.md)                                       |
| Containerize Node.js backend apps        | [Docker with Node.js](./docs/docker/docker-with-nodejs.md)                             |
| Deploy React app to EC2 with Docker      | [Deploy React with Docker on EC2](./docs/docker/deploy-react-app-aws-ec2-with-docker.md) |
| Deploy Node.js API to EC2 with Docker    | [Deploy Node.js with Docker on EC2](./docs/docker/deploy-nodejs-app-aws-ec2-with-docker.md) |

## Useful Commands

```bash
bun run build  # Build the frontend
bun run lint   # Check code style
bun run test   # Run tests
```
