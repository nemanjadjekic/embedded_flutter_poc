# Using the Yocto Docker build environment

This directory provides a minimal Docker-based Ubuntu 22.04 environment for Yocto/OpenEmbedded work.

It includes:
- `yocto-development.Dockerfile` — image definition
- `build-yocto-dev-image.sh` — builds the image (skips build if the tag already exists locally)
- `run-yocto-dev-env.sh` — runs an interactive container via Docker Compose
- `docker-compose-yocto.yml` — compose config used by the run script

## Use case
Start a reproducible Ubuntu environment with common Yocto host dependencies, mount the repository into the container, and work from an interactive shell.

## Prerequisites

### WSL (Windows only)
- WSL installation: https://learn.microsoft.com/windows/wsl/install

> Performance note: on WSL, clone/work from the native WSL filesystem (e.g. `~/...`), not `/mnt/c/...`.

### Docker
- Docker installation:
  - Docker Desktop (Windows/macOS): https://docs.docker.com/desktop/
  - Docker Engine (Linux): https://docs.docker.com/engine/install/
  - Docker + WSL2 (Windows): https://docs.docker.com/desktop/wsl/

## Build the image
From `buildImg-RunCont/`:

```bash
# If needed (e.g. downloaded as zip):
chmod +x build-yocto-dev-image.sh run-yocto-dev-env.sh

./build-yocto-dev-image.sh
```

## Run the container
From `buildImg-RunCont/`:

```bash
./run-yocto-dev-env.sh
```

The build script applies **two tags** to the same built image content (Date and Git SHA).
By default, the run script uses the **git SHA** tag for reproducibility.

The repository is mounted into the container at `/workdir`.

### Override image tag (optional)
If you want to run a specific image tag:

```bash
DOCKER_IMAGE_NAME="yocto-buildenv:IMAGE_TAG" ./run-yocto-dev-env.sh
```

## Notes
- The container is started as an interactive shell.
- The container runs under the `teampoc` user.
- Host development files are bind-mounted directly into the container.

### Working directory
- The container starts in:
  - `${PWD}` (same directory as the project on the host)

### Bind mounts
- `${HOME}/.gitconfig` → `/home/teampoc/.gitconfig`
- `${HOME}/.git-credentials` → `/home/teampoc/.git-credentials`
- `${HOME}/.ssh` → `/home/teampoc/.ssh`
- `${PWD}` → `${PWD}` (project directory mounted into same path inside container)
- `${SSH_AUTH_SOCK:-/dev/null}` → `/ssh-agent`
  - Enables SSH authentication forwarding when an SSH agent is available on the host.