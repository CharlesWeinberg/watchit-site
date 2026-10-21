# WatchIt website

The promo site for WatchIt. It's built with [Astro](https://astro.build) and published to GitHub Pages.

Once it's live, the address is **https://charlesweinberg.github.io/watchit-site/**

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

4. **Open https://charlesweinberg.github.io/watchit-site/**

After that, every change pushed to `main` is published by itself.

## Before launch

- [ ] **Contact email:** set `contactEmail` in `src/site.ts`. The footer and the privacy page use it.
- [ ] **Privacy date:** set `updated` at the top of `src/pages/privacy.astro`.
- [ ] **App Store link:** once WatchIt is live, put its App Store address in `appStoreUrl` in `src/site.ts`. "Coming
      soon" then becomes a link. Apple asks that its official "Download on the App Store" badge be used for it:
      https://developer.apple.com/app-store/marketing/guidelines/
- [ ] **Check the features:** the site shows everything built so far, including some not yet tried on a real phone
      (see `TODO.md` in the app). Take out anything that won't be in the first release.
- [ ] **Your own domain (optional):** buy one, then follow "Change your GitHub URL to a custom domain" in
      https://docs.astro.build/en/guides/deploy/github/ and change `site` and `base` in `astro.config.mjs`.

## Changing the site

| What | Where |
| --- | --- |
| Words on the main page | `src/pages/index.astro` |
| Privacy page | `src/pages/privacy.astro` |
| Name, tagline, App Store link, contact email | `src/site.ts` |
| Colours and fonts | `src/styles/global.css` |
| Screenshots | `src/assets/shots/` (replace a file with one of the same name) |
| Picture shown when the link is shared | `public/og.png` (1200 × 630) |

The screenshots come from the app running in the simulator, with the skate footage standing in for the camera. The
test that took them is kept in the app's repository at `Design/StoreCapture/WebsiteCaptureTests.swift.txt`.

### Seeing changes before they go live

This needs Node.js 22.22 or newer (the Mac has 19, which is too old). Install the current LTS version from
https://nodejs.org, then:

```
npm install      # once
npm run dev      # then open http://localhost:4321/watchit-site/
npm run build    # checks the whole site builds, into dist/
```
