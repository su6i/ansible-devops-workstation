<div align="center">
  <img src="assets/project_logo.png" width="350" alt="Ansible DevOps Workstation Logo">
  <h1>Ansible DevOps Workstation 🛠️</h1>
  <p>
    <a href="https://github.com/su6i/ansible-devops-workstation/actions/workflows/lint.yml"><img src="https://github.com/su6i/ansible-devops-workstation/actions/workflows/lint.yml/badge.svg" alt="Ansible Lint"></a>
    <a href="https://github.com/su6i/ansible-devops-workstation/actions/workflows/integration.yml"><img src="https://github.com/su6i/ansible-devops-workstation/actions/workflows/integration.yml/badge.svg" alt="Container Integration Tests"></a>
    <a href="https://opensource.org/licenses/MIT"><img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License"></a>
    <a href="docs/ARCHITECTURE.md"><img src="https://img.shields.io/badge/Docs-Architecture-orange.svg" alt="Docs"></a>
    <a href="https://linkedin.com/in/su6i"><img src="assets/linkedin_su6i.svg" height="20" alt="LinkedIn"></a>
  </p>
  <br><strong>Idempotent, cross-platform DevOps &amp; coding workstation in one command — with on-demand lazy installation for heavy stacks.</strong>
</div>

---

## Why This Exists

- **Problem:** Setting up a new Linux VM, AlmaLinux/Debian workstation, or macOS machine manually is repetitive and drift-prone — while blindly installing every heavy DevOps/AI/VM stack up front downloads gigabytes you may not need yet.
- **Solution:** A modular, tag-based Ansible playbook bootstrapped by `uv` (pinned to Python 3.12) that installs a fast core workstation across **Debian/Ubuntu**, **RHEL/AlmaLinux/Fedora**, **Arch Linux**, and **macOS**, and places **lightweight lazy-install shims** for heavy or optional tools (`amir`, `kubectl`, `k9s`, `kind`, `argocd`, `terraform`, `checkov`, `syft`, `cosign`, `aws`, `tree`, `shellcheck`, `just`, `tldr`, `dive`, `act`, `xivo-client`, `xivo-dcomp`, `incus`, `limactl`, `vm-create`, `vagrant`, `teams`). When you first run any lazy-shimmed command, it shows the exact packages and estimated download size, asks for confirmation (`[y/N]`), installs on demand, and immediately executes your command.

## Supported Platforms

| OS Family | Target Distributions | Package Manager |
| :--- | :--- | :--- |
| **Debian** | Debian, Ubuntu | `apt` |
| **RedHat** | AlmaLinux, RHEL, Fedora | `dnf` |
| **Arch** | Arch Linux | `pacman` |
| **macOS** | Apple Silicon / Intel | `homebrew` |

## Install

```bash
git clone https://github.com/su6i/ansible-devops-workstation.git && cd ansible-devops-workstation && chmod +x bootstrap.sh && ./bootstrap.sh
```

`bootstrap.sh` installs minimal prerequisites (`git`, `curl`), sets up `uv`, installs `ansible` + `ansible-lint` with Python 3.12, prompts for `sudo` once on Linux, and runs `local.yml`.

## Usage & Tab Autocomplete

After installation, Zsh Tab completion is enabled automatically for both `./bootstrap.sh` and the global `workstation` command (including comma-separated multi-tag selection):

```bash
workstation --tags <TAB>          # Lists every default & opt-in tag with descriptions
./bootstrap.sh --tags k8s,<TAB>   # Comma-separated multi-tag completion
```

