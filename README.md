
# Fedora Configuration & Dotfiles

This repository contains my personal Fedora Linux configuration and a bootstrap script to quickly reproduce development environment on a fresh system.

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


## Usage

```bash
git clone https://github.com/Sahithyan04/Dotfiles_and_config__fedora.git
cd configs_fedora
chmod +x scripts/bootstrap.sh
./scripts/bootstrap.sh
```

Log out and log back in after execution.



## Supported Platform

- Fedora - KDE spin
