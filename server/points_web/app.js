// Cognito のホストUIを使った、ログインの処理(Authorization Code + PKCE)
//
// 流れ
//   1. 「ログイン」を押す → Cognito のログイン画面へ移動する
//   2. ログインが終わると、このページに ?code=... をつけて戻ってくる
//   3. そのcodeを、Cognito に渡して、トークン(許可証)と交換する
//   4. トークンの中のメールアドレスを、画面に表示する
//
// PKCE: 戻ってきたcodeを、別の誰かに横取りされても使えないようにする仕組み。
//       ログイン前に作った「合言葉(verifier)」を、交換のときに一緒に送る。

const { cognitoDomain, clientId, apiBase } = window.APP_CONFIG;

// ブラウザに古い index.html が残っていて、このファイルと合わないときは、1回だけ読み直す
const PAGE = "3";
if (document.body.dataset.page !== PAGE && sessionStorage.getItem("reloadedFor") !== PAGE) {
  sessionStorage.setItem("reloadedFor", PAGE);
  location.reload();
}

// ログイン後に戻ってくるURL(Cognito のアプリクライアントに登録した値と、完全に同じにする)
const redirectUri = location.origin + location.pathname;

const els = {
  main: document.getElementById("main"),
  loading: document.getElementById("loading"),
  brandIcon: document.getElementById("brandIcon"),
  brandName: document.getElementById("brandName"),
  signedOut: document.getElementById("signedOut"),
  signedIn: document.getElementById("signedIn"),
  email: document.getElementById("email"),
  points: document.getElementById("points"),
  notice: document.getElementById("notice"),
  exchangeApps: document.getElementById("exchangeApps"),
  exchangeButton: document.getElementById("exchangeButton"),
  exchangeRule: document.getElementById("exchangeRule"),
  exchangePoints: document.getElementById("exchangePoints"),
  exchangeHint: document.getElementById("exchangeHint"),
  pairingCode: document.getElementById("pairingCode"),
  deviceCount: document.getElementById("deviceCount"),
  deviceList: document.getElementById("deviceList"),
  historyList: document.getElementById("historyList"),
  historyEmpty: document.getElementById("historyEmpty"),
  historyPager: document.getElementById("historyPager"),
  historyPrev: document.getElementById("historyPrev"),
  historyNext: document.getElementById("historyNext"),
  historyNumbers: document.getElementById("historyNumbers"),
  message: document.getElementById("message"),
  deleteIntro: document.getElementById("deleteIntro"),
  deleteForm: document.getElementById("deleteForm"),
  deleteConfirm: document.getElementById("deleteConfirm"),
  deleteEmail: document.getElementById("deleteEmail"),
};

// ---------- 小さな道具

function base64Url(bytes) {
  return btoa(String.fromCharCode(...new Uint8Array(bytes)))
    .replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/, "");
}

function randomString() {
  return base64Url(crypto.getRandomValues(new Uint8Array(48)));
}

async function sha256(text) {
  return crypto.subtle.digest("SHA-256", new TextEncoder().encode(text));
}

// JWT(トークン)の真ん中の部分を、読み取る。表示のためだけで、本物かどうかの確認はしない。
// (本物かどうかは、サーバー側(API Gateway)が確認する)
function readJwt(token) {
  const payload = token.split(".")[1].replace(/-/g, "+").replace(/_/g, "/");
  const bytes = Uint8Array.from(atob(payload), (c) => c.charCodeAt(0));
  return JSON.parse(new TextDecoder().decode(bytes));
}

function show(message) {
  els.message.textContent = message;
  els.notice.textContent = "";
}

function showNotice(message) {
  els.notice.textContent = message;
  els.message.textContent = "";
}

// 読み込みの間、くるくる回る印を出して、ページを操作できないようにする。
// 通信が返ってこなくても、ずっと操作できないままにはしない
const LOADING_MAX_MS = 15000;
let loadingCount = 0;

async function withLoading(work) {
  let done = false;
  const finish = () => {
    if (done) return;
    done = true;
    loadingCount--;
    setLoading(loadingCount > 0);
  };

  loadingCount++;
  setLoading(true);
  const timer = setTimeout(finish, LOADING_MAX_MS);

  try {
    return await work();
  } finally {
    clearTimeout(timer);
    finish();
  }
}

function setLoading(on) {
  els.loading.hidden = !on;
  els.main.inert = on;
}

const yen = new Intl.NumberFormat("ja-JP");

