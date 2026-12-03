# AliasVault

AliasVault is an open source, end-to-end encrypted, self-hosted password and email alias manager.
It ships a web app, browser extensions (Chrome, Firefox, Edge, Safari) and iOS / Android apps, and lets you create a unique email alias per website and receive those emails right inside AliasVault.

## Access

- Web app: `http://SERVER_IP:WEB_PORT/` (create your account here)
- Admin panel: `http://SERVER_IP:WEB_PORT/admin`
- API: `http://SERVER_IP:WEB_PORT/api` (server URL for the browser extension and mobile apps)

## HTTPS (required)

This container does not provide TLS itself. HTTPS is required when using the web app from any address other than `localhost`, and for the mobile apps.

1. In 1Panel go to **Websites → Create → Reverse Proxy**, add your domain and proxy to `http://127.0.0.1:WEB_PORT`.
2. Issue a publicly trusted certificate (e.g. Let's Encrypt). The mobile apps reject self-signed certificates.
3. The admin panel uses WebSockets, so the `Upgrade` header must be forwarded.

## Create the admin account

No admin account exists by default. Open a terminal for the container (or SSH) and run:

```bash
docker exec -it <container name> aliasvault reset-admin-password -y
docker restart <container name>
```

Log in to `/admin` as `admin` with the printed password.

## Receive email on your own domain (optional)

1. A public IPv4 address with ports 25 and 587 reachable (some residential ISPs block 25).
2. DNS for `example.com`:
   - `mail` A record → server IP
   - `@` MX record (priority 10) → `mail.example.com`
3. Put `example.com` in **Private Email Domains** in the app settings and rebuild the app.

If left empty, aliases use public SpamOK domains, with limited privacy.

## Data

Everything is stored under `data/` in the app folder: `database`, `secrets`, `logs`, `certificates`. **Losing `secrets` makes the data unrecoverable**, so back it up together with the database.

## Links

- Website: https://www.aliasvault.com/
- Docs: https://docs.aliasvault.com/
- GitHub: https://github.com/aliasvault/aliasvault
