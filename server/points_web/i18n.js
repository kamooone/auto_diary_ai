// ページの言葉(日本語と英語)。日本語以外の人には、英語を出す。
//
// 決め方: アドレスの ?lang=(アプリが付ける)→ 前に決めた値 → ブラウザの言語
// ログイン画面から戻るとアドレスの ?lang= は消えるので、ブラウザに覚えておく。
//
// 書き方
//   HTML: 日本語の中身はそのまま、data-en="英語"(中身を置き換える)、data-en-placeholder="英語"
//   JS  : t("日本語", "英語")
(function () {
  const normalize = (value) => (/^ja/i.test(value) ? "ja" : "en");

  let saved = null;
  try {
    saved = localStorage.getItem("lang");
  } catch {
    // 保存できないブラウザでは、毎回決め直す
  }

  const asked = new URLSearchParams(location.search).get("lang");
  const lang = normalize(asked || saved || navigator.language || "ja");

  if (asked) {
    try {
      localStorage.setItem("lang", lang);
    } catch {
      // 保存できなくても、このページの表示は変わらない
    }
  }

  // iOSのアプリから開いたか。アドレスの ?platform=ios(アプリが付ける)→ 前に決めた値
  // lang と同じく、ログイン画面から戻るとアドレスの値は消えるので、ブラウザに覚えておく
  let savedPlatform = null;
  try {
    savedPlatform = localStorage.getItem("platform");
  } catch {
    // 保存できないブラウザでは、毎回決め直す
  }

  const askedPlatform = new URLSearchParams(location.search).get("platform");
  const ios = (askedPlatform || savedPlatform) === "ios";

  if (askedPlatform) {
    try {
      localStorage.setItem("platform", askedPlatform);
    } catch {
      // 保存できなくても、このページの表示は変わらない
    }
  }

  window.IOS = ios;

  // Google Play へのリンクなど、Android向けの表示は、iOSのときは隠す
  if (ios) {
    for (const el of document.querySelectorAll("[data-android-only]")) el.hidden = true;
    // App Store へのリンクなど、iOS向けの表示は、iOSのときだけ出す
    for (const el of document.querySelectorAll("[data-ios-only]")) el.hidden = false;
  }

  window.LANG = lang;
  window.t = (ja, en) => (lang === "ja" ? ja : en);

  document.documentElement.lang = lang;

  // ポリシーは、言語ごとにページが分かれている
  for (const link of document.querySelectorAll("a[data-privacy]")) {
    link.href = lang === "ja" ? "privacy.html?lang=ja" : "privacy_en.html";
  }

  if (lang === "ja") return;

  for (const el of document.querySelectorAll("[data-en]")) el.textContent = el.dataset.en;
  for (const el of document.querySelectorAll("[data-en-placeholder]")) el.placeholder = el.dataset.enPlaceholder;
  for (const el of document.querySelectorAll("[data-en-href]")) el.href = el.dataset.enHref;
})();