// サーバーが持っているアプリの名前・成果の名前を、見せる名前にする
// (知らないものは、サーバーが返した名前のまま出す)
function appNameOf(appId, fallback) {
  if (appId === "auto_diary") return t("あなたの軌跡", "Your Trail (diary app)");
  if (LANG === "ja") return fallback;
  if (appId === "schedule_app") return "AI Schedule";
  return (window.GAMES ?? []).find((g) => g.id === appId)?.nameEn ?? fallback;
}

// 上の帯に出す、アプリのアイコン(アプリを足すときは、ここにも足す)
const APP_ICONS = { auto_diary: "icon.png", schedule_app: "schedule_app.png" };

// 上の帯を、交換先に選んでいるアプリに合わせる(選べるアプリがなければ、あなたの軌跡)
function showBrand() {
  const app = chosenApp() ?? { appId: "auto_diary" };
  const name = app.appId === "auto_diary"
    ? t("あなたの軌跡", "Your Trail")
    : appNameOf(app.appId, app.name);
  const icon = APP_ICONS[app.appId];

  els.brandName.textContent = name;
  els.brandIcon.hidden = !icon;
  if (icon) els.brandIcon.src = icon;
  document.title = t(`${name} ポイント`, `${name} – Points`);
}

function historyLabelOf(entry) {
  if (LANG === "ja") return entry.label;
  if (entry.type === "exchange") return "Exchanged for tokens";
  if (entry.type === "game_grant" && entry.appId) {
    return `${appNameOf(entry.appId, "Game")}: ${eventLabelEn(entry.eventType) ?? entry.eventType}`;
  }
  return entry.label;
}

// ---------- ログイン

// forceLogin: true なら、ログインしたままでも、パスワードの入力をもう一度求める(アカウントの削除のとき)
async function login({ forceLogin = false } = {}) {
  const verifier = randomString();
  const state = randomString();

  // 戻ってきたときに使うので、ブラウザ(このタブ)に預けておく
  sessionStorage.setItem("pkce_verifier", verifier);
  sessionStorage.setItem("oauth_state", state);

  const params = new URLSearchParams({
    response_type: "code",
    client_id: clientId,
    redirect_uri: redirectUri,
    scope: "openid email",
    state,
    code_challenge: base64Url(await sha256(verifier)),
    code_challenge_method: "S256",
    // ログイン画面の言葉を、ページに合わせる
    lang: LANG,
    ...(forceLogin ? { prompt: "login" } : {}),
  });

  location.href = `${cognitoDomain}/oauth2/authorize?${params}`;
}

// ログインから戻ってきたとき: codeをトークンに交換する
async function handleCallback(code, state) {
  const verifier = sessionStorage.getItem("pkce_verifier");

  if (!verifier || state !== sessionStorage.getItem("oauth_state")) {
    throw new Error(t("ログインの状態が一致しません。もう一度ログインしてください。", "The login state does not match. Please log in again."));
  }

  const response = await fetch(`${cognitoDomain}/oauth2/token`, {
    method: "POST",
    headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body: new URLSearchParams({
      grant_type: "authorization_code",
      client_id: clientId,
      code,
      redirect_uri: redirectUri,
      code_verifier: verifier,
    }),
  });

  if (!response.ok) {
    throw new Error(t(`トークンを取得できませんでした (${response.status})`, `Could not complete the login (${response.status})`));
  }

  const tokens = await response.json();
  sessionStorage.setItem("id_token", tokens.id_token);
  // APIを呼ぶときの許可証。メールアドレスなどの表示用の情報は、id_tokenにある
  sessionStorage.setItem("access_token", tokens.access_token);
  sessionStorage.removeItem("pkce_verifier");
  sessionStorage.removeItem("oauth_state");

  // URLから ?code=... を消す(再読み込みで、同じcodeを使わないように)
  history.replaceState(null, "", redirectUri);
}

function logout() {
  sessionStorage.clear();

  const params = new URLSearchParams({
    client_id: clientId,
    logout_uri: redirectUri,
  });

  location.href = `${cognitoDomain}/logout?${params}`;
}

// ---------- ポイントのAPI

