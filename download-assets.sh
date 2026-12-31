#!/usr/bin/env bash
# Run from anywhere; files are saved under assets/ next to this script.
# Figma links expire 7 days after 31 December 2026.
cd "$(dirname "$0")" || exit 1
mkdir -p assets/images/iot assets/icons/iot
failed=0

get() {
  if curl -fsSL --retry 2 -o "$1.part" "$2" && [ -s "$1.part" ]; then
    mv "$1.part" "$1"; echo "ok      $1"
  else
    rm -f "$1.part"; echo "FAILED  $1"; failed=$((failed+1))
  fi
}

get "assets/images/iot/card-technologies.png" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/b23c65e8f2628760.png"
get "assets/images/iot/card-practice.png" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/a1f68dc5d6ea3a31.png"
get "assets/images/iot/card-standards.png" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/002cacd32ce7b557.png"
get "assets/images/iot/card-collaborate.png" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/9738ab0a5a2df1cc.png"
get "assets/images/iot/card-members.png" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/fa1d6e2fcbf5f829.png"
get "assets/images/iot/hero.png" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/5658c7a5b3f43307.png"
get "assets/images/iot/logo.png" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/57a43897a441c603.png"
get "assets/images/iot/cta.png" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/ceef5ec2cabcfe29.png"
get "assets/images/iot/map.png" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/dd2bc58778e41d1c.png"
get "assets/images/iot/connecting.png" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/7a8ee03c01cad309.png"
get "assets/images/iot/promo-teksummit.png" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/e686720fdcfc2e8f.png"
get "assets/images/iot/promo-manufacturing.png" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/948e3bd091c1272e.png"
get "assets/images/iot/promo-ukraine.png" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/9261945c6c878d60.png"
get "assets/images/iot/promo-maga.png" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/8d843f24a1eaaa9b.png"
get "assets/icons/iot/bullet.svg" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/b70b0c77f51ce6fe.svg"
get "assets/icons/iot/arrow-long.svg" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/6dc47e600a6451be.svg"
get "assets/icons/iot/benefit-promote.svg" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/b4b43dc06544262e.svg"
get "assets/icons/iot/benefit-capital.svg" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/9d2d47a3ca6481e0.svg"
get "assets/icons/iot/dropdown.svg" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/71b103dbbfbee134.svg"
get "assets/icons/iot/arrow-contact.svg" "https://www.figma.com/api/mcp/asset/b2530c56-3d63-4732-8c88-80d3e3b9caf3/7f2954cdf0a87e65.svg"
get "assets/images/iot/m-logo.png" "https://www.figma.com/api/mcp/asset/834fa640-2aa8-4ba5-a499-6cddca5116f7/e41c619981e27c6e.png"
get "assets/images/iot/m-hero.png" "https://www.figma.com/api/mcp/asset/834fa640-2aa8-4ba5-a499-6cddca5116f7/2c26eeb48467342a.png"
get "assets/images/iot/m-connecting.png" "https://www.figma.com/api/mcp/asset/834fa640-2aa8-4ba5-a499-6cddca5116f7/589f75a8342b1b7c.png"
get "assets/images/iot/m-card-technologies.png" "https://www.figma.com/api/mcp/asset/834fa640-2aa8-4ba5-a499-6cddca5116f7/ac8e2a63bb37976f.png"
get "assets/images/iot/m-card-practice.png" "https://www.figma.com/api/mcp/asset/834fa640-2aa8-4ba5-a499-6cddca5116f7/ee8a8d6888015a37.png"
get "assets/images/iot/m-card-standards.png" "https://www.figma.com/api/mcp/asset/834fa640-2aa8-4ba5-a499-6cddca5116f7/d703244e325f3288.png"
get "assets/images/iot/m-card-collaborate.png" "https://www.figma.com/api/mcp/asset/834fa640-2aa8-4ba5-a499-6cddca5116f7/f45d5ed4188a33ac.png"
get "assets/images/iot/m-promo-teksummit.png" "https://www.figma.com/api/mcp/asset/834fa640-2aa8-4ba5-a499-6cddca5116f7/21836e2f0ed3a1cd.png"
get "assets/images/iot/m-promo-maga.png" "https://www.figma.com/api/mcp/asset/834fa640-2aa8-4ba5-a499-6cddca5116f7/896c9090e757fe4d.png"
get "assets/images/iot/m-promo-manufacturing.png" "https://www.figma.com/api/mcp/asset/834fa640-2aa8-4ba5-a499-6cddca5116f7/ec75d770526da0c8.png"
get "assets/images/iot/m-promo-ukraine.png" "https://www.figma.com/api/mcp/asset/834fa640-2aa8-4ba5-a499-6cddca5116f7/6e60f7c7fe5f2a55.png"
get "assets/images/iot/m-cta.png" "https://www.figma.com/api/mcp/asset/834fa640-2aa8-4ba5-a499-6cddca5116f7/91c592d7f38d8788.png"
get "assets/images/iot/m-map.png" "https://www.figma.com/api/mcp/asset/834fa640-2aa8-4ba5-a499-6cddca5116f7/82feb8d9e188f024.png"
get "assets/icons/iot/m-hero-mask.svg" "https://www.figma.com/api/mcp/asset/834fa640-2aa8-4ba5-a499-6cddca5116f7/121b5149771800aa.svg"
get "assets/icons/iot/m-benefit-promote.svg" "https://www.figma.com/api/mcp/asset/834fa640-2aa8-4ba5-a499-6cddca5116f7/2f152db283aa660d.svg"
get "assets/icons/iot/m-benefit-capital.svg" "https://www.figma.com/api/mcp/asset/834fa640-2aa8-4ba5-a499-6cddca5116f7/e7252e86e9d5a9e2.svg"

echo "Done. Failed: $failed"
[ "$failed" -eq 0 ]
