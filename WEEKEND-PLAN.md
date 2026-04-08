# ShopZero — Weekend Build Plan

**Goal:** Prove the agent pipeline end-to-end by building Gap Finder and launching a live dropship store.

---

## Before the weekend — done by Vincent

- [x] Repo created and scaffolded on GitHub
- [ ] Create free accounts (takes 20 min total):
  - Supabase: https://app.supabase.com
  - Printful: https://www.printful.com
  - Stripe: https://dashboard.stripe.com
  - Etsy Developer: https://www.etsy.com/developers/register
  - Vercel: https://vercel.com
- [ ] Add all API keys to both `.env.local` files
- [ ] Mac Mini set up with Jarvis + Claude Code running

---

## Day 1 — Gap Finder (Saturday)

### Morning — find the niche (2 hrs)
Everyone joins, no coding needed yet.
- Run Gap Finder keyword research manually using eRank free tier
- Target: find 3 keywords with 100-500 searches, under 1,000 listings
- Vote on the winning niche as a group
- Timebox: max 2 hours — ship beats perfect

### Afternoon — agents build Gap Finder (3 hrs)
```bash
~/pipeline/pipeline.sh "shopzero-gap-finder" \
  "Build a Next.js dashboard that searches Etsy keywords via the Etsy API,
   scores each keyword by competition (listing count vs search volume),
   and shows a ranked list of opportunities. Dark navy UI, recharts for graphs,
   Supabase for storing searches. See CLAUDE.md for full spec."
```

Watch the agents work. Your job: review each handoff and approve deploy.

### Evening — review + demo (1 hr)
- Gap Finder is live on Vercel
- Everyone tests it, finds bugs, files issues on GitHub
- Pick the final niche for Day 2

---

## Day 2 — Store Builder (Sunday)

### Morning — agents build the store (4 hrs)
```bash
~/pipeline/pipeline.sh "shopzero-store" \
  "Build a dropship storefront for [YOUR NICHE from Day 1].
   Use Printful for products, Stripe for checkout, Supabase for orders.
   Clean minimal dark UI, product grid, cart, checkout flow, order confirmation.
   Admin dashboard showing orders and sync status. See CLAUDE.md for full spec."
```

### Afternoon — connect + test (2 hrs)
- Connect Gap Finder "Launch Store" button to the store-builder deploy
- Run full E2E: search keyword → pick niche → store is live
- Place a test order with Stripe test card: `4242 4242 4242 4242`
- Confirm Printful receives the order

### Evening — retrospective (1 hr)
- Did the agents build it? What needed human intervention?
- What would you charge a company for this? That's the consulting pitch.
- Document everything in GitHub issues for next sprint

---

## Roles for the weekend

| Person | Role |
|---|---|
| Vincent | Orchestrator — runs pipeline, approves deploys, keeps momentum |
| Dev friend | Fixes agent errors, reviews code quality |
| Non-dev friend | Product decisions, UX feedback, finds the niche, tests the store |

---

## Success criteria

By Sunday evening you should have:
- [ ] Gap Finder live at a Vercel URL
- [ ] At least one niche identified with data to back it
- [ ] Store live with real products from Printful
- [ ] At least one test order placed end-to-end
- [ ] Agent pipeline ran with minimal human intervention

If all 5 boxes are checked — the platform concept is proven.

---

## Key commands

```bash
# Clone the repo on Mac Mini
git clone https://github.com/vincentploum-cmyk/shopzero.git
cd shopzero
npm install

# Run Gap Finder locally
npm run dev:gap-finder

# Run Store Builder locally
npm run dev:store-builder

# Run full agent pipeline
~/pipeline/pipeline.sh "app-name" "brief"
```

---

## Links to create before Saturday

| Service | URL | What you need |
|---|---|---|
| Supabase | app.supabase.com | Project URL + anon key + service key |
| Printful | printful.com/dashboard | API token |
| Stripe | dashboard.stripe.com | Publishable key + secret key |
| Etsy Dev | etsy.com/developers | API key |
| Vercel | vercel.com | Connect GitHub account |

---

*ShopZero weekend build — April 2026*
