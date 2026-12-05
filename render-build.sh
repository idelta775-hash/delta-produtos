#!/bin/sh
# DELTA Studio static build - runs on Render Linux build service.
# Copies a strict allowlist of nonpaid files and rewrites canonical metadata.
set -eu
: "${RENDER_EXTERNAL_URL:?Render must provide RENDER_EXTERNAL_URL at build time}"
PUBLIC_BASE="https://idelta775-hash.github.io/delta-produtos/"
TARGET_BASE="${RENDER_EXTERNAL_URL%/}/"
OUT="./render-dist"
rm -rf "$OUT"
mkdir -p "$OUT/assets"
for name in delta-recovery-ai.html ofertas-de-parceiros.html ofertas-da-lara.html produto.html produto-lara.html index.html sistemas.html resposta-orcamento-gratis.html precificador.html celebre-junto.html conversa-pro.html conversa-demo-gratis.html caixa-em-ordem.html roteiros-originais.html roteiros-demo-gratis.html artes-pro.html modelos-atendimento-whatsapp.html calculadora-roi-gratis.html amostra-etiqueta-gratis.html guia-precificacao-automacao.html guia-festa-imprimivel.html reels-barber-pro.html ecossistema-sistemas.html guia-ia-negocios.html diagnostico-negocios.html systeme-io-negocios.html; do
  cp "$name" "$OUT/$name"
done
for name in style.css roi-gratis.js conversa-demo.js roteiros-demo.js roteiros-demo.css robots.txt sitemap.xml; do
  cp "$name" "$OUT/$name"
