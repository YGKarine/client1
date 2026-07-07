#!/usr/bin/env bash
set -euo pipefail

if [[ ${EUID:-$(id -u)} -ne 0 ]]; then
  if command -v sudo >/dev/null 2>&1; then
    SUDO="sudo"
  else
    echo "sudo is required but was not found." >&2
    exit 1
  fi
else
  SUDO=""
fi

echo "[1/6] Updating package lists..."
$SUDO apt-get update

echo "[2/6] Installing build and debug tools..."
$SUDO apt-get install -y build-essential cmake ninja-build pkg-config git curl wget ca-certificates software-properties-common lsb-release gdb

echo "[3/6] Installing Qt development packages..."
$SUDO apt-get install -y qt6-base-dev qt6-tools-dev qt6-tools-dev-tools qt6-svg-dev libqt6svg6-dev

echo "[4/6] Installing OpenCV and GoogleTest..."
$SUDO apt-get install -y libopencv-dev libgtest-dev

echo "[5/6] Installing Docker tooling..."
$SUDO apt-get install -y docker.io docker-compose-plugin

echo "[6/6] Preparing vcpkg..."
if [[ ! -d "$HOME/vcpkg" ]]; then
  git clone https://github.com/microsoft/vcpkg.git "$HOME/vcpkg"
fi
cd "$HOME/vcpkg"
./bootstrap-vcpkg.sh
if ! grep -Fq 'export PATH="$HOME/vcpkg:$PATH"' "$HOME/.bashrc" 2>/dev/null; then
  printf '\nexport PATH="$HOME/vcpkg:$PATH"\n' >> "$HOME/.bashrc"
fi

echo "Environment setup completed."
echo "Run 'source ~/.bashrc' or open a new terminal to refresh your shell."
