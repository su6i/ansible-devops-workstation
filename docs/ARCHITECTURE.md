# Architecture & Developer Guide

[Back to README](../README.md)

## Directory Layout

```text
ansible-devops-workstation/
├── ansible.cfg                 # Ansible defaults (roles_path, auto_silent python, yaml output)
├── bootstrap.sh                # Single-prompt sudo, installs uv + ansible + ansible-lint, runs playbook
├── local.yml                   # Main playbook mapping roles and tags
├── assets/
│   ├── project_logo.png        # Repository banner
│   └── linkedin_su6i.svg       # Profile badge
├── docs/
│   └── ARCHITECTURE.md         # This document
└── roles/
    ├── core/tasks/main.yml     # Cross-distro CLI tools, uv, mise, herdr, agy
    ├── amir_cli/tasks/main.yml      # Automated amir-cli installation, full uv venv (CPU PyTorch on Linux), symlink & completions
    ├── amir_cli_full/tasks/main.yml # Opt-in full lockfile sync with NVIDIA CUDA PyTorch on Linux (--tags full)
    ├── zsh/tasks/main.yml      # Oh My Zsh, Powerlevel10k, plugins, eza aliases, smart clip()
    ├── neovim/
    │   ├── tasks/main.yml      # Latest stable Neovim binary + config deployment
    │   └── files/init.lua      # lazy.nvim + Mason LSPs + Treesitter + Telescope + Neo-tree
    ├── docker/tasks/main.yml   # Headless Docker Engine (Linux) / Docker + Colima (macOS)
    ├── fonts/tasks/main.yml    # Lean Nerd Fonts + Vazir Code + Vazirmatn + fontconfig + terminal font config
    ├── gui/
    │   ├── handlers/main.yml   # Handlers (e.g., Restart sushi)
    │   ├── tasks/main.yml      # WezTerm, Open in WezTerm (Finder/Thunar/Nautilus/Dolphin), Markdown preview, VS Code
    │   └── files/
    │       ├── brightness.sh   # Dynamic xrandr brightness utility
    │       ├── md-preview      # GTK3 + WebKit2 Markdown previewer
    │       ├── wezterm.lua     # WezTerm config (JetBrainsMono + Vazir Code + Vazirmatn, Left Option compose / Right Option Alt)
    │       ├── macos/          # macOS Finder Quick Action (OpenInWezTerm.workflow)
    │       └── linux/          # Nautilus script & KDE Dolphin service menu for Open in WezTerm
    └── devops_extra/tasks/main.yml  # Opt-in IaC/K8s tools (kubectl, terraform, ansible-lint)
```

## Core Design Principles

1. **Idempotency & Tag-Driven Execution:** Every role is tagged (`core`, `zsh`, `neovim`, `docker`, `fonts`, `gui`, `amir-cli`, `full`, `devops_extra`) so the same playbook provisions both full desktops and headless servers (`--skip-tags "gui,fonts"`).
2. **`uv`-Managed Control Plane:** `bootstrap.sh` installs only `git` and `curl` via the OS package manager, then installs `uv`, `ansible` (with `--with-executables-from ansible-core`), and `ansible-lint` in isolated `uv` tool environments.
3. **Single-Prompt Privilege Escalation:** On Linux, `bootstrap.sh` prompts once for the `sudo` password into a `0600` temp file (cleaned up via `trap ... EXIT`) and passes `--become-password-file` to `ansible-playbook`.
4. **Modern Facts Syntax:** All playbooks and tasks use `ansible_facts[...]` (e.g., `ansible_facts['os_family']`, `ansible_facts['system']`) to stay compatible with `ansible-core >= 2.19` without deprecation warnings.
5. **CI Linting:** `.github/workflows/lint.yml` installs `community.general` before running `ansible-lint` so cross-platform modules (`pacman`, `homebrew`, `homebrew_cask`) resolve cleanly.

---

## Real-World Extension Guide (Zero-to-Hero)

Follow these four steps to add a new tool or role (for example, `tmux_plugins`):

### Step 1: Create the Role Directory

```bash
mkdir -p roles/tmux_plugins/tasks
```

### Step 2: Implement the Task Logic

Create `roles/tmux_plugins/tasks/main.yml` using `ansible_facts[...]` for OS conditionals:

```yaml
---
- name: Install TPM (Tmux Plugin Manager)
  ansible.builtin.git:
    repo: "https://github.com/tmux-plugins/tpm"
    dest: "{{ user_home }}/.tmux/plugins/tpm"
    update: false
```

### Step 3: Register the Role in `local.yml`

Add the role with a matching tag (and `never` if it should be opt-in):

```yaml
  roles:
    - { role: tmux_plugins, tags: [tmux_plugins] }
```

### Step 4: Run & Verify

```bash
./bootstrap.sh --tags "tmux_plugins"
```
