# Architecture & Developer Guide

[Back to README](../README.md)

## Directory Layout

```text
ansible-devops-workstation/
├── .github/workflows/
│   ├── lint.yml                # ansible-lint CI workflow
│   └── integration.yml         # Real container CI tests (ubuntu:24.04 & almalinux:9)
├── ansible.cfg                 # Ansible defaults (inventory, roles_path, auto_silent python, yaml output)
├── bootstrap.sh                # Single-prompt sudo, installs uv + ansible (Python 3.12) + ansible-lint, runs playbook
├── group_vars/
│   └── all.yml                 # Centralized tool lists, lazy stacks, font/WezTerm, XiVO, VM & Git/SSH defaults
├── inventory.ini               # Default local inventory
├── local.yml                   # Main playbook mapping default and opt-in/lazy roles
├── assets/
│   ├── project_logo.png        # Repository banner
│   └── linkedin_su6i.svg       # Profile badge
├── docs/
│   └── ARCHITECTURE.md         # This document
└── roles/
    ├── core/tasks/main.yml     # Cross-distro CLI tools, EPEL on RHEL/AlmaLinux, uv, mise, herdr, agy
    ├── zsh/
    │   ├── files/
    │   │   ├── p10k.zsh        # Pre-configured Powerlevel10k prompt (no forced wizard)
    │   │   └── _workstation    # Zsh Tab autocomplete for workstation & ./bootstrap.sh --tags
    │   └── tasks/main.yml      # Oh My Zsh, Powerlevel10k, instant prompt, completions, atuin, aliases, clip()
    ├── tmux/
    │   ├── files/tmux.conf     # DevOps tmux config (OSC 52, mouse, splits, sync-panes, Catppuccin Mocha)
    │   └── tasks/main.yml      # TPM + tmux-sensible/resurrect/continuum & ~/.tmux.conf deployment
    ├── git_ssh/
    │   ├── templates/ssh_devops_defaults.conf.j2  # SSH ControlMaster/ControlPersist defaults
    │   └── tasks/main.yml      # Non-destructive Git defaults (delta, rebase, rerere), ~/.ssh/config.d, pre-commit
    ├── ops_debug/tasks/main.yml # Network & system diagnostics (mtr, dig, nmap, tcpdump, socat, duf, dust, xh, doggo)
    ├── rust/                   # Idempotent Rust toolchain via rustup (rustfmt, clippy, rust-analyzer, wasm32)
    ├── go/                     # Idempotent Go toolchain via mise with gopls LSP & staticcheck
    ├── zed/                    # Cross-platform Zed editor with Vim mode, rust-analyzer, gopls & DevOps extensions
    ├── lazy_install/
    │   ├── files/
    │   │   ├── workstation     # Global CLI wrapper to run bootstrap.sh from any directory
    │   │   └── workstation-lazy # Interactive confirmation dispatcher for lazy-installed stacks
    │   ├── templates/
    │   │   ├── lazy-registry.conf.j2  # Command -> tag, size & package mapping
    │   │   └── lazy-shim.sh.j2 # Lightweight shim installed in ~/.local/bin/<cmd>
    │   └── tasks/main.yml      # Deploys shims only for missing binaries; cleans stale shims automatically
    ├── neovim/
    │   ├── tasks/main.yml      # Latest stable Neovim binary + config deployment
    │   └── files/init.lua      # lazy.nvim + Mason LSPs + Treesitter + Telescope + Neo-tree
    ├── docker/tasks/main.yml   # Headless Docker Engine (Linux) / Docker + Colima (macOS)
    ├── fonts/tasks/main.yml    # Lean Nerd Fonts + Vazir Code + Vazirmatn + fontconfig + terminal font config
    ├── gui/
    │   ├── handlers/main.yml   # Handlers (e.g., Restart sushi)
    │   ├── tasks/main.yml      # WezTerm Nightly (Brew/APT/COPR/Pacman), BiDi migration, Open in WezTerm, Markdown preview, VS Code
    │   ├── templates/
    │   │   └── wezterm.lua.j2  # Parameterized WezTerm config synced with group_vars/all.yml
    │   └── files/              # brightness.sh, md-preview, macOS Quick Action, Linux Nautilus/Dolphin integrations
    ├── amir_cli/tasks/main.yml      # Opt-in/lazy amir-cli installation (~1.2 GB: CPU PyTorch, ffmpeg, Whisper)
    ├── amir_cli_full/tasks/main.yml # Opt-in full lockfile sync with NVIDIA CUDA PyTorch on Linux (--tags full)
    ├── devops_extra/tasks/main.yml  # Modular opt-in/lazy DevOps stacks: k8s, iac, cloud, ops_db, devtools
    ├── xivo/
    │   ├── files/Dockerfile.client  # Debian-based Electron container for XiVO Desktop Assistant
    │   ├── templates/          # xivo-client launcher, .desktop entry, XiVO CC/UC docker-compose, .env & xivo-dcomp
    │   └── tasks/main.yml      # Opt-in/lazy xivo-client and xivo-server stacks
    ├── vm_incus/tasks/main.yml # Opt-in/lazy Incus KVM VMs & system containers (Zabbly / COPR / Pacman / Brew)
    ├── vm_lima/tasks/main.yml  # Opt-in/lazy Lima (limactl) + QEMU backend (Linux & macOS)
    ├── vm_kvm/
    │   ├── templates/vm-create.sh.j2 # 1-command cloud-init KVM VM creator (AlmaLinux 9 / Ubuntu 24.04 / Debian 12)
    │   └── tasks/main.yml      # Opt-in/lazy QEMU/KVM + Libvirt + virt-manager + vm-create
    ├── vm_vagrant/tasks/main.yml # Opt-in/lazy HashiCorp Vagrant + vagrant-libvirt plugin
    └── teams/tasks/main.yml      # Opt-in/lazy Microsoft Teams (teams-for-linux on Linux, Cask on macOS)
```