// ログイン中のアカウントとして、APIを呼ぶ
async function callApi(method, path, body) {
  const response = await fetch(`${apiBase}${path}`, {
    method,
    headers: {
      Authorization: `Bearer ${sessionStorage.getItem("access_token")}`,
      "Content-Type": "application/json",
    },
    body: body ? JSON.stringify(body) : undefined,
  });

  if (response.status === 401) {
    // 許可証の期限切れ。ログインし直してもらう
    sessionStorage.clear();
    throw new Error(t("ログインの期限が切れました。もう一度ログインしてください。", "Your login has expired. Please log in again."));
  }
  const data = await response.json().catch(() => ({}));

  if (!response.ok) {
    // サーバーが返した理由を、分かりやすい言葉にする
    const messages = {
      below_minimum: t(
        `${yen.format(data.minPoints ?? 0)}ポイント以上から交換できます。`,
        `You can exchange from ${yen.format(data.minPoints ?? 0)} points.`),
      insufficient_points: t("ポイントが足りません。", "You do not have enough points."),
      invalid_app: t("このアプリのトークンには、まだ交換できません。", "You cannot exchange for this app's tokens yet."),
      app_not_linked: t(
        "このアプリは、まだ紐づけていません。先に、アプリをアカウントに紐づけてください。",
        "This app is not linked yet. Link it to your account first."),
      invalid_points: t("ポイントは、1以上の整数で入力してください。", "Enter a whole number of points (1 or more)."),
      request_id_conflict: t("同じ操作が重複しました。もう一度お試しください。", "The same operation was sent twice. Please try again."),
      invalid_code: t(
        "コードが正しくないか、期限が切れています。アプリで新しいコードを表示してください。",
        "The code is wrong or has expired. Show a new code in the app."),
      device_limit: t(
        `同じアプリに紐づけられる端末は${data.maxDevices ?? ""}台までです。使わない端末を解除してください。`,
        `You can link up to ${data.maxDevices ?? ""} devices per app. Unlink a device you no longer use.`),
      not_found: t("対象が見つかりません。", "Not found."),
      recent_login_required: t(
        "パスワードの確認ができませんでした。いったんログアウトして、ログインし直してから、もう一度お試しください。",
        "We could not confirm your password. Log out, log in again, and then retry."),
    };
    throw new Error(
      messages[data.error] ??
        t(`APIの呼び出しに失敗しました (${response.status})`, `Something went wrong (${response.status})`),
    );
  }

  return data;
}

let minExchangePoints = null;
let lastBalance = null;
// 交換の通信中か(途中で画面を作り直しても、ボタンを押せるようにしない)
let exchanging = false;

// 交換先に選んでいるアプリのID
let chosenAppId = null;

// 紐づけ済みのアプリだけ、交換できる(サーバーも確かめる)。
// linked を返さないサーバーのときは、紐づけ済みとして扱う
function isLinked(app) {
  return app.linked !== false;
}

function chosenApp() {
  return (lastBalance?.apps ?? []).find((app) => app.appId === chosenAppId);
}

function canExchange() {
  const app = chosenApp();
  return app !== undefined && isLinked(app);
}

// 交換できるアプリを、残高と一緒に縦に並べる
function showExchangeApps(apps) {
  // 前に選んだアプリか、紐づけ済みの最初のアプリを選ぶ
  const usable = apps.filter(isLinked);
  chosenAppId = (usable.find((app) => app.appId === chosenAppId) ?? usable[0])?.appId ?? null;

  els.exchangeApps.replaceChildren(...apps.map((app) => {
    const row = document.createElement("label");
    row.className = "appRow";

    const radio = document.createElement("input");
    radio.type = "radio";
    radio.name = "exchangeApp";
    radio.value = app.appId;
    radio.disabled = !isLinked(app);
    radio.checked = app.appId === chosenAppId;
    radio.onchange = () => {
      chosenAppId = app.appId;
      setExchangeMessage("");
      showExchangeRule();
      showBrand();
    };

    const text = document.createElement("div");
    const name = document.createElement("div");
    name.className = "rowTitle";
    name.textContent = appNameOf(app.appId, app.name);
    const left = document.createElement("div");
    left.className = "rowSub";
    // 紐づけを解除しても残高は残るので、残っていれば一緒に出す
    left.textContent = [
      ...(isLinked(app) || app.tokens > 0
        ? [t(`残り ${yen.format(app.tokens)} トークン`, `${yen.format(app.tokens)} tokens left`)]
        : []),
      ...(isLinked(app) ? [] : [t("先に紐づけてください", "Link this app first")]),
    ].join(" ・ ");
    text.append(name, left);

    row.append(radio, text);
    return row;
  }));
}

