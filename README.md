# bochoapps.com

The front of [bochoapps.com](https://bochoapps.com/): home page (English and Spanish), Workshop, and what every page shares (`style.css`, `fonts/`, `theme.js`). GitHub Pages publishes it on every push to `main`.

Each app has its own repo, published by itself in its own folder:

| Address | Repo |
|---|---|
| `/tantealo/` | [tantealo](https://github.com/BochoApps/tantealo) |
| `/touchit/` | [touchit](https://github.com/BochoApps/touchit) |
| `/wallpaperheaven/` | [wallpaperheaven](https://github.com/BochoApps/wallpaperheaven) |
| `/eerieforest/` | [eerieforest](https://github.com/BochoApps/eerieforest) |

`.well-known/assetlinks.json` stays here because Android looks for it at the root of the domain. `tantealo-app/`, `es/tantealo-app/`, `es/touchit/` and `es/wallpaperheaven/` only redirect to the new addresses. The home page uses each app's `img/og.jpg` and `img/icon.webp` (Tantealo: `img/card.jpg`, `img/card-es.jpg` and `img/home-icon.webp`).

## Publishing

Edit the HTML, commit and `git push`: it is live in a minute or two. There is nothing to build. To go back, `git revert <commit>` and push.

- Every page has an English and a Spanish version (`workshop/` ↔ `es/taller/`): change both.
- A new page also goes in `sitemap.xml`, whichever repo it is in.
- `style.css`, `fonts/` and `theme.js` are used by the pages of every app: check them all after changing one.
- `ads.txt`, `app-ads.txt` and `.well-known/assetlinks.json` keep the ads and the apps' links working: don't move them.
