// Things said in more than one place on the site, to change in one.

export const site = {
  name: 'WatchIt',
  tagline: 'Always rolling. Keep the good ones.',
  description:
    'WatchIt keeps your iPhone filming. When something great happens, tap your Apple Watch and the last few seconds are saved. Review, trim, tag and edit, all in one app.',
  // Shown on the "App Store" buttons until there's a real link. When the app is live, put its App Store
  // address in `appStoreUrl` and the buttons become links.
  appStoreUrl: '',
  // TODO before launch: the address people write to for help and privacy questions.
  contactEmail: 'hello@example.com',
};

/** A path on this site, with the folder GitHub Pages serves it from in front. */
export function url(path = ''): string {
  const base = import.meta.env.BASE_URL.replace(/\/$/, '');
  return `${base}/${path.replace(/^\//, '')}`;
}