// 選んでいるアプリの交換のルールと、交換できるかを表示する(値は、サーバーが決める)
function showExchangeRule() {
  const { points, exchange: rule } = lastBalance;
  const tokensPerPoint = chosenApp()?.tokensPerPoint ?? rule.tokensPerPoint;
  minExchangePoints = rule.minPoints;

  // 最低ポイントがない(1ポイントから)ときは、「1ポイントから」と表示する
  els.exchangeRule.textContent = t(
    (rule.minPoints <= 1
      ? "1ポイントから交換できます"
      : `${yen.format(rule.minPoints)}ポイント以上から交換できます`) +
      `(1ポイント = ${tokensPerPoint}トークン)`,
    (rule.minPoints <= 1
      ? "You can exchange from 1 point"
      : `You can exchange from ${yen.format(rule.minPoints)} points`) +
      ` (1 point = ${tokensPerPoint} tokens)`,
  );

  // 交換できないときは、理由を出す(表示だけ。サーバーも確かめる)
  const shortage = rule.minPoints - points;
  let hint = "";
  if (!canExchange()) {
    hint = t(
      "交換するには、先にアプリをアカウントに紐づけてください。",
      "Link the app to your account before you exchange.");
  } else if (shortage > 0) {
    hint = t(
      `あと ${yen.format(shortage)} ポイントで交換できます`,
      `${yen.format(shortage)} more points needed to exchange`);
  }
  els.exchangeHint.textContent = hint;
  els.exchangeHint.hidden = !hint;
  els.exchangeButton.disabled = exchanging || !canExchange();
}

function showBalance(balance) {
  lastBalance = balance;
  els.points.textContent = yen.format(balance.points);
  showExchangeApps(balance.apps);
  showExchangeRule();
  showBrand();

  // 最初の入力は、持っているポイントすべて(持っていなければ、最低のポイント)
  if (!els.exchangePoints.value) {
    els.exchangePoints.value = Math.max(balance.exchange.minPoints, balance.points);
  }
}

async function loadBalance() {
  if (!apiBase) {
    show(t("config.js に、apiBase(APIのURL)を入れてください。", "Set apiBase in config.js."));
    return;
  }
  showBalance(await callApi("GET", "/me"));
}

// ---------- ポイントの履歴

// 1ページに出す件数(サーバーは、これより多くまとめて返す。読んだ分は、覚えておく)
const HISTORY_PER_PAGE = 10;
let historyEntries = [];
let historyPage = 0;
// 続きを読み込むための目印(サーバーが返した next)。続きがなければ null
let historyNext = null;
// 読み直すたびに増やす。読み直す前に頼んだ分が、あとから届いても使わないため
let historyRound = 0;

// 日時は、日本語では日本時間、英語ではその端末の時間で表示する
const historyTime = new Intl.DateTimeFormat(t("ja-JP", "en-US"), {
  ...(LANG === "ja" ? { timeZone: "Asia/Tokyo" } : {}),
  year: "numeric",
  month: "numeric",
  day: "numeric",
  hour: "2-digit",
  minute: "2-digit",
});

function signed(value) {
  return `${value > 0 ? "+" : ""}${yen.format(value)}`;
}

function historyRow(entry) {
  const item = document.createElement("li");

  // 内容(ゲームの名前などはサーバーが決めた文字だが、念のため textContent で表示する)
  const left = document.createElement("div");
  const label = document.createElement("div");
  label.className = "rowTitle";
  label.textContent = historyLabelOf(entry);
  const time = document.createElement("div");
  time.className = "historyTime";
  time.textContent = historyTime.format(new Date(entry.createdAt * 1000));
  left.append(label, time);

  // ポイントの増減(トークンが増えたときは、その数も出す)。数字を大きく、単位を小さくする
  const right = document.createElement("div");
  right.className = "historyAmount";
  right.append(amountLine(signed(entry.points), t("ポイント", "points"), entry.points >= 0 ? "plus" : "minus"));

  if (entry.tokens !== 0) {
    right.append(amountLine(signed(entry.tokens), t("トークン", "tokens"), ""));
  }

  item.append(left, right);
  return item;
}

function amountLine(number, unit, className) {
  const line = document.createElement("div");
  if (className) line.className = className;
  const small = document.createElement("small");
  small.textContent = ` ${unit}`;
  line.append(number, small);
  return line;
}

async function fetchHistory(next) {
  const round = historyRound;
  const data = await callApi(
    "GET", next ? `/history?next=${encodeURIComponent(next)}` : "/history");
  if (round !== historyRound) return false;

  historyEntries = next ? [...historyEntries, ...data.entries] : data.entries;
  historyNext = data.next ?? null;
  return true;
}

