# developer-keepsafe

Developer site for the KeepSafe Intelligence SDK.

## Live sites

- https://developer.keepsafe.ai
- https://api.jonathanhays.ai
- https://support.keepsafe.ai

## Local structure

- `index.html` - static developer landing page
- `support.html` - static support landing page
- `assets/` - local site assets used by the pages

## Deployment

Current live deployments are served by Caddy from:

- `/var/www/api-jonathanhays-ai`
- `/var/www/support-keepsafe-ai`

Manual deploy examples:

```bash
sudo rsync -a --delete ./ /var/www/api-jonathanhays-ai/
sudo rsync -a --delete ./ /var/www/support-keepsafe-ai/
```
