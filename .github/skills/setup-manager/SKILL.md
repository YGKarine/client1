---
name: setup-manager
description: "Use when installing the Qt/C++ camera client development environment on Ubuntu or WSL2, including dependencies, VS Code settings, and verification steps."
---

# Setup Manager Skill

## Purpose
Use this skill to prepare the development environment for the camera monitoring client project.
It covers the tools required by the project requirements: C++, CMake, Qt, OpenCV, gdb, GoogleTest, vcpkg, Docker, and VS Code.

## Supported environments
- Ubuntu 22.04 or later
- WSL2 on Windows with Ubuntu distribution

## 1. Install the base toolchain
Run the following commands:

```bash
sudo apt update
sudo apt install -y build-essential cmake ninja-build pkg-config git curl wget ca-certificates software-properties-common lsb-release gdb
```

These packages provide the compiler, build tools, package utilities, and debugger needed for the project.

## 2. Install Qt
Install the Qt development packages:

```bash
sudo apt install -y qt6-base-dev qt6-tools-dev qt6-tools-dev-tools qt6-svg-dev libqt6svg6-dev
```

This provides the Qt GUI framework used by the client application.

## 3. Install OpenCV
Install OpenCV for video processing and image handling:

```bash
sudo apt install -y libopencv-dev
```

## 4. Install GoogleTest
Install the test framework:

```bash
sudo apt install -y libgtest-dev
```

## 5. Install vcpkg
If vcpkg is not already present, install it under the home directory:

```bash
git clone https://github.com/microsoft/vcpkg.git "$HOME/vcpkg"
cd "$HOME/vcpkg"
./bootstrap-vcpkg.sh
printf '\nexport PATH="$HOME/vcpkg:$PATH"\n' >> "$HOME/.bashrc"
source "$HOME/.bashrc"
```

## 6. Install Docker
For container-based development and packaging:

```bash
sudo apt install -y docker.io docker-compose-plugin
```

After installation, enable the Docker service if needed:

```bash
sudo systemctl enable docker
sudo systemctl start docker
```

## 7. Configure VS Code
Install the following VS Code extensions:

```bash
code --install-extension ms-vscode.cpptools
code --install-extension ms-vscode.cmake-tools
code --install-extension twxs.cmake
code --install-extension ms-vscode.cpptools-themes
```

The workspace already includes recommended settings in [.vscode/settings.json](../../.vscode/settings.json) and extension recommendations in [.vscode/extensions.json](../../.vscode/extensions.json).

## 8. Use the automated setup script
A repeatable setup script is available at [scripts/setup-dev-env.sh](../../scripts/setup-dev-env.sh).

Run it once:

```bash
bash scripts/setup-dev-env.sh
```

The script installs the main development packages and prepares the environment in an idempotent way.

## 9. Verify the environment
After installation, verify the key tool versions:

```bash
cmake --version
g++ --version
qmake6 --version
pkg-config --modversion opencv4
gdb --version
```

If all commands return successfully, the environment is ready for the client project.

## 10. Notes
- On WSL2, make sure the Ubuntu distro is updated and that Windows filesystem access is not used for the build tree when possible.
- For Docker, add the current user to the docker group if required:

```bash
sudo usermod -aG docker "$USER"
```

Then restart the shell or the WSL session.
