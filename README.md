# Kalender

A printable monthly calendar for German users, running entirely in the browser.

**Live:** https://kalender.jinxi.de

## Features

- A4 calendar pages, portrait or landscape, for a single month or a whole year (print or save as PDF)
- Birthday list loaded from a `Geburtstage.txt` file, with optional age display
- Public holidays (*Feiertage*) for every German state, calculated offline
- School holidays (*Ferien*) loaded from [OpenHolidays API](https://openholidaysapi.org)
- Adjustable fonts, colours, lines and footer

All data (birthdays, settings, loaded holidays) is stored only in the visitor's browser (`localStorage`); nothing is sent to the server.

## Project layout

| Path | Purpose |
|---|---|
| `site/` | The files that are published (`index.html`, `Kalender.ico`) |
| `deploy.sh` | Copies `site/` to the web server folder `/var/www/kalender` |

## Workflow

```bash
# 1. edit site/index.html (VS Code Remote-SSH or Claude)
# 2. save a version
git add -A && git commit -m "Describe the change"
git push
# 3. publish
./deploy.sh
```

The site is served by [Caddy](https://caddyserver.com) with automatic HTTPS.
