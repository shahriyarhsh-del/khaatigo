# KhaatiGo
Bangla storefront and protected order management system.

Production: https://khaatigo.flowygate.chatgpt.site/
The production runtime is a Cloudflare-compatible Worker with a D1 database.
GitHub stores source code; GitHub Pages is not used for the commercial checkout.

## Deployment
- Provision a Cloudflare-compatible D1 database and bind it as DB.
- Apply 0000_orders.sql (split at the statement-breakpoint comment).
- Deploy worker.js and assets.js as a Worker module.
- Set ADMIN_KEY as a secure runtime secret, never commit it.
- assets.js embeds the storefront assets and must be regenerated after HTML changes.
- Customer data resides in the private database, not this repository.
- /api/price is public; /api/orders accepts validated guest orders.
- /admin requires the admin key to retrieve orders or update prices/status.
- Email notifications require an independently configured provider; not enabled by this source.
