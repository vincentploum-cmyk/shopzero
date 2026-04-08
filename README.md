# ShopZero

**Find the gap. Build the store. Ship automatically.**

ShopZero is a two-product platform that identifies untapped niches on Etsy and automatically builds a dropship storefront to capture them — powered by an autonomous agent pipeline.

---

## The two products

### 1. Gap Finder
An Etsy market intelligence tool that surfaces high-demand, low-competition keywords algorithmically. Instead of guessing what to sell, Gap Finder shows you exactly where the market is underserved — and lets you launch a store for that niche in one click.

### 2. Store Builder
An autonomous agent pipeline (Design → Dev → Test → Security → Deploy) that takes a niche and builds a fully functional dropship storefront. Products are sourced via Printful/Printify (print-on-demand, zero inventory), orders are routed automatically, and the store is live within hours — not weeks.

---

## How it works

```
Gap Finder
    ↓
Scans Etsy API + keyword data
    ↓
Surfaces: keyword volume, listing count, competition score
    ↓
You pick a winning niche
    ↓
Store Builder agents kick off
    ↓
Design Agent   → UI, brand, product layouts
Dev Agent      → Next.js store, Printful API, Stripe checkout
Test Agent     → Jest + Playwright E2E
Security Agent → OWASP audit, secrets check
Deploy Agent   → Vercel deploy, live URL
    ↓
Store is live — products listed, checkout working, orders routing
```

---

## Stack

| Layer | Tool |
|---|---|
| Frontend | Next.js 14 (App Router) + Tailwind CSS |
| Backend | Next.js API routes |
| Database | Supabase (Postgres) |
| Auth | Supabase Auth |
| Print-on-demand | Printful API |
| Payments | Stripe |
| Etsy data | Etsy API v3 + eRank |
| AI agents | Claude Sonnet 4.6 via Claude Code |
| Deploy | Vercel |
| Monorepo | Turborepo |

---

## Repo structure

```
shopzero/
├── apps/
│   ├── gap-finder/          ← Etsy market intelligence app
│   │   └── src/
│   │       ├── app/         ← Next.js App Router pages + API routes
│   │       ├── components/  ← UI, charts, layout
│   │       ├── lib/         ← Etsy API, agents, db
│   │       ├── types/       ← TypeScript types
│   │       └── styles/      ← Global CSS
│   └── store-builder/       ← Auto-generated dropship storefront
│       └── src/
│           ├── app/         ← Store pages + API routes
│           ├── components/  ← Product cards, checkout, admin
│           ├── lib/         ← Printful, Stripe, Shopify
│           ├── types/       ← TypeScript types
│           └── styles/      ← Store styles
├── packages/
│   ├── ui/                  ← Shared component library
│   ├── config/              ← Shared ESLint, TS, Tailwind config
│   └── types/               ← Shared TypeScript types
├── .github/
│   └── workflows/           ← CI/CD pipelines
├── CLAUDE.md                ← Agent instructions for this repo
└── pipeline/                ← Agent pipeline scripts
```

---

## Getting started

### Prerequisites
- Node.js 18+
- npm 9+
- Supabase account (free tier works)
- Printful account (free)
- Stripe account (free)
- Etsy API key (free developer account)

### Install
```bash
git clone https://github.com/vincentploum-cmyk/shopzero.git
cd shopzero
npm install
```

### Environment variables
```bash
cp apps/gap-finder/.env.example apps/gap-finder/.env.local
cp apps/store-builder/.env.example apps/store-builder/.env.local
# Fill in your keys
```

### Run locally
```bash
# Gap Finder
npm run dev --workspace=apps/gap-finder

# Store Builder
npm run dev --workspace=apps/store-builder
```

---

## Agent pipeline

The entire store-builder is built by autonomous agents. To run:

```bash
# From repo root
~/pipeline/pipeline.sh "shopzero-store" "Build a dropship store for [niche] using Printful and Stripe"
```

See `/pipeline/` for agent configuration.

---

## Roadmap

- [x] Repo scaffolded
- [ ] Gap Finder — Etsy API integration
- [ ] Gap Finder — keyword scoring algorithm
- [ ] Gap Finder — dashboard UI
- [ ] Store Builder — Design agent output
- [ ] Store Builder — Dev agent (Printful + Stripe)
- [ ] Store Builder — Test suite
- [ ] Store Builder — Security audit
- [ ] Store Builder — Vercel deploy
- [ ] End-to-end: gap → live store in under 4 hours

---

*Built with autonomous agents. ShopZero — April 2026.*
