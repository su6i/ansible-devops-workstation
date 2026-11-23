#!/usr/bin/env bash
set -euo pipefail

if [[ "$(uname -s)" == "Darwin" ]]; then
  command -v brew >/dev/null 2>&1 || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  brew install git ansible
elif command -v apt-get >/dev/null 2>&1; then
  sudo apt-get update && sudo apt-get install -y git ansible
elif command -v dnf >/dev/null 2>&1; then
  sudo dnf install -y epel-release || true
  sudo dnf install -y git ansible-core
elif command -v pacman >/dev/null 2>&1; then
  sudo pacman -Sy --needed --noconfirm git ansible
fi

# Run Ansible Playbook (any arguments passed to bootstrap.sh are forwarded directly to ansible-playbook)
ansible-playbook -i "localhost," -c local local.yml --ask-become-pass "$@"