// 出すページ番号の数(スマホの幅に収まる数)
const HISTORY_NUMBERS = 5;

function showHistory() {
  const start = historyPage * HISTORY_PER_PAGE;
  // 続きがあるときは、まだ読んでいない次のページも、あると分かっている
  const pages = Math.ceil(historyEntries.length / HISTORY_PER_PAGE) + (historyNext ? 1 : 0);

  els.historyList.replaceChildren(
    ...historyEntries.slice(start, start + HISTORY_PER_PAGE).map(historyRow));
  els.historyEmpty.hidden = historyEntries.length > 0;
  els.historyPager.hidden = pages <= 1;
  els.historyPrev.disabled = historyPage === 0;
  els.historyNext.disabled = historyPage >= pages - 1;

  // いまのページが、なるべく真ん中に来るように並べる
  const first = Math.max(0, Math.min(
    historyPage - Math.floor(HISTORY_NUMBERS / 2), pages - HISTORY_NUMBERS));
  const count = Math.min(HISTORY_NUMBERS, pages);
  els.historyNumbers.replaceChildren(...Array.from({ length: count }, (_, i) => {
    const page = first + i;
    const button = document.createElement("button");
    button.textContent = String(page + 1);
    button.setAttribute("aria-label", t(`${page + 1}ページ目`, `Page ${page + 1}`));
    if (page === historyPage) {
      button.setAttribute("aria-current", "page");
    } else {
      button.onclick = () => openHistoryPage(page);
    }
    return button;
  }));
}

// 先頭から読み直して、1ページ目を出す(開いたときと、交換した直後)
async function loadHistory() {
  historyRound++;
  if (!(await fetchHistory(null))) return;
  historyPage = 0;
  showHistory();
}

// ページを移る(足りない分だけ、サーバーから読む)
async function openHistoryPage(page) {
  const readMore = async () => {
    while (historyEntries.length < (page + 1) * HISTORY_PER_PAGE && historyNext) {
      if (!(await fetchHistory(historyNext))) return false;
    }
    return true;
  };

  try {
    const isRead = historyEntries.length > page * HISTORY_PER_PAGE;
    if (!isRead && !(await withLoading(readMore))) return;
  } catch (e) {
    show(e.message);
    return;
  }
  historyPage = page;
  showHistory();
  document.getElementById("historyTitle").scrollIntoView({ block: "start" });
}

// 履歴の読み込みに失敗しても、残高などの表示は止めない
async function refreshHistory() {
  try {
    await loadHistory();
  } catch (e) {
    show(e.message);
  }
}

// ---------- アプリの紐づけ

// 紐づけの手続きを終えて、アプリが受け取りに来るのを待っているもの
// (端末は、アプリが受け取りに来たときに登録される。ブラウザを開いている間、アプリは止まっている)
let pendingPair = null;

// 紐づけのエラー(入力欄のすぐ下に出す)
function setPairError(text) {
  const el = document.getElementById("pairError");
  el.textContent = text || "";
  el.hidden = !text;
}

function setPairStatus(text) {
  document.getElementById("pairStatusText").textContent = text || "";
  document.getElementById("pairStatus").hidden = !text;
}

// 紐づけや解除のあと、ページを開き直さなくても、交換できるアプリを最新にする
function updateLinkedApps(devices) {
  // linked を返さないサーバーのときは、紐づけ済みとして扱ったままにする
  if (!lastBalance?.apps?.every((app) => "linked" in app)) return;
  const apps = lastBalance.apps.map((app) => ({
    ...app,
    linked: devices.some((d) => d.appId === app.appId && !d.pending),
  }));
  if (apps.some((app, i) => app.linked !== lastBalance.apps[i].linked)) {
    showBalance({ ...lastBalance, apps });
  }
}

