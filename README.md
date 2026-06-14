# Workstation

Ansible-based workstation provisioning for macOS and Debian-based Linux.

## Quickstart

Run the bootstrap script to install Ansible:

```bash
./bootstrap.sh
```

The script detects your OS and installs Ansible automatically.

## Ansible Installation

### macOS

Ansible is installed via [Homebrew](https://brew.sh).

If Homebrew is not present, the script installs it first.

```bash
brew install ansible
```

### Debian-based Linux (Ubuntu, etc.)

Ansible is installed via apt:

```bash
sudo apt-get update
sudo apt-get install -y ansible
```

## Requirements

- **macOS**: internet access (Homebrew installer fetches from GitHub)
- **Linux**: `sudo` privileges
