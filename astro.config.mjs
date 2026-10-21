// @ts-check
import { defineConfig } from 'astro/config';

// Where the site is published. GitHub Pages serves a repository named "watchit-site" at
// https://charlesweinberg.github.io/watchit-site/, so `base` is the repository's name.
// With a domain of your own later: set `site` to it (e.g. 'https://watchit.app'), delete `base`,
// and add public/CNAME holding the domain.
export default defineConfig({
  site: 'https://charlesweinberg.github.io',
  base: '/watchit-site',
  // Keeps a space between words and links written on separate lines, as HTML does.
  compressHTML: true,
});
