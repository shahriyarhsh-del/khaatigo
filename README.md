# Premium Shoshya | প্রিমিয়াম শস্য
Bangla storefront and protected order management system (formerly KhaatiGo).

**Live Cloudflare Pages address:** [premiumshoshya.pages.dev](https://premiumshoshya.pages.dev/)

**Admin dashboard:** [premiumshoshya.pages.dev/admin](https://premiumshoshya.pages.dev/admin)

**ChatGPT Site deployment:** [Premium Shoshya](https://premiumshoshya.flowygate.chatgpt.site/). These environments may have separate runtime databases; do not assume their orders are synchronized.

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

## Inventory
- GET /api/products exposes live catalog stock and price; admin can add or edit product price, stock, status.
- Orders atomically reserve known stock; cancellation restores reserved quantities. Unknown initial stock is not invented.
- Existing orders and egg prices are preserved; inventory schema initializes additively on first API call.
- Each product has configurable minimum order quantity (default 1); enforced by server.