function showDevices({ devices }) {
  els.deviceCount.textContent = String(devices.length);
  updateLinkedApps(devices);

  // 待っていたアプリが、トークンを受け取って(受け取り前の印が消えて)、完了したら知らせる
  if (
    pendingPair &&
    devices.some(
      (d) =>
        d.appId === pendingPair.appId &&
        !d.pending &&
        d.createdAt * 1000 >= pendingPair.since - 60000
    )
  ) {
    setPairStatus(t(`「${pendingPair.appName}」の紐づけが完了しました。`, `"${pendingPair.appName}" is now linked.`));
    pendingPair = null;
  }

  els.deviceList.replaceChildren();

  for (const device of devices) {
    const item = document.createElement("li");

    // 端末の名前は、アプリ側から送られた文字なので、textContentで表示する
    const left = document.createElement("div");
    const name = document.createElement("div");
    name.className = "rowTitle";
    name.textContent = appNameOf(device.appId, device.appName);
    const sub = document.createElement("div");
    sub.className = "rowSub";
    // 受け取り前(Webで確定したが、アプリがまだトークンを受け取っていない)の端末は、そう分かるようにする
    const linkedAt = new Date(device.createdAt * 1000).toLocaleDateString(t("ja-JP", "en-US"));
    sub.textContent = device.pending
      ? t(`${device.label} ・ アプリに戻ると、紐づけが完了します`, `${device.label} · Return to the app to finish linking`)
      : t(`${device.label} ・ ${linkedAt}に紐づけ`, `${device.label} · Linked on ${linkedAt}`);
    left.append(name, sub);

    const button = document.createElement("button");
    button.className = "pill";
    button.textContent = t("解除", "Unlink");
    button.onclick = () => unlinkDevice(device);

    item.append(left, button);
    els.deviceList.append(item);
  }
}

async function loadDevices() {
  showDevices(await callApi("GET", "/devices"));
}

// 一覧を、自動で最新にする(アプリ側で解除したときや、アプリが紐づけを終えたときのため)
const DEVICE_REFRESH_MS = 5000;

async function refreshDevicesQuietly() {
  if (document.hidden || !sessionStorage.getItem("access_token")) return;

  try {
    await loadDevices();
  } catch {
    // 通信の失敗は、次の更新で取り戻すため、表示しない
  }
}

// 紐づけの直後は、アプリが受け取りに来て完了するまで、短い間隔で確かめる
async function waitForDeviceChange() {
  for (let i = 0; i < 20 && pendingPair; i++) {
    await new Promise((resolve) => setTimeout(resolve, 1500));
    await refreshDevicesQuietly();
  }
}

setInterval(refreshDevicesQuietly, DEVICE_REFRESH_MS);
document.addEventListener("visibilitychange", refreshDevicesQuietly);

// ページに合わせた確認のダイアログ(OKなら true、キャンセルなら false)
// ブラウザ標準の confirm() は、ドメイン名が出て見た目も変えられないため使わない
function confirmDialog({ title, detail, note, okText }) {
  const dialog = document.getElementById("confirmDialog");

  // 古いブラウザなど、dialog が使えないときは、標準の確認で代わりにする
  if (typeof dialog.showModal !== "function") {
    return Promise.resolve(confirm([title, detail, note].filter(Boolean).join("\n")));
  }

  const set = (id, text) => {
    const el = document.getElementById(id);
    el.textContent = text || "";
    return el;
  };

  set("confirmTitle", title);
  document.getElementById("confirmDetail").hidden = !detail;
  set("confirmDetail", detail);
  document.getElementById("confirmNote").hidden = !note;
  set("confirmNoteText", note);
  set("confirmOk", okText);

  return new Promise((resolve) => {
    const ok = document.getElementById("confirmOk");
    const cancel = document.getElementById("confirmCancel");

    const finish = (result) => {
      ok.onclick = cancel.onclick = null;
      dialog.onclose = null;
      if (dialog.open) dialog.close();
      resolve(result);
    };

    ok.onclick = () => finish(true);
    cancel.onclick = () => finish(false);
    // Esc キーなどで閉じたときは、キャンセル
    dialog.onclose = () => finish(false);

    dialog.showModal();
    // 最初のボタンに枠が付かないよう、見出しにフォーカスを置く
    document.getElementById("confirmTitle").focus();
  });
}

async function pairDevice() {
  const code = els.pairingCode.value.trim();

  // 前の紐づけの案内・エラーは、消す
  setPairStatus("");
  setPairError("");

  if (!/^\d{6}$/.test(code)) {
    setPairError(t("6桁の数字を入力してください。", "Enter the 6-digit number."));
    return;
  }

  try {
    // どの端末のコードかを先に確認して、本人に確かめてもらう
    const found = await callApi("POST", "/pairing/lookup", { code });
    const { label, appId } = found;
    const appName = appNameOf(appId, found.appName);

    const ok = await confirmDialog({
      title: t(`「${appName}」を紐づけますか？`, `Link "${appName}"?`),
      detail: t(`端末: ${label}`, `Device: ${label}`),
      note: t("ご自身のアプリに表示されたコードのときだけ、紐づけてください。", "Only link if this code is shown in your own app."),
      okText: t("紐づける", "Link"),
    });
    if (!ok) return;

    await callApi("POST", "/pairing/confirm", { code });
    els.pairingCode.value = "";
    els.message.textContent = "";
    pendingPair = { appId, appName, since: Date.now() };
    // 端末は、確定した時点で、一覧に出る(アプリが受け取るまでは「受け取り前」と表示される)
    await loadDevices();
    els.deviceList.scrollIntoView({ block: "nearest", behavior: "smooth" });
    // アプリがトークンを受け取りに来て、紐づけが完了するまで、一覧を確かめる
    waitForDeviceChange();
  } catch (e) {
    // 入力欄のすぐ下に出す(ページの一番下に出すと、見えない)
    setPairError(e.message);
  }
}

