# Premium Shoshya | প্রিমিয়াম শস্য
Bangla storefront and protected order management system (formerly KhaatiGo).

**Live Cloudflare Pages address (existing):** [khaatigo.pages.dev](https://khaatigo.pages.dev/)

**Admin dashboard:** [khaatigo.pages.dev/admin](https://khaatigo.pages.dev/admin)

**ChatGPT Site deployment:** [Premium Shoshya](https://khaatigo.flowygate.chatgpt.site/). These environments may have separate runtime databases; do not assume their orders are synchronized.

## Hosting and automatic deployment
- main contains the application and deploys the Cloudflare Worker (khaatigo).
- pages deploys Cloudflare Pages at the public address above and forwards requests to the Worker through the STORE service binding.
- Pages and the Worker share one D1 database and admin authentication.
- Keep Pages proxy configuration on pages. GitHub Pages is not used for commercial checkout.

## Deployment
- Provision a Cloudflare-compatible D1 database and bind it as DB.
- Apply 0000_orders.sql (split at the statement-breakpoint comment).
- Deploy worker.js and assets.js as a Worker module.
- Set ADMIN_KEY as a secure runtime secret, never commit it.
- assets.js embeds storefront assets and must be regenerated after HTML changes.
- Customer data resides in the private database, not this repository.
- /api/price is public; /api/orders accepts validated guest orders.
- /admin requires the admin key to retrieve orders or update prices/status.
- Email notifications require an independently configured provider; not enabled by this source.
