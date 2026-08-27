# Hermes Gmail & Calendar OAuth branding site

Public Google OAuth homepage and privacy policy for the owner-operated Hermes Gmail and Calendar helper.

## Pages

- `index.html` — OAuth app homepage
- `privacy.html` — privacy policy URL for Google OAuth branding

## Reversal

To permanently remove the public site and its GitHub Pages URL, run locally:

```bash
./scripts/delete-site.sh
```

The script is deliberately restricted to the exact repository and requires the full repository name to be typed before deletion. It deletes the GitHub repository but retains this local folder.
