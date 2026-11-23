# Ansible DevOps Workstation

[![Ansible Lint](https://github.com/su6i/ansible-devops-workstation/actions/workflows/lint.yml/badge.svg)](https://github.com/su6i/ansible-devops-workstation/actions/workflows/lint.yml)

Idempotent, modular Ansible playbook to provision a complete **DevOps & Software Engineering** workstation across Linux distributions and macOS.

## Supported Platforms

| OS Family | Tested / Target Distributions | Package Manager |
| :--- | :--- | :--- |
| **Debian** | Debian, Ubuntu | `apt` |
| **RedHat** | AlmaLinux, RHEL, Fedora | `dnf` |
| **Arch** | Arch Linux | `pacman` |
| **macOS** | Apple Silicon / Intel | `homebrew` |

## Architecture (Roles)

| Role | Tag | Description |
| :--- | :--- | :--- |
| `core` | `core` | Base CLI tools (`tmux`, `herdr`, `btop`, `fzf`, `ripgrep`, `fd`, `eza`, `bat`, `zoxide`, `glow`, `lazygit`, `lazydocker`, `jq`, `yq`, `direnv`), `mise`, `uv`, `agy`, and `amir-cli`. |
| `zsh` | `zsh` | Zsh, Oh My Zsh, Powerlevel10k theme, syntax highlighting, autosuggestions, and shell hooks. |
| `neovim` | `neovim` | Latest stable Neovim with `lazy.nvim`, Treesitter, Telescope, Git integration, and auto-configured LSPs (Python, Bash, PowerShell, Docker, YAML, Terraform, Ansible). |
| `docker` | `docker` | Headless CLI-only Docker Engine on Linux; `docker` + `colima` on macOS. |
| `fonts` | `fonts` | Lean Nerd Fonts (`JetBrainsMono`, `SymbolsOnly`) + Persian fallback (`Vazirmatn`) with auto-configuration for terminals. |
| `gui` | `gui` | WezTerm configuration, Markdown Quick Look (`QLMarkdown` / `md-preview`), and dynamic X11 brightness utility. |
| `devops_extra` | `devops_extra` *(opt-in)* | Optional IaC & Kubernetes tooling (`kubectl`, `terraform`, `ansible-lint`). Skipped by default. |

## Quick Start

Clone the repository and run the bootstrap script (automatically installs `git` and `ansible` if missing):

```bash
git clone https://github.com/su6i/ansible-devops-workstation.git
cd ansible-devops-workstation
chmod +x bootstrap.sh
```

### Usage Examples

* **Full Desktop / macOS Setup (default):**
```bash
./bootstrap.sh
```

* **Headless Linux Server (skip GUI & fonts):**
```bash
./bootstrap.sh --skip-tags "gui,fonts"
```

* **Full Setup + Optional DevOps Tools (`kubectl`, `terraform`, `ansible-lint`):**
```bash
./bootstrap.sh --tags "all,devops_extra"
```

* **Run a Specific Role Only (e.g., Neovim):**
```bash
./bootstrap.sh --tags "neovim"
```

## Post-Installation

1. Restart your terminal or run `exec zsh`.
2. Run `p10k configure` to customize your prompt.
3. Launch `nvim` and wait ~1–2 minutes on first start while `lazy.nvim` and `Mason` install plugins and LSP servers.
