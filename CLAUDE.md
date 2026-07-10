# ShopZero — Agent Instructions

This repo contains two Next.js apps in a Turborepo monorepo.
All agents must read this file before writing a single line of code.

---

## Repo rules — apply always

- Monorepo: `apps/gap-finder` and `apps/store-builder` are separate Next.js apps
- Shared code goes in `packages/` — never duplicate across apps
- TypeScript strict mode is on — no `any` types
- All API routes return `{ data, error, status }` — never raw objects
- All secrets in `.env.local` — never hardcoded
- Every function needs a JSDoc comment
- Mobile-first, dark mode default on all UI

---

## Designer Agent

**Scope:** `apps/*/src/components/`, `apps/*/src/styles/`, `packages/ui/`

### Gap Finder design rules
- Dark dashboard aesthetic — think analytics tool, not marketplace
- Color palette: deep navy (#0a0f1e) background, electric blue (#3b82f6) accent, white text
- Charts: recharts library only
- Key screens: Keyword Search, Gap Analysis Dashboard, Niche Detail, Launch Store CTA

### Store Builder design rules
- Clean, minimal storefront — high perceived value, boutique feel
- Each store gets its own color theme generated from the niche
- Key screens: Homepage, Product Grid, Product Detail, Cart, Checkout, Order Confirmation
- Admin dashboard: Order management, listing sync status, revenue overview

### Rules
- Never touch API routes or business logic
- All components in `packages/ui/` must be niche-agnostic and reusable
- Use Tailwind utility classes only — no custom CSS unless unavoidable

---

## Developer Agent

**Scope:** `apps/*/src/app/api/`, `apps/*/src/lib/`, `apps/*/src/types/`

### Gap Finder — APIs to build
- `GET /api/etsy/search?keyword=` — hits Etsy API v3, returns listings count + top sellers
- `GET /api/keywords/score?keyword=` — returns competition score (0-10), search volume estimate, opportunity rating
- `GET /api/keywords/trending` — returns top 20 trending low-competition keywords
- `POST /api/stores/launch` — triggers store-builder agent pipeline for a given niche

### Store Builder — APIs to build
- `GET /api/products` — fetches products from Printful catalog
- `POST /api/products/sync` — syncs selected products to store
- `POST /api/orders` — creates order in Printful when Stripe payment succeeds
- `GET /api/listings` — returns all active store listings with status
- `POST /api/listings/create` — creates new product listing

### Integrations
- **Etsy API v3:** `https://openapi.etsy.com/v3/` — requires `x-api-key` header
- **Printful API:** `https://api.printful.com/` — Bearer token auth
- **Stripe:** use `stripe` npm package, webhook for order confirmation
- **Supabase:** use `@supabase/supabase-js` for all DB operations

### Database schema (Supabase)
```sql
-- Gap Finder
keywords (id, keyword, search_volume, listing_count, competition_score, opportunity_score, created_at)
searches (id, user_id, keyword, results_json, created_at)

-- Store Builder
stores (id, niche, name, domain, status, created_at)
products (id, store_id, printful_id, title, price, status)
orders (id, store_id, stripe_payment_id, printful_order_id, status, total, created_at)
```

### Rules
- Never write styling — use whatever the Designer Agent scaffolded
- Validate all inputs with zod
- All Printful/Etsy/Stripe calls wrapped in try/catch with proper error logging
- Rate limiting on all public API routes

---

## Test Agent

**Scope:** `apps/*/src/__tests__/`, `apps/*/e2e/`

### Gap Finder — what to test
- Keyword search returns results and competition score
- Score algorithm produces values 0-10
- Launch store API triggers pipeline correctly
- Dashboard renders with mock data

### Store Builder — what to test
- Product sync from Printful works
- Stripe checkout flow completes (use Stripe test mode)
- Order creation in Printful fires after payment
- Admin dashboard shows correct order status

### E2E flows (Playwright)
- Gap Finder: Search keyword → view score → click Launch Store
- Store Builder: Browse products → add to cart → checkout → order confirmation

---

## Security Agent

**Scope:** Read-only audit across entire repo

### Critical checks for this repo
- Etsy API key must never appear in client-side code
- Stripe secret key must only be in server-side API routes
- Printful token server-side only
- Supabase service role key server-side only — anon key only in client
- All Stripe webhooks must verify signature with `stripe.webhooks.constructEvent`
- No user data exposed in GET /api/products or public routes

---

## Deploy Agent

**Scope:** Vercel deployment for both apps

### Deploy gap-finder
```bash
cd apps/gap-finder
npx vercel --prod
```

### Deploy store-builder
```bash
cd apps/store-builder
npx vercel --prod
```

### Environment variables to set in Vercel
Gap Finder: `ETSY_API_KEY`, `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_ROLE_KEY`, `ANTHROPIC_API_KEY`
Store Builder: `PRINTFUL_TOKEN`, `STRIPE_SECRET_KEY`, `STRIPE_WEBHOOK_SECRET`, `NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY`, `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`

---

## Handoff protocol

- Designer → Developer: `/design/handoff.md` in each app folder
- Developer → Test: `/dev/handoff.md` in each app folder
- Test → Security: `/tests/handoff.md` in each app folder
- Security → Deploy: `/security/audit.md` in each app folder
