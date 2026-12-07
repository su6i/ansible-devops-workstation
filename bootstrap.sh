#!/usr/bin/env bash
set -euo pipefail

# 1. Ask for sudo password ONCE (stored in a 600 temp file, auto-deleted on exit)
PASS_FILE="$(mktemp)"
chmod 600 "$PASS_FILE"
trap 'rm -f "$PASS_FILE"' EXIT

if [[ "$(uname -s)" != "Darwin" ]]; then
  read -rsp "[sudo] Password for $USER: " SUDO_PASS
  echo ""
  printf '%s\n' "$SUDO_PASS" > "$PASS_FILE"
  # Validate password immediately
  sudo -S -v < "$PASS_FILE"
fi

# 2. Install minimal prerequisites (git & curl)
if [[ "$(uname -s)" == "Darwin" ]]; then
  if ! command -v brew >/dev/null 2>&1; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi
  if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
  fi
  brew install git curl
elif command -v apt-get >/dev/null 2>&1; then
  sudo -S apt-get update < "$PASS_FILE"
  sudo -S apt-get install -y git curl < "$PASS_FILE"
elif command -v dnf >/dev/null 2>&1; then
  sudo -S dnf install -y epel-release < "$PASS_FILE" || true
  sudo -S dnf install -y git curl < "$PASS_FILE"
elif command -v pacman >/dev/null 2>&1; then
  sudo -S pacman -Sy --needed --noconfirm git curl < "$PASS_FILE"
fi

# 3. Install uv if missing and ensure ~/.local/bin is in PATH
export PATH="$HOME/.local/bin:$PATH"
if ! command -v uv >/dev/null 2>&1; then
  curl -LsSf https://astral.sh/uv/install.sh | sh
fi

# 4. Install ansible & ansible-lint via uv
if ! command -v ansible-playbook >/dev/null 2>&1; then
  uv tool install --python 3.12 --with-executables-from ansible-core ansible
fi

if ! command -v ansible-lint >/dev/null 2>&1; then
  uv tool install --python 3.12 ansible-lint
fi

# 5. Run Ansible Playbook without asking for password again
if [[ "$(uname -s)" == "Darwin" ]]; then
  ansible-playbook -i "localhost," -c local local.yml "$@"
else
  ansible-playbook -i "localhost," -c local local.yml --become-password-file "$PASS_FILE" "$@"
  if [[ "${SHELL:-}" != */zsh ]]; then
    echo ""
    echo "[workstation] Note: Your active session SHELL is still ${SHELL:-unknown}."
    echo "[workstation] Log out and log back in (or reboot) to activate Zsh and group memberships (e.g. docker) in your desktop session."
  fi
fi
