# Protecting Silkwood Hotels (so a hack doesn’t happen again)

Silkwood is a **static website** (HTML/CSS/JS only). It does **not** need PHP.  
The last incident happened because someone got into hosting (usually **stolen FTP / cPanel password**) and uploaded malware.

## Do these now (most important)

### 1. Lock down access
- Change **cPanel / hosting**, **FTP**, **email**, and **domain registrar** passwords
- Use **long unique passwords** (password manager)
- Turn on **2FA** everywhere it is offered (GitHub, hosting, email)
- Delete unused FTP accounts
- Prefer **SFTP / FTPS** over plain FTP if the host supports it

### 2. Deploy only from GitHub
- Do **not** edit the live site by hand in File Manager for normal updates
- Push from GitHub Desktop → GitHub Action deploys a **clean** copy
- That way junk files get wiped when you deploy

### 3. Ask the host to harden the account
Email/support ticket (copy/paste):

> Please for silkwoodhotels.com:
> 1. Malware scan the whole hosting account  
> 2. Disable PHP in the web root (static HTML site only)  
> 3. Set `autoindex off` (no directory listings)  
> 4. Apply our nginx rules from `nginx-clean-urls.conf`  
> 5. Confirm only our deploy/FTP user can write to public_html  

### 4. Keep PHP off the site
This repo has **no `.php` files**.  
Server rules now block `.php` and similar uploads from running (see `.htaccess` + `nginx-clean-urls.conf`).  
**Nginx rules must be applied by the host** — `.htaccess` alone is ignored on nginx.

### 5. Monthly check (5 minutes)
Open File Manager → web root. You should **only** see things like:
- `index.html`, other `.html` pages
- `assets/`, `css/`, `js/`, `images/`
- `.htaccess`

**Delete immediately** if you ever see:
- `*.php`, `wpas.php`, `upd.php`, `admin.php`
- folders like `1337_DATA`, `yanz`, `sym404`, random short names
- `wpass.txt` or password dumps

### 6. Extra protection (recommended)
- Enable hosting **Imunify / malware scanner** if available
- Put the site behind **Cloudflare** (free) for WAF + DDoS basics
- Never share FTP passwords in WhatsApp/email
- Keep your PC clean (malware on your computer can steal FTP passwords)

## What already helps in this repo
| Protection | Where |
|---|---|
| No directory listing | `.htaccess` (`Options -Indexes`), nginx `autoindex off` |
| Block PHP / script execution | `.htaccess` + nginx deny rules |
| Security headers | `.htaccess` + nginx |
| Clean deploy wipe | `.github/workflows/deploy.yml` |
| Cache / versioning | `?v=` stamps + no-cache HTML |

## If it happens again
1. Change all passwords immediately  
2. Delete malware files / wipe web root  
3. Re-upload or re-run GitHub deploy from this clean repo  
4. Ask host for a malware scan + how they got in  
