// @ts-check
import { defineConfig } from 'astro/config';

// Where the site is published: GitHub Pages, at the site's own domain, which public/CNAME also names.
export default defineConfig({
  site: 'https://getwatchit.app',
  // Keeps a space between words and links written on separate lines, as HTML does.
  compressHTML: true,
});
