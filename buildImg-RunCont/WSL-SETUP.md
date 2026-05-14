# WSL 2 Setup Guide (Windows)

This guide covers setting up the Dockerized build environment on **Windows using WSL 2 (Ubuntu 22.04)**.

---

## Table of Contents

- [Prerequisites](#prerequisites)
- [Step 1: Install & Configure WSL 2](#step-1-install--configure-wsl-2)
- [Step 2: Install Ubuntu 22.04 in WSL](#step-2-install-ubuntu-2204-in-wsl)
- [Step 3: Set Ubuntu as Default WSL Distribution](#step-3-set-ubuntu-as-default-wsl-distribution)
- [Step 4: Install Docker Desktop](#step-4-install-docker-desktop)
- [Step 5: Enable Docker Desktop + WSL Integration](#step-5-enable-docker-desktop--wsl-integration)
- [Step 6: Clone & Run](#step-6-clone--run)
- [Performance Tips](#performance-tips)
- [Troubleshooting](#troubleshooting)

---

## Prerequisites

- Windows 10 (Build 18917+) or Windows 11
- Virtualization enabled in BIOS
- Administrator access
- GitHub account (for cloning the repository)

---

## Step 1: Install & Configure WSL 2

1. **Open PowerShell as Administrator**

2. **Enable WSL feature:**
```powershell
wsl --install
```

This command:
- Enables WSL 2 by default
- Installs a Linux kernel
- Installs the default distribution (Ubuntu)

3. **Restart your computer when prompted**

4. **Verify WSL 2 is installed:**
```powershell
wsl --list --verbose
```

You should see output showing WSL 2 as the version for your distros.

---

## Step 2: Install Ubuntu 22.04 in WSL

> **Important:** This build environment requires **Ubuntu 22.04 LTS** specifically.

### Option A: Install from Microsoft Store (Easiest)

1. Open **Microsoft Store**
2. Search for **"Ubuntu 22.04 LTS"**
3. Click **Install**
4. Once installed, click **Launch**
5. Wait for initial setup (may take a few minutes)
6. Create a username and password when prompted

### Option B: Install via PowerShell

```powershell
wsl --install -d Ubuntu-22.04
```

After installation completes:
```powershell
wsl -d Ubuntu-22.04
```

This will launch the Ubuntu terminal for initial setup.

---

## Step 3: Set Ubuntu as Default WSL Distribution

This ensures that when you open a WSL terminal, you always get Ubuntu 22.04.

```powershell
wsl --set-default Ubuntu-22.04
```

Verify:
```powershell
wsl --list --verbose
```

You should see an asterisk (`*`) next to Ubuntu-22.04.

---

## Step 4: Install Docker Desktop

1. Download **Docker Desktop for Windows** from: https://www.docker.com/products/docker-desktop
2. Run the installer
3. During setup, **enable "WSL 2 Based Engine"**
4. Complete the installation and restart when prompted

---

## Step 5: Enable Docker Desktop + WSL Integration

This step is **critical** — Docker Desktop must be configured to use your Ubuntu 22.04 WSL distribution.

1. **Open Docker Desktop**
2. Go to **Settings** (gear icon, bottom right)
3. Navigate to **Resources → WSL Integration**
4. **Toggle ON** the switch for **Ubuntu-22.04**
5. Click **Apply & Restart**

> **Without this step, Docker commands won't work in WSL!**

Verify Docker is working in WSL:
```bash
docker --version
docker run hello-world
```

---

## Step 6: Clone & Run

### 6.1: Create a GitHub Personal Access Token

> **Important:** GitHub no longer supports password authentication for git operations. You must create a Personal Access Token (PAT).

1. Go to https://github.com/settings/tokens
2. Click **"Generate new token"** → **"Generate new token (classic)"**
3. Give it a descriptive name (e.g., "WSL-Embedded-Flutter")
4. Set expiration (90 days recommended)
5. Select scopes: Check **`repo`** (for repository access)
6. Click **"Generate token"** at the bottom
7. **Copy and save the token securely** — you won't be able to see it again!

### 6.2: Clone the Repository

From your WSL Ubuntu terminal:

1. **Navigate to your WSL home directory:**
```bash
cd ~
```

> ⚠️ **Important for performance:** Clone in your native WSL filesystem (`~/`), NOT in `/mnt/c/` (Windows drive). This significantly improves build speed.

2. **Configure git credentials (optional but recommended):**

Store your credentials so you don't have to enter them each time:
```bash
git config --global credential.helper store
```

3. **Clone this repository:**
```bash
git clone --branch draft-devops https://github.com/nemanjadjekic/embedded_flutter_poc.git
cd embedded_flutter_poc/buildImg-RunCont
```

When prompted for credentials:
- **Username:** Your GitHub username
- **Password:** Paste your Personal Access Token (NOT your GitHub password)

4. **Follow the Quick Start section in [README.md](./README.md)**

---

## Performance Tips

### ⚡ Native WSL Filesystem is Critical

**Always clone this repo in your WSL home directory (`~/`)**, not in `/mnt/c/` (Windows drive).

- **WSL native filesystem (`~/`):** ~50x faster for I/O-heavy operations
- **Windows mounted drive (`/mnt/c/`):** Much slower due to WSL-to-Windows bridge overhead

Yocto builds involve thousands of file operations — the speed difference is **dramatic**.

Example:
```bash
# ✅ GOOD — Fast
cd ~
git clone --branch draft-devops https://github.com/nemanjadjekic/embedded_flutter_poc.git

# ❌ AVOID — Slow
cd /mnt/c/Users/YourName/Desktop
git clone --branch draft-devops https://github.com/nemanjadjekic/embedded_flutter_poc.git
```

### Accessing Files from Windows

Even though the repo is in WSL, you can still access it from Windows:

1. **Open File Explorer**
2. Type in the address bar: `\\wsl$\Ubuntu-22.04\home\<your-username>`
3. Navigate to your cloned repository

---

## Troubleshooting

### Docker commands don't work in WSL

**Problem:** `docker: command not found` or `permission denied`

**Solution:**
1. Verify Docker Desktop is running (check system tray)
2. Check WSL integration is enabled (Settings → Resources → WSL Integration)
3. Ensure Ubuntu-22.04 is toggled ON
4. Close and reopen your WSL terminal

### Git authentication fails during clone

**Problem:** `fatal: Authentication failed` or `permission denied`

**Solution:**
1. Verify you created a Personal Access Token at https://github.com/settings/tokens
2. Ensure you used the **token as your password**, not your GitHub password
3. If credentials are cached incorrectly, clear them:
```bash
git credential reject
```
4. Try cloning again and enter your PAT when prompted

### WSL terminal won't start

**Problem:** Can't launch Ubuntu 22.04 terminal

**Solution:**
```powershell
wsl --unregister Ubuntu-22.04
wsl --install -d Ubuntu-22.04
```

Then restart the computer.

### Cannot connect to Docker daemon

**Problem:** `Cannot connect to the Docker daemon`

**Solution:**
1. Verify Docker Desktop is running
2. Check that WSL 2 integration is enabled
3. Try restarting Docker Desktop
4. If still failing, restart WSL:
```powershell
wsl --shutdown
```

Then reopen your WSL terminal.

### Slow I/O / Build performance issues

**Problem:** Docker builds or git operations are very slow

**Solution:**
- Verify you cloned the repo in native WSL filesystem (`~`), not `/mnt/c/`
- Check disk usage: `df -h`
- Consider disabling Windows Defender real-time scanning for `/mnt/c/wsl` (Windows Security → Virus & threat protection → Manage settings)

### Ubuntu 22.04 won't install

**Problem:** Installation fails or hangs

**Solution:**
1. Try installing from PowerShell instead of Microsoft Store:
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

---

## Next Steps

Once everything is set up and working, continue with the [README.md](./README.md) to build and run the Docker environment.
