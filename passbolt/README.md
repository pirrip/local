## 产品介绍

Passbolt 是一款基于 OpenPGP 的开源团队密码管理器。每条密码都用成员自己的私钥加密，服务器只保存密文，团队可以按文件夹或用户组共享服务器账号、API 密钥等凭据。

## 主要功能

- 端到端加密：密钥在浏览器插件中生成和保存，服务器无法解密。
- 按用户、用户组、文件夹精细控制共享权限。
- 提供浏览器插件、桌面端和移动端，支持自动填充。
- 提供 REST API 和 CLI，便于集成自动化流程。

## 安装前准备

1. 在应用商店先安装 **MariaDB** 或 **MySQL 8**。
2. 浏览器插件要求 **HTTPS**。建议在 1Panel「网站」中创建反向代理，指向 `http://127.0.0.1:<HTTP 端口>` 并申请证书，然后把「外部地址」填写为 `https://你的域名`（结尾不要加 `/`）。

## 创建第一个管理员

安装完成后，在 1Panel「容器」中打开 Passbolt 容器的终端，执行：

```bash
su -m -c "/usr/share/php/passbolt/bin/cake passbolt register_user -u admin@example.com -f Admin -l User -r admin" -s /bin/sh www-data
```

命令会输出一个注册链接，在浏览器中打开即可完成设置。

## 邮件通知

邀请新成员、找回账户都依赖邮件。在安装目录的 `config.env` 中填写 SMTP 信息，去掉行首的 `#`，然后重建应用。

## 数据备份

请务必备份安装目录下的 `data/gpg`（服务器 OpenPGP 密钥）和数据库。丢失服务器密钥后，现有用户将无法登录。

## 健康检查

```bash
su -s /bin/bash -c "/usr/share/php/passbolt/bin/cake passbolt healthcheck" www-data
```