## Core Design Principles

1. **Fast Default + Lazy On-Demand Heavy Stacks:** Heavy or optional stacks (`amir_cli`, `k8s`, `iac`, `cloud`, `ops_db`, `devtools`, `xivo-client`, `xivo-server`, `incus`, `lima`, `kvm`, `vagrant`, `teams`) are tagged `never` in `local.yml`. Instead, `lazy_install` deploys lightweight shims in `~/.local/bin/` that display the exact packages and estimated download size and require explicit `[y/N]` confirmation before downloading and executing the requested command.
2. **Interactive Tag Autocomplete:** `roles/zsh/files/_workstation` provides comma-separated Zsh Tab completion (`--tags`, `--skip-tags`) with descriptions for both `./bootstrap.sh` and `workstation`, plus dynamic discovery of any new tags added to `local.yml`.
3. **Centralized Configuration (`group_vars/all.yml`):** Tool lists, lazy stack registries, Python version pinning (`3.12`), terminal font family/size/theme, XiVO parameters, VM defaults, and Git/SSH defaults live in `group_vars/all.yml`.
4. **Zero-Friction Prompt & Terminal Defaults:** Powerlevel10k ships with a pre-configured `~/.p10k.zsh`, instant prompt, and `POWERLEVEL9K_DISABLE_CONFIGURATION_WIZARD=true` so the wizard never interrupts fresh sessions while still allowing manual `p10k configure` anytime. The managed Zsh block also sets plain `fzf-tab`-compatible `zstyle` description/message formats (without `%F{...}` escapes) so completion group headers render cleanly.
5. **Modern Facts Syntax & Strict Linting:** All tasks use `ansible_facts[...]` (`ansible-core >= 2.19` compatible), pass `ansible-lint` at `production` profile, and are verified inside real `ubuntu:24.04` and `almalinux:9` Docker containers in CI.

---

## Real-World Extension Guide (Zero-to-Hero)

Follow these steps to add a new opt-in/lazy role (for example, `wireguard_tools`):

### Step 1: Create the Role

```bash
mkdir -p roles/wireguard_tools/tasks
```

### Step 2: Register the Role in `local.yml` & `group_vars/all.yml`

Add `{ role: wireguard_tools, tags: [never] }` to `local.yml`, tag the block inside `roles/wireguard_tools/tasks/main.yml` with `tags: [wireguard]`, and optionally add an entry to `lazy_install_stacks` in `group_vars/all.yml`.

### Step 3: Run & Verify

```bash
workstation --tags wireguard
```
