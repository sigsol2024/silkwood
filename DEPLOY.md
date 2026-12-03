# Deploy Silkwood (auto-clean on push)

Pushing to `main` runs a GitHub Action that:

1. **Deletes everything** in your live web folder (malware, renamed `index.html0`, junk PHP, etc.)
2. **Uploads only the real site** from this repo (HTML, CSS, JS, images, assets, `.htaccess`)

## One-time setup (required)

### 1. Change hosting passwords first
If the site was hacked, **change FTP / cPanel / hosting passwords** before deploying, or malware can return.

### 2. Add GitHub Secrets
Repo → **Settings** → **Secrets and variables** → **Actions** → **New repository secret**:

| Secret | Example | Notes |
|--------|---------|--------|
| `FTP_SERVER` | `ftp.yourhost.com` | From cPanel → FTP Accounts |
| `FTP_USERNAME` | your FTP user | |
| `FTP_PASSWORD` | ******** | New password after the hack |
| `FTP_SERVER_DIR` | `public_html/` | Folder that shows `index.html` for silkwoodhotels.com. **Must end with `/`**. Often `public_html/` or `./` |

Optional: `FTP_PROTOCOL` = `ftps` or `ftps-legacy` if plain FTP fails.

### 3. Confirm the folder
In cPanel File Manager, open the folder that currently shows `about.html`, `wpas.php`, etc.  
That folder name is what goes in `FTP_SERVER_DIR` (usually `public_html/`).

## Deploy

```text
git add .
git commit -m "Deploy clean Silkwood site"
git push origin main
```

Or in GitHub Desktop: commit → push.

Then open the repo → **Actions** tab and watch **Deploy website**.

You can also run it manually: **Actions** → **Deploy website** → **Run workflow**.

## What gets removed on the server
Anything not in the clean upload, including for example:

- `35.php`, `admi.php`, `admin.php`, `upd.php`, `wpas.php`, `wpass.txt`
- `1337_DATA/`, `yanz/`, `sym404/`, `symconfig/`, `symvhosts/`
- Broken `index.html0` (replaced by real `index.html`)

## What does **not** get uploaded
Dev-only folders stay off the live site: `tools/`, `tmp/`, `.github/`, `*.md`, `reference_designs/`, etc.

## After deploy
1. Visit https://silkwoodhotels.com/ — you should see the hotel site, not “Index of /”
2. Ask your host to malware-scan the account
3. Keep nginx/Apache clean-URL rules in place (see `CLEAN-URLS.md`)
4. On **nginx**, also apply `autoindex off;` from `nginx-clean-urls.conf` so folder listings never appear

## If you still see an old “Index of /” page
The live site may already be fixed while your PC is stuck on old DNS/cache:

1. Confirm `index.html` exists in File Manager (web root)
2. Open: `https://silkwoodhotels.com/?v=fresh`
3. In PowerShell: `ipconfig /flushdns`
4. Try phone mobile data (not Wi‑Fi)
5. Ask host to purge any CDN / server cache
