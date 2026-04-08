#!/bin/bash

# ─────────────────────────────────────────
# ShopZero — GitHub Push Script
# Run this once from your laptop to push
# the scaffold to your GitHub repo.
# ─────────────────────────────────────────

set -e

echo ""
echo "🚀 Setting up ShopZero on GitHub..."
echo ""

# Step 1 — Go to the shopzero folder
# (adjust this path to wherever you saved the files)
cd ~/Downloads/shopzero 2>/dev/null || cd ~/Desktop/shopzero 2>/dev/null || {
  echo "❌ Can't find shopzero folder. Move it to ~/Downloads or ~/Desktop first."
  exit 1
}

# Step 2 — Init git
git init
git add .
git commit -m "feat: initial scaffold — ShopZero monorepo

- Gap Finder app structure (Next.js + Etsy API + Supabase)
- Store Builder app structure (Next.js + Printful + Stripe)
- Shared packages (ui, config, types)
- CLAUDE.md agent instructions
- CI/CD workflow
- Weekend build plan"

# Step 3 — Connect to GitHub and push
# NOTE: Create the repo on github.com first (empty, no README)
# Then come back and run this script.

git remote add origin https://github.com/vincentploum-cmyk/shopzero.git
git branch -M main
git push -u origin main

echo ""
echo "✅ ShopZero is live on GitHub!"
echo "   https://github.com/vincentploum-cmyk/shopzero"
echo ""
echo "Next steps:"
echo "  1. Create accounts: Supabase, Printful, Stripe, Etsy Dev, Vercel"
echo "  2. Fill in .env.local files in each app"
echo "  3. Share repo link with your friends before Saturday"
echo ""