async function unlinkDevice(device) {
  const name = `${appNameOf(device.appId, device.appName)}(${device.label})`;
  const ok = await confirmDialog({
    title: t(`「${name}」の紐づけを解除しますか？`, `Unlink "${name}"?`),
    detail: t(
      "解除すると、この端末では、ポイントが貯まらなくなります。貯めたポイントは、そのまま残ります。",
      "After unlinking, this device will no longer earn points. Points you already have are kept."),
    okText: t("解除する", "Unlink"),
  });
  if (!ok) return;

  try {
    await callApi("DELETE", `/devices/${encodeURIComponent(device.deviceId)}`);
    await loadDevices();
    showNotice(t(`「${name}」の紐づけを解除しました。`, `Unlinked "${name}".`));
  } catch (e) {
    show(e.message);
  }
}

// ボタンを押した1回の操作ごとに、IDを作る。
// 通信が失敗して、同じ操作を送り直しても、サーバーは1回しか実行しない。
let pendingExchange = null;

// 交換の結果(ボタンのすぐ下に出す)。kind は "error" か "ok"
function setExchangeMessage(text, kind) {
  const el = document.getElementById("exchangeMessage");
  el.textContent = text || "";
  el.className = `inlineMessage ${kind || ""}`;
  el.hidden = !text;
}

async function exchange() {
  const points = Number(els.exchangePoints.value);

  // 前の結果は、消す
  setExchangeMessage("");

  if (!Number.isInteger(points) || points <= 0) {
    setExchangeMessage(t("ポイントは、1以上の整数で入力してください。", "Enter a whole number of points (1 or more)."), "error");
    return;
  }
  if (minExchangePoints !== null && points < minExchangePoints) {
    setExchangeMessage(t(`${yen.format(minExchangePoints)}ポイント以上から交換できます。`, `You can exchange from ${yen.format(minExchangePoints)} points.`), "error");
    return;
  }

  const app = chosenApp();
  const { appId } = app;

  // 同じ内容の操作の送り直しなら、同じIDを使う
  if (!pendingExchange || pendingExchange.points !== points || pendingExchange.appId !== appId) {
    pendingExchange = { points, requestId: crypto.randomUUID(), appId };
  }

  exchanging = true;
  els.exchangeButton.disabled = true;

  try {
    showBalance(await callApi("POST", "/exchange", pendingExchange));
    pendingExchange = null;
    const name = appNameOf(appId, app.name);
    const tokens = yen.format(points * app.tokensPerPoint);
    setExchangeMessage(t(
      `${yen.format(points)}ポイントを、${name}の${tokens}トークンに交換しました。`,
      `Exchanged ${yen.format(points)} points for ${tokens} tokens in ${name}.`), "ok");
    await refreshHistory();
  } catch (e) {
    setExchangeMessage(e.message, "error");
  } finally {
    exchanging = false;
    els.exchangeButton.disabled = !canExchange();
  }
}

// ---------- アカウントの削除
//
// 流れ: 説明とメールアドレスの確認 → パスワードを入れてログインし直す → 最後の確認 → 削除
// (ログインし直した時刻は、サーバーが確かめる。直近5分以内でないと、削除されない)

function showDeleteStep(step) {
  els.deleteIntro.hidden = step !== "intro";
  els.deleteForm.hidden = step !== "form";
  els.deleteConfirm.hidden = step !== "confirm";
}

function startDelete() {
  els.deleteEmail.value = "";
  showDeleteStep("form");
  els.deleteEmail.focus();
}

function cancelDelete() {
  sessionStorage.removeItem("pending_delete");
  showDeleteStep("intro");
}

