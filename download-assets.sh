#!/usr/bin/env bash
# Run from anywhere; files are saved under assets/ next to this script.
# Figma links expire 7 days after 31 December 2026.
cd "$(dirname "$0")" || exit 1
mkdir -p assets/images assets/icons
failed=0

get() {
  if curl -fsSL --retry 2 -o "$1.part" "$2" && [ -s "$1.part" ]; then
    mv "$1.part" "$1"; echo "ok      $1"
  else
    rm -f "$1.part"; echo "FAILED  $1"; failed=$((failed+1))
  fi
}

get "assets/images/hero.png" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/79216b4bca3be19a.png"
get "assets/images/card-wifi6.png" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/4b66ab5f68f0f742.png"
get "assets/images/card-halow.png" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/913b39aa5bae2400.png"
get "assets/images/card-supporting.png" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/1787d42d15afa0db.png"
get "assets/images/why-choose.png" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/4ce4d0b1a26cf49c.png"
get "assets/images/feature-multi-ghz.png" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/6be7fda2065880f9.png"
get "assets/images/feature-low-power.png" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/6f5bec7bcb3d0901.png"
get "assets/images/feature-160mhz.png" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/40ba27554a5a024e.png"
get "assets/images/feature-iot.png" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/b88033a65c10fe61.png"
get "assets/images/feature-roaming.png" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/fed3e6cec0b527e2.png"
get "assets/images/feature-security.png" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/a7cca6d9a2f7604f.png"
get "assets/images/about-1-and-cta.png" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/1e75cbe8cd8ce62d.png"
get "assets/images/about-2.png" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/bbfefba808353b96.png"
get "assets/icons/arrow.svg" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/71d97f582466a1dc.svg"
get "assets/icons/world.svg" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/52c75d08af73e6e2.svg"
get "assets/icons/location.svg" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/6b48c5288947fb6f.svg"
get "assets/icons/support.svg" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/8f4863d1e4ca9a2a.svg"
get "assets/icons/secured.svg" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/007326a2d5897d35.svg"
get "assets/icons/manufacturing.svg" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/6c6126a475b744f4.svg"
get "assets/icons/divider.svg" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/728cb9a44120fb4e.svg"
get "assets/icons/medical.svg" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/b867f40a82f356eb.svg"
get "assets/icons/city.svg" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/2e2c6c3635ff70fe.svg"
get "assets/icons/truck.svg" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/27866658cd19d586.svg"
get "assets/icons/retail.svg" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/456815b2e614bb90.svg"
get "assets/icons/linkedin.svg" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/d6de1b57e3c0f183.svg"
get "assets/icons/gmail.svg" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/2d93aa5c49548325.svg"
get "assets/icons/instagram.svg" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/ce4228a3904fdafb.svg"
get "assets/icons/facebook.svg" "https://www.figma.com/api/mcp/asset/e4301dcd-6601-43a0-b1e3-2cbc4519976e/8a23ab61a007a3f1.svg"
get "assets/icons/m-medical.svg" "https://www.figma.com/api/mcp/asset/fb3450bd-3cc6-4df8-bb40-846b146be872/ea61a16f8d31c1e0.svg"
get "assets/icons/m-city.svg" "https://www.figma.com/api/mcp/asset/fb3450bd-3cc6-4df8-bb40-846b146be872/84e6d4154af2e949.svg"
get "assets/icons/m-truck.svg" "https://www.figma.com/api/mcp/asset/fb3450bd-3cc6-4df8-bb40-846b146be872/d51cfebbd4dd26c7.svg"
get "assets/icons/m-retail.svg" "https://www.figma.com/api/mcp/asset/fb3450bd-3cc6-4df8-bb40-846b146be872/e543df43a415c52a.svg"
get "assets/icons/m-manufacturing.svg" "https://www.figma.com/api/mcp/asset/fb3450bd-3cc6-4df8-bb40-846b146be872/1181ec5c4d19aed0.svg"
get "assets/icons/m-linkedin.svg" "https://www.figma.com/api/mcp/asset/fb3450bd-3cc6-4df8-bb40-846b146be872/7881748806d48409.svg"
get "assets/icons/m-gmail.svg" "https://www.figma.com/api/mcp/asset/fb3450bd-3cc6-4df8-bb40-846b146be872/42f703076a7bdc6c.svg"
get "assets/icons/m-instagram.svg" "https://www.figma.com/api/mcp/asset/fb3450bd-3cc6-4df8-bb40-846b146be872/94e12528d1b4fa67.svg"
get "assets/icons/m-facebook.svg" "https://www.figma.com/api/mcp/asset/fb3450bd-3cc6-4df8-bb40-846b146be872/95293ef6f4a55029.svg"

echo "Done. Failed: $failed"
[ "$failed" -eq 0 ]
