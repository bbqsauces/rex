# Docker:
Our Docker implementation streamlines the development/deployment process by using a multi-stage build that compiles the frontend and backend into images in one container. This approach simplifies deployment and ensures that the final image is optimized for production. Updates to the codebase also immediately reflect on REX and in the container. Upon running, the machine's default web browser opens to the local instance of REX, and clicking the -> Local: link in the terminal manually opens the browser to the local instance of REX.

## To build and run: `docker compose up --build`
* Or use start scripts in /scripts 

![Screenshot 2026-12-08 163747.png](../../../OneDrive/Pictures/Screenshots%201/Screenshot%202026-12-08%20163747.png)
![Screenshot 2026-12-08 163830.png](../../../OneDrive/Pictures/Screenshots%201/Screenshot%202026-12-08%20163830.png)

## Stages of the Docker build:
**Stage 1:** Build frontend with Node/Vite

**Stage 2:** Python FastAPI backend

**Stage 3:** Install build dependencies for numpy

**Stage 4:** Create non-privileged user

**Stage 5:** Install Python dependencies

**Stage 6:** Copy backend code

### References
* [Getting Started with Docker](https://docs.docker.com/learn/paths/get-started-with-docker-containers/)
* [Docker Application Development Guide](https://docs.docker.com/c/dev/)
* [Docker's Python guide](https://docs.docker.com/language/python/)
* [Docker's getting started guide](https://docs.docker.com/get-started/)