done
for image in assets/*.jpg; do
  cp "$image" "$OUT/assets/"
done
# Explicit safe allowlist: preview PDF only; never full paid books/ZIP.
cp "assets/caixa-ordem-previa.pdf" "$OUT/assets/"
cp "assets/roteiros-previa.pdf" "$OUT/assets/"
cp "assets/conversa-pro-reel.mp4" "$OUT/assets/"
cp "assets/conversa-pro-reel-pt.vtt" "$OUT/assets/"
cp "assets/reels-barber-demo.mp4" "$OUT/assets/"
cp "assets/delta-studio-orcamentos-comercial-original-v431.mp4" "$OUT/assets/"
cp "assets/delta-studio-orcamentos-comercial-v431.vtt" "$OUT/assets/"
cp "assets/delta-reels-barber-anuncio-24s.mp4" "$OUT/assets/"
cp "assets/reels-barber-demo.jpg" "$OUT/assets/"
cp "assets/delta-reels-barber-amostra-gratis.zip" "$OUT/assets/"
# Google Search Console ownership verification; publicly readable file.
cp "google74965e4ea9b20b4e.html" "$OUT/"

# Achadinhos da Livia V4.56: copy only audited static, non-secret files.
mkdir -p "$OUT/achadinhos-v456/assets"
for name in app.js config.js style.css catalog.json privacy.html; do
  cp "achadinhos-v456/$name" "$OUT/achadinhos-v456/$name"
done
cp "achadinhos-v456/assets/livia_duarte_presenter.jpg" "$OUT/achadinhos-v456/assets/"

# Achadinhos da Livia V4.57: offline fallback + live read-only Google Sheets.
mkdir -p "$OUT/achadinhos-v457/assets"
for name in app.js catalog-loader.js store-settings.js detail.js config.js style.css catalog.json privacy.html; do
  cp "achadinhos-v457/$name" "$OUT/achadinhos-v457/$name"
done
cp "achadinhos-v457/assets/livia_duarte_presenter.jpg" "$OUT/achadinhos-v457/assets/"
# Achadinhos da Livia V4.58: lightweight conversion/navigation assets only.
for name in commerce-v458.js commerce-v458.css favicon.svg; do
  cp "achadinhos-v457/$name" "$OUT/achadinhos-v457/$name"
done
# DELTA Affiliate V4.60 — exclusively real product photo references, no drawings or SVG illustrations.
for name in realphotos-v460.js realphotos-v460.css photo-sources-v460.js photos-v460.json; do
  cp "achadinhos-v457/$name" "$OUT/achadinhos-v457/$name"
done
# Achadinhos da Livia V4.61 conversion-first responsive CSS, no product imagery changes.
cp "achadinhos-v457/conversion-v461.css" "$OUT/achadinhos-v457/"
# V4.63: only factual purchase-guidance CSS, no new image sources.
cp "achadinhos-v457/buyer-guide-v463.css" "$OUT/achadinhos-v457/"
# V4.65 — allowlisted, self-contained buyer comparison feature; no analytics or purchase automation.
for name in buyer-compare-v465.js buyer-compare-v465.css; do
  cp "achadinhos-v457/$name" "$OUT/achadinhos-v457/$name"
done
# V4.67 dual presenters — shared audited catalog and exact affiliate URLs.
cp "achadinhos-v457/dual-v467.css" "$OUT/achadinhos-v457/"
# V4.92: only approved Lara Viana canonical public avatar and appearance CSS.
cp "achadinhos-v457/lara-canonical-v492.css" "$OUT/achadinhos-v457/"
cp "achadinhos-v457/assets/lara-viana-canonica-v492.webp" "$OUT/achadinhos-v457/assets/"
cp "achadinhos-v457/assets/lara-viana-canonica-v492.png" "$OUT/achadinhos-v457/assets/"
for name in presenter-lara-v467.js lara-v467.css favicon-lara-v467.svg; do
  cp "achadinhos-v457/$name" "$OUT/achadinhos-v457/$name"
done

# V4.68: verified deals UI and bounded full-catalog search.
for name in deals-v468.js deals-v468.css; do
  cp "achadinhos-v457/$name" "$OUT/achadinhos-v457/$name"
done
# V4.73: optional saved searches (localStorage only), no customer API or telemetry.
for name in saved-searches-v473.js saved-searches-v473.css; do
  cp "achadinhos-v457/$name" "$OUT/achadinhos-v457/$name"
done
# V4.74: active-product category links, and gated official affiliate list feed (empty until verified).
for name in collections-v474.js collections-v474.css affiliate-lists-v474.json; do
  cp "achadinhos-v457/$name" "$OUT/achadinhos-v457/$name"
done
# V4.75: original owned educational media for review/social draft use only.
mkdir -p "$OUT/achadinhos-v457/owned-social-v475"
cp achadinhos-v457/owned-social-v475/*.jpg "$OUT/achadinhos-v457/owned-social-v475/"
# V4.80: transparent three-step purchase explainer; no automated redirects.
cp "achadinhos-v457/purchase-trust-v480.css" "$OUT/achadinhos-v457/"
# V4.90 voluntary mobile purchase shortcut; copy audited CSS only.
cp "achadinhos-v457/mobile-buy-v490.css" "$OUT/achadinhos-v457/"
# V4.91: reduce whitespace only for missing images on product pages.
cp "achadinhos-v457/no-photo-mobile-v491.css" "$OUT/achadinhos-v457/"
# V4.79: user-initiated product sharing on both presenter detail pages.
cp "achadinhos-v457/detail-share-v479.css" "$OUT/achadinhos-v457/"
# V4.78: original product-specific editorial images; marketing drafts require review.
mkdir -p "$OUT/achadinhos-v457/product-spotlights-v478"
cp achadinhos-v457/product-spotlights-v478/*.jpg "$OUT/achadinhos-v457/product-spotlights-v478/"
# V4.88: original, no-script, voluntarily opened WhatsApp group invitation.
cp "achadinhos-v457/community-v488.css" "$OUT/achadinhos-v457/"
# V5.00: visitor-initiated share only, no scraping and no automatic WhatsApp messages.
cp "achadinhos-v457/share-optin-v500.js" "$OUT/achadinhos-v457/"
cp "achadinhos-v457/share-optin-v500.css" "$OUT/achadinhos-v457/"
# V5.39: three audited sales highlights per presenter; exact product media and channel-specific official affiliate links.
cp "achadinhos-v457/v539-sales.css" "$OUT/achadinhos-v457/"
mkdir -p "$OUT/achadinhos-v457/assets/v539"
cp achadinhos-v457/assets/v539/*.webp "$OUT/achadinhos-v457/assets/v539/"
# V5.46: rights-owned programmatic illustrations; no seller media embedded.
mkdir -p "$OUT/achadinhos-v457/assets/v546/web" "$OUT/achadinhos-v457/assets/v546/pinterest"
cp achadinhos-v457/assets/v546/web/*.png "$OUT/achadinhos-v457/assets/v546/web/"
cp achadinhos-v457/assets/v546/pinterest/*.png "$OUT/achadinhos-v457/assets/v546/pinterest/"
# V5.47: 2:3 Pinterest growth-sprint creatives; owned programmatic artwork.
mkdir -p "$OUT/achadinhos-v457/assets/v547/pinterest"
cp achadinhos-v457/assets/v547/pinterest/*.png "$OUT/achadinhos-v457/assets/v547/pinterest/"
# V5.48: seasonal summer/travel Pinterest cohort; owned programmatic artwork.
mkdir -p "$OUT/achadinhos-v457/assets/v548/pinterest"
cp achadinhos-v457/assets/v548/pinterest/*.png "$OUT/achadinhos-v457/assets/v548/pinterest/"
# V4.99: specific editorial share URLs with SKU metadata. No prices or fake product photos.
for f in share-v499/*.html; do cp "$f" "$OUT/$(basename "$f")"; done
# Rewrite canonical, OpenGraph, sitemap and robots absolute URL to this site's real Render hostname.
for name in "$OUT"/*.html "$OUT"/sitemap.xml "$OUT"/robots.txt; do
  sed "s|${PUBLIC_BASE}|${TARGET_BASE}|g" "$name" > "$name.new"
  mv "$name.new" "$name"
done
# Fail closed if any GitHub Pages canonical/metadata URL was missed.
if grep -r "idelta775-hash.github.io/delta-produtos/" "$OUT" --include='*.html' --include='*.xml' --include='*.txt' > /dev/null 2>&1; then
  echo "ERROR: old canonical URL remains in Render output" 1>&2
  exit 1
fi
echo "DELTA_RENDER_BUILD_OK: public pages and marketing images only"
