# Warpgate

Warpgate 是一个无需客户端软件的透明堡垒机 / PAM，支持 SSH、HTTPS、Kubernetes、MySQL、PostgreSQL 等协议，提供会话录像、审计、TOTP 与 OIDC 单点登录。

## 访问

- Web 管理界面：`https://<服务器IP>:<Web 管理端口>/@warpgate`（默认自签名证书，请在浏览器中信任）
- 用户名：`admin`，密码为安装时填写的管理员密码
- SSH 连接示例：`ssh <用户名>:<目标名>@<服务器IP> -p <SSH 端口>`

## 说明

- 首次安装时 `scripts/init.sh` 会运行一次 `warpgate unattended-setup` 生成 `data/warpgate.yaml`，之后修改面板中的管理员密码不会生效，请在 Web 界面中修改。
- 端口映射可在面板中修改；容器内监听端口固定为 8888 / 2222 / 33306 / 55432。
- Kubernetes、VNC、RDP 监听默认关闭，如需启用请编辑 `data/warpgate.yaml` 并在 `docker-compose.yml` 中添加端口映射。
- 1Panel 的“访问”按钮使用 http 协议，而 Warpgate 只提供 HTTPS，请手动使用 `https://` 打开。

---

# Warpgate (English)

Transparent SSH, HTTPS, Kubernetes, MySQL and PostgreSQL bastion host that needs no client-side software. Sessions are recorded and can be replayed in the web UI.

- Web UI: `https://<server-ip>:<web-port>/@warpgate` (self-signed certificate by default)
- Login: `admin` / the admin password entered at install time
- SSH: `ssh <user>:<target>@<server-ip> -p <ssh-port>`

The admin password and external host are applied only on first install (via `scripts/init.sh`). Change them later in the web UI or in `data/warpgate.yaml`.
