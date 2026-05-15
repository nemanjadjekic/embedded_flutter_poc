# WSL 2 Setup for Docker Environment (Windows)

This guide covers the project-specific considerations for running the Docker build environment on **Windows using WSL 2 with Ubuntu 22.04**.

For general Docker and WSL 2 installation steps, refer to the [official Docker documentation](https://docs.docker.com/desktop/wsl/) and [official WSL documentation](https://learn.microsoft.com/en-us/windows/wsl/).

## Table of Contents

- [Prerequisites](#prerequisites)
- [Key Performance Notes](#key-performance-notes)
- [Verify Setup](#verify-setup)
- [Project-Specific Configuration](#project-specific-configuration)
- [Troubleshooting](#troubleshooting)

## Prerequisites

- Windows 10 (Build 18917+) or Windows 11
- **WSL 2** installed with **Ubuntu 22.04**
- **Docker Desktop** installed with **WSL 2 engine** enabled
- Docker Desktop configured to use Ubuntu 22.04 WSL distribution

If you need installation instructions, see:
- [WSL 2 Installation](https://learn.microsoft.com/en-us/windows/wsl/install)
- [Docker Desktop for Windows](https://docs.docker.com/desktop/install/windows-install/)

## Key Performance Notes

### ⚡ Use native WSL filesystem, not `/mnt/c/`

**Always clone and work with this repository in your native WSL home directory (`~`), not in `/mnt/c/` (Windows mount).**

- **WSL native filesystem (`~`):** ~50x faster for I/O-heavy operations
- **Windows mounted drive (`/mnt/c/`):** Much slower due to WSL-Windows bridge overhead

Yocto builds involve thousands of file operations — the performance difference is **dramatic**.

```bash
# ✅ GOOD — Fast
cd ~
git clone --branch draft-devops https://github.com/nemanjadjekic/embedded_flutter_poc.git

# ❌ AVOID — Slow
cd /mnt/c/Users/YourName/Desktop
git clone --branch draft-devops https://github.com/nemanjadjekic/embedded_flutter_poc.git
```

### Accessing from Windows

Even though the repo is in WSL, you can access it from Windows File Explorer:
1. Open File Explorer
2. Type in the address bar: `\\wsl$\Ubuntu-22.04\home\<your-username>`
3. Navigate to your cloned repository

## Verify Setup

Test that Docker and WSL 2 are working correctly:

```bash
docker --version
docker run hello-world
```

If both commands succeed, you are ready to proceed.

## Project-Specific Configuration

### Clone the repository

```bash
cd ~
git clone --branch draft-devops https://github.com/nemanjadjekic/embedded_flutter_poc.git
cd embedded_flutter_poc/buildImg-RunCont
```

### Build and run

Follow the [README.md](./README.md) in this directory.

## Troubleshooting

### Docker commands not found / permission denied

**Solution:**
1. Verify Docker Desktop is running (check system tray)
2. Check WSL integration: Settings → Resources → WSL Integration → toggle ON for Ubuntu-22.04
3. Restart Docker Desktop
4. Close and reopen your WSL terminal

### WSL terminal won't start

**Solution:**
```powershell
wsl --unregister Ubuntu-22.04
wsl --install -d Ubuntu-22.04
```

Then restart your computer.

### Cannot connect to Docker daemon

**Solution:**
1. Verify Docker Desktop is running
2. Check WSL 2 integration is enabled
3. Restart Docker Desktop
4. If still failing, restart WSL:
   ```powershell
   wsl --shutdown
   ```

Then reopen your WSL terminal.

### Slow I/O / Build performance issues

**Solution:**
- Verify you cloned the repo in native WSL filesystem (`~`), not `/mnt/c/`
- Check disk usage: `df -h` inside WSL
- Consider disabling Windows Defender real-time scanning for WSL files

### Ubuntu 22.04 won't install

**Solution:**
1. Try installing from PowerShell as Administrator:
   ```powershell
   wsl --install -d Ubuntu-22.04
   ```

2. If that fails, unregister and retry:
   ```powershell
   wsl --unregister Ubuntu-22.04
   wsl --install -d Ubuntu-22.04
   ```

3. Ensure WSL 2 is set as default:
   ```powershell
   wsl --set-default-version 2
   ```

For additional help, refer to:
- [WSL Troubleshooting](https://learn.microsoft.com/en-us/windows/wsl/troubleshooting)
- [Docker WSL Troubleshooting](https://docs.docker.com/desktop/troubleshoot/topics/)
