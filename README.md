<div align="center">
  <img src="assets/project_logo.png" width="350" alt="Ansible DevOps Workstation Logo">
  <h1>Ansible DevOps Workstation 🛠️</h1>
  <p>
    <a href="https://github.com/su6i/ansible-devops-workstation/actions/workflows/lint.yml"><img src="https://github.com/su6i/ansible-devops-workstation/actions/workflows/lint.yml/badge.svg" alt="Ansible Lint"></a>
    <a href="https://opensource.org/licenses/MIT"><img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License"></a>
    <a href="docs/ARCHITECTURE.md"><img src="https://img.shields.io/badge/Docs-Architecture-orange.svg" alt="Docs"></a>
    <a href="https://linkedin.com/in/su6i"><img src="assets/linkedin_su6i.svg" height="20" alt="LinkedIn"></a>
  </p>
  <br><strong>Idempotent, cross-platform DevOps &amp; coding workstation in one command.</strong>
</div>

---

## Why This Exists

- **Problem:** Setting up a new Linux VM, AlmaLinux/Debian workstation, or macOS machine with Zsh, Neovim LSPs, Nerd Fonts, Docker CLI, and modern DevOps tools manually is repetitive and drift-prone.
- **Solution:** A modular, tag-based Ansible playbook bootstrapped by `uv` that provisions everything identically across **Debian/Ubuntu**, **RHEL/AlmaLinux/Fedora**, **Arch Linux**, and **macOS** — with `--skip-tags` support for headless servers.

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

`bootstrap.sh` installs minimal prerequisites (`git`, `curl`), sets up `uv`, installs `ansible` + `ansible-lint`, prompts for `sudo` once on Linux, and runs `local.yml`.

## Usage

| Scenario | Command |
| :--- | :--- |
| **Full Desktop / macOS Setup (default)** | `./bootstrap.sh` |
| **Headless Linux Server (skip GUI & fonts)** | `./bootstrap.sh --skip-tags "gui,fonts"` |
| **Full Setup + Optional DevOps Tools** | `./bootstrap.sh --tags "all,devops_extra"` |
| **Run a Single Role (e.g., Neovim or amir-cli)** | `./bootstrap.sh --tags "neovim"` or `./bootstrap.sh --tags "amir-cli"` |

### Roles Overview

| Role | Tag | What It Provisions |
| :--- | :--- | :--- |
| `core` | `core` | CLI tools (`tmux`, `herdr`, `btop`, `fzf`, `ripgrep`, `fd`, `eza`, `bat`, `zoxide`, `glow`, `lazygit`, `lazydocker`, `jq`, `yq`, `direnv`, `xclip`, `wl-clipboard`), `mise`, `uv`, and `agy`. |
| `zsh` | `zsh` | Zsh, Oh My Zsh, Powerlevel10k, plugins, `eza --icons=auto` aliases, and smart `clip()` (macOS / Wayland / X11 / OSC 52). |
| `neovim` | `neovim` | Latest stable Neovim with `lazy.nvim`, Treesitter, Telescope, Neo-tree, Git signs, and Mason LSPs (Python, Bash, PowerShell, Docker, YAML, Terraform, Ansible). |
| `docker` | `docker` | Headless CLI-only Docker Engine on Linux; `docker` + `colima` on macOS. |
| `fonts` | `fonts` | Lean Nerd Fonts (`JetBrainsMono`, `SymbolsOnly`), monospace Persian (`Vazir Code`), and `Vazirmatn` fallback with terminal auto-configuration. |
| `gui` | `gui` | Cross-platform WezTerm installation (Homebrew Cask, APT, COPR/DNF, Pacman) & config, **Open in WezTerm** file manager integration (macOS Finder Quick Action, Thunar, Nautilus, Dolphin), Markdown Quick Look (`QLMarkdown` / `md-preview` + Thunar `Space` / GNOME Sushi), dynamic `xrandr` brightness script, and VS Code DevOps extensions + `uv` Ansible paths. |
| `amir_cli` | `amir-cli` | Clones and installs [amir-cli](https://github.com/su6i/amir-cli) with system dependencies (`ffmpeg`, `bc`, `qrencode`, `imagemagick`, `librsvg`), full `pyproject.toml` dependencies (`yt-dlp`, `faster-whisper`, `torch` CPU on Linux), `~/.local/bin/amir` symlink, and Zsh completions. |
| `amir_cli_full` | `full` *(opt-in)* | Optional full `uv sync --frozen` lockfile sync (includes 3+ GB NVIDIA CUDA PyTorch wheels on Linux). Skipped by default; run with `--tags "all,full"`. |
| `devops_extra` | `devops_extra` *(opt-in)* | Optional IaC & Kubernetes tooling (`kubectl`, `terraform`, `ansible-lint`). Skipped by default. |

## Post-Installation

1. Restart your terminal or run `exec zsh`.
2. Run `p10k configure` to customize your prompt.
3. Launch `nvim` and wait ~1–2 minutes on first start while `lazy.nvim` and `Mason` install plugins and LSP servers.

---

For contributor & developer details, see [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).
