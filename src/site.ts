// Things said in more than one place on the site, to change in one.

export const site = {
  name: 'WatchIt',
  tagline: 'Always rolling. Keep the good ones.',
  description:
    'WatchIt keeps your iPhone filming. When something great happens, tap Save on your Apple Watch to keep the good stuff. Review, trim, tag and edit, all in one app.',
  // Shown on the "App Store" buttons until there's a real link. When the app is live, put its App Store
  // address in `appStoreUrl` and the buttons become links.
  appStoreUrl: '',
  // The address people write to for help and privacy questions.
  contactEmail: 'support@getwatchit.app',
  // How long a save is on the front page's watch to start with, which its − and + change from there.
  demoSeconds: 5,
};

/** A path on this site, with the folder GitHub Pages serves it from in front. */
export function url(path = ''): string {
  const base = import.meta.env.BASE_URL.replace(/\/$/, '');
  return `${base}/${path.replace(/^\//, '')}`;
}
