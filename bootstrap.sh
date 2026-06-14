#!/usr/bin/env bash
set -euo pipefail

install_ansible_macos() {
    if ! command -v brew &>/dev/null; then
        echo "Homebrew not found. Installing..."
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    fi
    brew install ansible
}

install_ansible_debian() {
    sudo apt-get update -qq
    sudo apt-get install -y ansible
}

case "$(uname -s)" in
    Darwin)
        echo "Detected macOS — installing Ansible via Homebrew..."
        install_ansible_macos
        ;;
    Linux)
        if grep -qi debian /etc/os-release 2>/dev/null; then
            echo "Detected Debian-based Linux — installing Ansible via apt..."
            install_ansible_debian
        else
            echo "Unsupported Linux distribution." >&2
            exit 1
        fi
        ;;
    *)
        echo "Unsupported OS: $(uname -s)" >&2
        exit 1
        ;;
esac

echo "Ansible $(ansible --version | head -1) installed successfully."
