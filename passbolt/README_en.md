## Introduction

Passbolt is an open-source, OpenPGP-based password manager built for teams. Every secret is encrypted with each member's own key, so the server only stores ciphertext. Teams share server logins, API keys and other credentials by folder or group.

## Features

- End-to-end encryption: keys are generated and kept in the browser extension; the server cannot decrypt anything.
- Fine-grained sharing permissions by user, group and folder.
- Browser extensions, desktop and mobile apps with autofill.
- REST API and CLI for automation.

## Before installing

1. Install **MariaDB** or **MySQL 8** from the App Store first.
2. The browser extension requires **HTTPS**. Create a reverse-proxy website in 1Panel pointing to `http://127.0.0.1:<HTTP port>`, issue a certificate, and set **APP URL** to `https://your-domain` (no trailing `/`).

## Create the first administrator

After installation, open a terminal in the Passbolt container (1Panel → Containers) and run:

```bash
su -m -c "/usr/share/php/passbolt/bin/cake passbolt register_user -u admin@example.com -f Admin -l User -r admin" -s /bin/sh www-data
```

The command prints a registration link; open it in your browser to finish setup.

## Email

Inviting members and account recovery depend on email. Fill in your SMTP settings in `config.env` in the install directory, remove the leading `#`, then rebuild the app.

## Backups

Always back up `data/gpg` (the server OpenPGP key) in the install directory together with the database. If the server key is lost, existing users can no longer sign in.

## Health check

```bash
su -s /bin/bash -c "/usr/share/php/passbolt/bin/cake passbolt healthcheck" www-data
```
