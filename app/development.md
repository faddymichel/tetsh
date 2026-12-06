I want to develop a very minimal progressive web app.
Tell me what files do we need to get started?
The PWA must be dependancy-free.

## Minimal dependency-free PWA: files to start with

At the absolute minimum you need these files:

1) **index.html** — your app shell (HTML + optional inline CSS/JS)
2) **manifest.webmanifest** — PWA metadata (name, icons, colors, start URL)
3) **sw.js** — a Service Worker to enable offline caching
4) **icons/** — at least one app icon (preferably multiple sizes)

Optional but commonly added:

- **style.css** — keep CSS separate
- **app.js** — keep JS separate
- **offline.html** — fallback page when a request can’t be satisfied
- **favicon.ico** — browser tab icon

### Typical minimal structure

```
/
  index.html
  manifest.webmanifest
  sw.js
  /icons
    icon-192.png
    icon-512.png
```

### Notes for “dependency-free”

- Use only plain HTML/CSS/JS (no frameworks, build steps, or package managers).
- Host over **HTTPS** (or `localhost`) for Service Worker support.

