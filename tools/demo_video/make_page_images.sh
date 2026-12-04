#!/bin/sh
# 動画に出す、ポイントのページの画像を作る(見本の残高。サーバーにはつながない)
#   sh tools/demo_video/make_page_images.sh
set -e
ROOT="$PWD"
OUT="$ROOT/build/demo_video/assets"
S="$(mktemp -d)"
mkdir -p "$OUT"
cp server/points_web/* "$S/"
cat > "$S/config.js" <<'JS'
window.APP_CONFIG = { cognitoDomain: "x", clientId: "x", apiBase: "mock" };
const j = btoa(JSON.stringify({ email: "sample@example.com" }));
sessionStorage.setItem("id_token", `a.${j}.c`);
sessionStorage.setItem("access_token", "sample");
window.fetch = async (url) => {
  const body = url.includes("/history") ? { entries: [], next: null }
    : url.includes("/devices") ? { devices: [] }
    : { points: 1200, tokens: 3000, exchange: { minPoints: 1, tokensPerPoint: 1 } };
  return { ok: true, status: 200, json: async () => body };
};
JS
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
for p in index:exchange games:games; do
  "$CHROME" --headless=new --user-data-dir="$(mktemp -d "$S/prof.XXXX")" --allow-file-access-from-files \
    --hide-scrollbars --force-device-scale-factor=2 --window-size=500,1003 --virtual-time-budget=5000 \
    --screenshot="$OUT/${p#*:}.png" "file://$S/${p%:*}.html?lang=ja" >/dev/null 2>&1 &
  pid=$!
  ( sleep 40; kill $pid 2>/dev/null ) &
  watch=$!
  wait $pid || true
  kill $watch 2>/dev/null || true
done
rm -rf "$S"
ls "$OUT"
