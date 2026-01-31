
# Fedora Configuration & Dotfiles

This repository contains my personal Fedora Linux configuration and a bootstrap script to quickly reproduce my development environment on a fresh system.

## Structure

```text
bash/        → Bash shell configuration  
code/        → VS Code user settings  
fastfetch/   → Fastfetch configuration  
kitty/       → Kitty terminal configuration  
packages/    → Manually curated package list  
dnf/         → DNF-related references  
scripts/     → Bootstrap automation  
```

## Purpose

- Keep configuration files version-controlled
- Enable fast, repeatable Fedora setup
- Avoid manual reconfiguration after reinstall
- Separate user-level configs from system files

## Usage

```bash
git clone https://github.com/Sahithyan04/Dotfiles_and_config__fedora.git
cd configs_fedora
chmod +x scripts/bootstrap.sh
./scripts/bootstrap.sh
```

Log out and log back in after execution (required for Docker group changes).

## Notes

- User-level configuration only
- No secrets or credentials tracked
- Safe to re-run the bootstrap script

## Supported Platform

- Fedora (KDE spin)
