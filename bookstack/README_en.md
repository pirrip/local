# BookStack

**BookStack** is a simple, self-hosted, easy-to-use platform for organising and storing information, structured as Shelves → Books → Chapters → Pages.

## Features

- WYSIWYG and Markdown editors
- Page revisions and full-text search
- Role-based permissions down to page level
- LDAP, SAML2, OIDC login and multi-factor authentication
- Built-in draw.io diagrams; export to PDF/HTML/Markdown
- Multi-language UI

## Before installing

1. Install **MySQL** or **MariaDB** from the 1Panel App Store first.
2. Set **External URL** to the exact address users will open in the browser (e.g. `https://wiki.example.com`, no trailing slash). A wrong value breaks styles and redirects.
3. To use a domain, create a reverse proxy site in 1Panel pointing to `http://127.0.0.1:<port>` and enable HTTPS.

## Default login

- Email: `admin@admin.com`
- Password: `password`

> Change both immediately after first login.

## Notes

- Data (uploads, config, `APP_KEY`) lives in `data/`. `data/app_key.env` is generated on install — back it up; without it sessions and MFA secrets cannot be decrypted.
- After changing the URL, update stored links from the container shell:
  `php /app/www/artisan bookstack:update-url <old-url> <new-url>`

## Links

- Website: https://www.bookstackapp.com/
- Docs: https://www.bookstackapp.com/docs/
- GitHub: https://github.com/BookStackApp/BookStack
