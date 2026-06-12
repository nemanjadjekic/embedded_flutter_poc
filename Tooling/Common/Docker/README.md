# Using the Yocto Docker build environment

This directory provides a minimal Docker-based Ubuntu 22.04 environment for Yocto/OpenEmbedded work.

It includes:
- `yocto-development.Dockerfile` — image definition
- `build-yocto-dev-image.sh` — builds the image (skips build if the tag already exists locally)
- `run-yocto-dev-env.sh` — runs an interactive container via Docker Compose
- `docker-compose-yocto.yml` — configuration file for docker builder

## Use case
Create a reproducible build environment for Yocto projects with preconfigured settings and interactive shell.

## Prerequisites

### WSL (Windows only)
- WSL installation: https://learn.microsoft.com/windows/wsl/install

> Performance note: on WSL, clone/work from the native WSL filesystem (e.g. `~/...`), not `/mnt/c/...`.

### Docker
- Docker installation:
  - Docker Desktop (Windows/macOS): https://docs.docker.com/desktop/
  - Docker Engine (Linux): https://docs.docker.com/engine/install/
  - Docker + WSL2 (Windows): https://docs.docker.com/desktop/wsl/

### Ubuntu 24.04 and higher as a host
These versions require AppArmor namespace restrictions to be disabled. You can achieve permanent fix running following command:
```bash
sudo tee /etc/sysctl.d/60-apparmor-namespace.conf <<EOF
kernel.apparmor_restrict_unprivileged_userns=0
EOF

sudo sysctl --system
```

## Build the image
From `Tooling/Common/Docker/`:

```bash
# If needed (e.g. downloaded as zip):
chmod +x build-yocto-dev-image.sh run-yocto-dev-env.sh

./build-yocto-dev-image.sh
```

## Run the container
From `Tooling/Common/Docker`:

```bash
./run-yocto-dev-env.sh
```

The build script applies **three tags** to the same built image content (GIT_SHA, DATE, latest).
By default, the run script uses the **latest** tag for reproducibility.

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
