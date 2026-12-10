# DevOps Build: React App Deployment

Production-ready deployment of a React application using Docker, Jenkins CI/CD, Docker Hub, AWS EC2 and Uptime Kuma monitoring.

## Submission Details

| Item | Value |
|------|-------|
| GitHub repo | https://github.com/prakashraju2402/Devops-build |
| Deployed site | http://54.147.183.45 |
| Docker Hub (dev, public) | `prakashraju2402/dev` |
| Docker Hub (prod, private) | `prakashraju2402/prod` |
| Jenkins | http://54.147.183.45:8080 |
| Monitoring (Uptime Kuma) | http://54.147.183.45:3001 |

## Project Structure

```
.
├── Dockerfile          # Serves the React build with nginx (port 80)
├── docker-compose.yml  # Runs the image as devops-build-app
├── nginx.conf          # nginx configuration
├── build.sh            # Builds the Docker image
├── deploy.sh           # Pulls and deploys the image on the server
├── Jenkinsfile         # Declarative multibranch pipeline
├── .dockerignore
├── .gitignore
└── screenshots/        # Proof of each step
```

## Docker

- `Dockerfile` packages the application and serves it with nginx on port 80.
- `docker-compose.yml` runs the image as the container `devops-build-app`, mapping host port 80 to container port 80.

## Bash Scripts

- `build.sh <env> <tag>`: builds the image as `prakashraju2402/<env>:<tag>`.
- `deploy.sh <env> <tag>`: removes the old container, pulls the image and starts it with docker compose.

## Version Control

- Branches: `dev` (development) and `master` (production).
- Code is pushed to `dev` first and then merged into `master`, using the Git CLI only.
- `.gitignore` and `.dockerignore` keep unneeded files out of the repo and the image.

## Docker Hub

| Repo | Visibility | Pushed from |
|------|-----------|-------------|
| `prakashraju2402/dev` | Public | `dev` branch |
| `prakashraju2402/prod` | Private | `master` branch |

## Jenkins CI/CD

Jenkins runs on the EC2 instance as a **Multibranch Pipeline** job named `devops-build`, connected to this GitHub repository. The repository is scanned every minute, so a push to `dev` or `master` starts a build automatically.

Pipeline stages (`Jenkinsfile`):

1. **Build**: runs `build.sh` and tags the image `latest`.
2. **Push**: logs in to Docker Hub with Jenkins credentials and pushes the image.
3. **Deploy**: runs `deploy.sh` to start the new container on the server.

Branch logic:

- Push to `dev` builds and pushes to `prakashraju2402/dev`.
- Merge to `master` builds and pushes to `prakashraju2402/prod`.

## AWS EC2

- Ubuntu instance running Docker, Jenkins and Uptime Kuma.
- Security group:
  - Port 80: open to everyone (application)
  - Port 22: restricted to my IP (SSH)
  - Port 8080: Jenkins
  - Port 3001: Uptime Kuma (restricted to my IP)

## Monitoring

Uptime Kuma (open source) runs in Docker on port 3001 and checks `http://54.147.183.45` every 60 seconds. An email notification is sent **only when the application goes down**. The alert was tested by stopping the container.

## Screenshots

### Jenkins
![Jenkins login](screenshots/jenkins-login.png)
![Jenkins configuration](screenshots/jenkins-config.png)
![Jenkins dev build console](screenshots/jenkins-dev-console.png)
![Jenkins master build console](screenshots/jenkins-master-console.png)

### AWS
![EC2 console](screenshots/ec2-console.png)
![Security group](screenshots/security-group.png)

### Docker Hub
![Dev repo tags](screenshots/dockerhub-dev-tags.png)
![Prod repo tags](screenshots/dockerhub-prod-tags.png)

### Deployed Site
![Deployed site](screenshots/deployed-site.png)

### Monitoring
![Monitor up](screenshots/monitor-up.png)
![Monitor down](screenshots/monitor-down.png)
![Down alert email](screenshots/monitor-email.png)
