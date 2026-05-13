# Dockerized Ubuntu 22.04 Build Environment (Yocto-ready)

This project provides a reproducible **Ubuntu 22.04** Docker image with common **Yocto/OpenEmbedded host dependencies** preinstalled.

It includes:
- `Dockerfile` — defines the build environment image
- `docker-build-run.sh` — builds the image **only if it does not already exist**, then starts an interactive container

> This repository creates a **Docker image (build environment)**.  
> It does **not** build a Yocto output image (`.wic`, `.img`, etc.) by itself. You will use this environment later to run Yocto/BitBake.

---

## Contents

- [Requirements](#requirements)
- [Quick start](#quick-start)
- [What the script does](#what-the-script-does)
- [Useful Docker commands](#useful-docker-commands)
- [Troubleshooting](#troubleshooting)

---

## Requirements

- Docker Engine installed and running

Verify:
```bash
docker --version
docker info
```

---

## Quick start

1) Clone/download this repository and ensure these files are present:
- `Dockerfile`
- `docker-build-run.sh`

2) Make the script executable:
```bash
chmod +x docker-build-run.sh
```

3) Build (if needed) and run:
```bash
./docker-build-run.sh
```

You will be dropped into an interactive shell inside the container as the non-root user `yocto`.

To exit:
```bash
exit
```

The container is started with `--rm`, so it is removed automatically on exit.  
The **Docker image is kept** locally and reused next time.

---

## What the script does

`docker-build-run.sh` performs these actions:

1. **Checks whether the Docker image already exists** locally:
   - If it exists → **skips** the build step
   - If it does not exist → runs `docker build ...` using the `Dockerfile`

2. Runs the container interactively using the image:
   - starts `/bin/bash` (defined by `CMD` in the Dockerfile)
   - uses a fixed container name (default: `yocto-buildenv`)
   - removes the container on exit (`--rm`)

### Configuration

You can edit these variables at the top of `docker-build-run.sh`:

- `IMAGE_NAME` (default: `yocto-buildenv:ubuntu-22.04`)
- `CONTAINER_NAME` (default: `yocto-buildenv`)

---

## Useful Docker commands

List images:
```bash
docker images
```

Run the image manually (without the script):
```bash
docker run --rm -it --name yocto-buildenv yocto-buildenv:ubuntu-22.04
```

List running containers:
```bash
docker ps
```

List all containers (including stopped ones):
```bash
docker ps -a
```

Remove the image:
```bash
docker rmi yocto-buildenv:ubuntu-22.04
```

If Docker says the image is in use, remove containers that reference it:
```bash
docker rm -f yocto-buildenv
```

Then retry:
```bash
docker rmi yocto-buildenv:ubuntu-22.04
```

---

## Troubleshooting

### `permission denied` / cannot connect to the Docker daemon
- Ensure Docker is running.
- On Linux, ensure your user is allowed to run Docker (often by being in the `docker` group), or run with `sudo`.

### Container disappears after exit
This is expected. The container is started with `--rm` and is removed automatically when you exit the shell.  
The **image remains** and can be reused.

### Network issues (Yocto needs downloads later)
If you later use this container for Yocto builds, it must be able to reach the internet (DNS + HTTPS). Test inside the container:
```bash
ping -c 1 github.com
git --version
python3 --version
```

---

## License

Add a license file if you plan to publish this publicly (e.g., MIT, Apache-2.0).