| Scenario | Command |
| :--- | :--- |
| **Fast Default Workstation + Lazy Shims** | `./bootstrap.sh` (or `workstation`) |
| **Headless Linux Server (skip GUI & fonts)** | `./bootstrap.sh --skip-tags "gui,fonts"` |
| **On-Demand Lazy Install (interactive confirmation)** | Simply run `k9s`, `kind`, `terraform`, `checkov`, `tree`, `dive`, `act`, `amir`, `xivo-client`, `incus`, `limactl`, `vm-create`, `vagrant`, or `teams` |
| **Install DevOps Stacks Explicitly** | `workstation --tags "k8s"` / `--tags "iac"` / `--tags "cloud"` / `--tags "ops_db"` / `--tags "devtools"` / `--tags "devops_extra"` |
| **Install Dockerized XiVO IP-Telephony** | `workstation --tags "xivo-client"` / `--tags "xivo-server"` / `--tags "xivo"` |
| **Install VM Provisioning Stacks** | `workstation --tags "incus"` / `--tags "lima"` / `--tags "kvm"` / `--tags "vagrant"` / `--tags "vm"` |

### Roles Overview

| Role | Tag | What It Provisions |
| :--- | :--- | :--- |
| `core` | `core` | Cross-platform CLI tools (`aria2`, `gdown`, `rclone`, `brightness`, `tmux`, `herdr`, `btop`, `fzf`, `ripgrep`, `fd`, `eza`, `bat`, `zoxide`, `glow`, `lazygit`, `lazydocker`, `jq`, `yq`, `gh`, `direnv`, `delta`, `atuin`, `gitleaks`), `mise`, `uv`, and `agy`. |
| `zsh` | `zsh` | Zsh, Oh My Zsh, Powerlevel10k with pre-configured `~/.p10k.zsh` (no forced wizard), instant prompt, Zsh Tab completion for workstation tags, plugins, `atuin`, `eza`/`bat` aliases, and smart `clip()`. |
| `tmux` | `tmux` | Standard DevOps `~/.tmux.conf` (`Ctrl+b`/`Ctrl+a`, mouse, OSC 52 clipboard, Vim splits, `synchronize-panes`, Catppuccin Mocha bar) + TPM (`tmux-sensible`, `tmux-resurrect`, `tmux-continuum`). |
| `git_ssh` | `git_ssh` | Non-destructive global Git defaults (`delta` pager, `pull.rebase`, `rerere`, `zdiff3`, optional SSH commit signing), modular `~/.ssh/config.d/*.conf` (`ControlMaster`/`ControlPersist`), and `pre-commit`. |
| `ops_debug` | `ops_debug` | Network & system troubleshooting tools (`mtr`, `dig`, `nmap`, `tcpdump`, `socat`, `lsof`, `sysstat`, `ncdu`, `duf`, `dust`, `xh`, `doggo`). |
| `rust` | `rust` | Idempotent Rust toolchain via `rustup` (`--no-modify-path`) with `rustfmt`, `clippy`, `rust-analyzer`, and `wasm32-unknown-unknown` target. |
| `go` | `go` | Idempotent Go toolchain via `mise` with `gopls` LSP and `staticcheck` (`~/go/bin` in `PATH`). |
| `zed` | `zed` | Cross-platform Zed editor (Homebrew Cask on macOS, official installer on Linux) with Vim mode, telemetry disabled, `rust-analyzer` (`clippy`), `gopls` (`staticcheck`), and declarative DevOps `auto_install_extensions` (`html`, `toml`, `dockerfile`, `docker-compose`, `ansible`, `terraform`, `helm`, `sql`, `ini`, `nginx`, `make`, `just`, `catppuccin`). |
| `lazy_install` | `lazy_install` | Installs the global `workstation` CLI wrapper and lightweight on-demand shims in `~/.local/bin/` for heavy stacks so nothing big downloads without your confirmation. |
| `neovim` | `neovim` | Latest stable Neovim with `lazy.nvim`, Treesitter, Telescope, Neo-tree, Git signs, and Mason LSPs (Python, Bash, PowerShell, Docker, YAML, Terraform, Ansible). |
| `docker` | `docker` | Headless CLI-only Docker Engine on Linux; `docker` + `colima` on macOS. |
| `fonts` | `fonts` | Lean Nerd Fonts (`JetBrainsMono`, `SymbolsOnly`), monospace Persian (`Vazir Code`), and `Vazirmatn` fallback synced to `group_vars/all.yml`. |
| `gui` | `gui` | Cross-platform WezTerm Nightly installation (`wezterm@nightly` on macOS, `wezterm-nightly` on Debian/COPR) & templated `wezterm.lua` with Persian BiDi resize fixes, **Open in WezTerm** file manager integration, Markdown Quick Look, `xrandr` brightness script, and VS Code DevOps extensions. |
| `amir_cli` | `amir-cli` *(opt-in/lazy)* | [amir-cli](https://github.com/su6i/amir-cli) (~1.2 GB: `ffmpeg`, `imagemagick`, `yt-dlp`, `faster-whisper`, CPU PyTorch). Triggered automatically with confirmation on first `amir` run. |
| `amir_cli_full` | `full` *(opt-in)* | Optional full `uv sync --frozen` lockfile sync (3+ GB NVIDIA CUDA PyTorch wheels on Linux). |
| `devops_extra` | `devops_extra`, `k8s`, `iac`, `cloud`, `ops_db`, `devtools` *(opt-in/lazy)* | Modular DevOps stacks: **Kubernetes** (`kubectl`, `k9s`, `helm`, `stern`, `kustomize`, `kubectx`/`kubens`, `kind`, `argocd`), **IaC & Security** (`terraform`, `opentofu`, `terragrunt`, `tflint`, `trivy`, `sops`, `age`, `ansible-lint`, `checkov`, `terraform-docs`, `syft`, `cosign`), **Cloud/S3** (`awscli`, `mc`), **DB CLIs** (`usql`, `pgcli`, `mycli`), and **DevTools** (`tree`, `shellcheck`, `shfmt`, `just`, `tldr`/`tealdeer`, `yamllint`, `dive`, `hadolint`, `viddy`, `hyperfine`, `k6`, `act`). |
| `xivo` | `xivo`, `xivo-client`, `xivo-server` *(opt-in/lazy)* | Dockerized **XiVO Desktop Assistant** softphone (`xivo-client` with X11 + PulseAudio/PipeWire forwarding) and **XiVO CC/UC Server Stack** (`xivo-dcomp` managing `xivoxc/xuc`, `xucmgt`, `xivoxc_nginx`). |
| `vm_incus` | `vm`, `incus` *(opt-in/lazy)* | **Incus** (LXD successor) for 1-command KVM VMs & system containers (`incus launch images:almalinux/9 vm1 --vm`). |
| `vm_lima` | `vm`, `lima` *(opt-in/lazy)* | **Lima** (`limactl`) cross-platform Linux/macOS VM manager with cloud-init templates. |
| `vm_kvm` | `vm`, `kvm` *(opt-in/lazy)* | **QEMU/KVM + Libvirt + `virt-manager`** + `vm-create` helper script for 1-command cloud-init VMs (`vm-create lab1 --os almalinux9`). |
| `vm_vagrant` | `vm`, `vagrant` *(opt-in/lazy)* | **HashiCorp Vagrant** + `vagrant-libvirt` plugin for declarative multi-VM labs. |
| `teams` | `teams` *(opt-in/lazy)* | **Microsoft Teams** (`teams-for-linux` on Linux via official DEB/RPM repos or Flathub, official Cask on macOS) + `teams` CLI launcher. |

## Customization

All tool lists, lazy-install stack definitions, font family/size, WezTerm theme/opacity, XiVO settings, VM defaults, and Git/SSH defaults live in [`group_vars/all.yml`](group_vars/all.yml).

## Post-Installation

1. Restart your terminal or run `exec zsh` — your Powerlevel10k prompt (`~/.p10k.zsh`), WezTerm font/theme settings, and Zsh tag autocomplete (`workstation --tags <TAB>`) are ready out of the box without any forced wizard. *(Optional: run `p10k configure` manually anytime.)*
2. Set your personal Git identity if not already configured:
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "you@example.com"
   ```
3. Launch `nvim` and wait ~1–2 minutes on first start while `lazy.nvim` and `Mason` install plugins and LSP servers.

---

For contributor & developer details, see [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).
