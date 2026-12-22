## Introduction

**Semaphore UI** is an open-source web UI for running and managing Ansible, Terraform, OpenTofu and Bash tasks.

- Manage repositories, inventories, variables and SSH keys from the browser
- Run tasks on demand or on a schedule
- Watch live output and keep run history
- Per-user and per-project permissions

## After installation

1. Open `http://<server-ip>:<port>` and sign in with the admin account you set during installation.
2. To expose it publicly, put it behind a 1Panel reverse proxy with HTTPS instead of opening the port directly.
3. Semaphore connects to managed servers over SSH, so allow SSH from this server's IP on the targets. To manage this same host, use the host IP, not `localhost`.

## Data

- `data/config` — configuration (config.json)
- `data/db` — SQLite database
- `data/secrets/access_key_encryption` — key that encrypts stored SSH keys and passwords. **Back it up; without it stored credentials cannot be decrypted.**