async function continueDelete() {
  const email = readJwt(sessionStorage.getItem("id_token")).email ?? "";
  const typed = els.deleteEmail.value.trim().toLowerCase();

  if (!email || typed !== email.toLowerCase()) {
    show(t("メールアドレスが、ログイン中のものと一致しません。", "The email address does not match the one you are logged in with."));
    return;
  }

  // ログインし直して戻ってきたときに、続きの確認画面を出すための目印
  sessionStorage.setItem("pending_delete", "1");
  await login({ forceLogin: true });
}

async function executeDelete() {
  const button = document.getElementById("deleteExecuteButton");
  button.disabled = true;

  try {
    await callApi("DELETE", "/me");
    sessionStorage.clear();
    render();
    showNotice(t("アカウントを削除しました。ご利用ありがとうございました。", "Your account has been deleted. Thank you for using our service."));
  } catch (e) {
    show(e.message);
    // 5分を過ぎたなどで、削除できなかったときは、最初からやり直してもらう
    sessionStorage.removeItem("pending_delete");
    showDeleteStep("intro");
  } finally {
    button.disabled = false;
  }
}

// ---------- 画面

function render() {
  const idToken = sessionStorage.getItem("id_token");

  if (!idToken) {
    els.signedOut.hidden = false;
    els.signedIn.hidden = true;
    return;
  }

  els.email.textContent = readJwt(idToken).email ?? t("(メールアドレス不明)", "(unknown email)");
  els.signedOut.hidden = true;
  els.signedIn.hidden = false;
}

// 自動で入れるのは入力欄まで。紐づけるかどうかは、本人が内容を見て決める
function fillPendingPairingCode() {
  const pending = sessionStorage.getItem("pending_pair");
  if (!pending) return;

  sessionStorage.removeItem("pending_pair");
  els.pairingCode.value = pending;
  els.pairingCode.scrollIntoView({ block: "center" });
  showNotice(t("アプリのコードを入力しました。内容を確かめて、「紐づける」を押してください。", "The code from the app has been filled in. Check it and press \"Link\"."));
}

async function main() {
  if (!cognitoDomain || !clientId) {
    show(t("config.js に、Cognito のドメインとクライアントIDを入れてください。", "Set the Cognito domain and client ID in config.js."));
    return;
  }

  document.getElementById("loginButton").onclick = () => login();
  document.getElementById("logoutButton").onclick = logout;
  document.getElementById("exchangeButton").onclick = exchange;
  document.getElementById("pairingButton").onclick = pairDevice;
  document.getElementById("deleteStartButton").onclick = startDelete;
  document.getElementById("deleteContinueButton").onclick = () =>
    continueDelete().catch((e) => show(e.message));
  document.getElementById("deleteCancelButton").onclick = cancelDelete;
  document.getElementById("deleteCancelConfirmButton").onclick = cancelDelete;
  document.getElementById("deleteExecuteButton").onclick = executeDelete;
  els.historyPrev.onclick = () => openHistoryPage(historyPage - 1);
  els.historyNext.onclick = () => openHistoryPage(historyPage + 1);

  const query = new URLSearchParams(location.search);

  // アプリの「Webを開く」から来たときは、コードを入力欄に入れる(ログインを挟むため、保存しておく)
  const pair = query.get("pair");
  if (/^\d{6}$/.test(pair ?? "")) {
    sessionStorage.setItem("pending_pair", pair);
    history.replaceState(null, "", location.pathname);
  }

  try {
    if (query.get("error")) {
      throw new Error(t(`ログインできませんでした: ${query.get("error")}`, `Login failed: ${query.get("error")}`));
    }
    if (query.get("code")) {
      await withLoading(() => handleCallback(query.get("code"), query.get("state")));
    }
  } catch (e) {
    show(e.message);
  }

  render();

  // 削除の途中で、パスワードを入れてログインし直して戻ってきたときだけ、最後の確認を出す
  // (ログインし直さずに開き直したときは、途中の状態を捨てる)
  if (sessionStorage.getItem("pending_delete")) {
    if (query.get("code") && sessionStorage.getItem("access_token")) {
      showDeleteStep("confirm");
      els.deleteConfirm.scrollIntoView({ block: "center" });
    } else {
      sessionStorage.removeItem("pending_delete");
    }
  }

  if (sessionStorage.getItem("access_token")) {
    try {
      await withLoading(() => Promise.all([loadBalance(), loadHistory(), loadDevices()]));
      fillPendingPairingCode();
    } catch (e) {
      show(e.message);
      render();
    }
  }
}

main();
