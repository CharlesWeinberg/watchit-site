# WatchIt website

The promo site for WatchIt. It's built with [Astro](https://astro.build) and published to GitHub Pages.

It's at **https://getwatchit.app**, from the public repository `CharlesWeinberg/watchit-site`.

## Putting it online (once)

The site goes in its own **public** repository called `watchit-site`. GitHub Pages is free only for public
repositories, and the app's own code stays private in `WatchIt`.

The quickest way is to tell Claude "publish the site" and it runs the steps below. To do it yourself, type these in
Claude Code; the `!` runs each one in your terminal:

1. **Create the repository and upload the site:**

   ```
   ! cd ~/code/watchit-site && gh repo create watchit-site --public --source . --push
   ```

2. **Turn on GitHub Pages, published by GitHub Actions:**

   ```
   ! gh api -X POST repos/CharlesWeinberg/watchit-site/pages -f build_type=workflow
   ```

   Or by hand: open the repository on github.com, go to **Settings › Pages**, and under **Build and deployment** set
   **Source** to **GitHub Actions**.

3. **Publish:**

   ```
   ! gh workflow run deploy.yml -R CharlesWeinberg/watchit-site
   ```

   The upload in step 1 starts a publish too, but that one fails because Pages wasn't on yet. This run is the one that
   counts. It takes a minute or two. Progress shows in the repository's **Actions** tab.

4. **Open https://getwatchit.app**

After that, every change pushed to `main` is published by itself.

## Before launch

- [x] **Contact email:** `contactEmail` in `src/site.ts`, support@getwatchit.app. The footer and the privacy page use it.
- [x] **Privacy date:** `updated` at the top of `src/pages/privacy.astro`.
- [ ] **App Store link:** once WatchIt is live, put its App Store address in `appStoreUrl` in `src/site.ts`. "Try the
      beta" then becomes the App Store link, and the beta section at the foot of the front and features pages goes back
      to Get WatchIt. Until then, beta requests go by email to `betaEmail` in the same file. Apple asks that its official "Download on the App Store" badge be used for it:
      https://developer.apple.com/app-store/marketing/guidelines/
- [ ] **Check the features:** the site shows everything built so far, including some not yet tried on a real phone
      (see `TODO.md` in the app). Take out anything that won't be in the first release.
- [x] **Your own domain:** getwatchit.app, named in `public/CNAME` and as `site` in `astro.config.mjs`.

## Changing the site

| What | Where |
| --- | --- |
| Front page | `src/pages/index.astro` |
| Features page: every feature, Free and Pro, questions | `src/pages/features.astro` |
| Privacy page | `src/pages/privacy.astro` |
| Support page (App Store Connect's support URL) | `src/pages/support.astro` |
| Name, tagline, App Store link, contact email | `src/site.ts` |
| Colours, type and spacing | `src/styles/site.css` |
| The rolling recording and live watch on the front page | `src/components/Tape.astro` |
| The drawn watch screens (Save, review, trim) | `src/components/WatchScreen.astro`, inside `Watch.astro` |
| Header, footer and "Get WatchIt" | `src/components/Header.astro`, `Footer.astro`, `GetWatchIt.astro` |
| Phone screenshots on the features page | `src/assets/shots/` (replace a file with one of the same name) |
| Picture shown when the link is shared | `public/og.png` (1200 × 630), taken from the front page |

Every watch on the site is drawn in code rather than captured, so it always shows the watch app as it is now. When
the watch app changes, change `WatchScreen.astro`, `WatchTagOffer.astro` and `WatchTagList.astro` to match.

The screenshots come from the app running in the simulator, with the skate footage standing in for the camera. The
test that took them is kept in the app's repository at `Design/StoreCapture/WebsiteCaptureTests.swift.txt`.

### Seeing changes before they go live

This needs Node.js 22.22 or newer (the Mac has 19, which is too old). Install the current LTS version from
https://nodejs.org, then:

```
npm install      # once
npm run dev      # then open http://localhost:4321/
npm run build    # checks the whole site builds, into dist/
```
