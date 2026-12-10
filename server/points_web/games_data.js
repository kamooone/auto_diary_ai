// ゲームの紹介の一覧(ゲームを足すときは、ここに1つ足すだけ)
//
//   id       : ゲームのID(サーバーのアプリ一覧 APPS と同じ名前にする)
//   name     : ゲームの名前
//   summary  : 紹介の文(1〜2文)
//   points   : ポイントの貯まり方の説明
//   icon     : アイコンの画像(同じフォルダに置いたファイル名)。なければ、頭文字を表示する
//   storeUrl : Google Play のページのアドレス。まだ公開していないときは、空にする(ボタンを出さない)
//   iosUrl   : App Store のページのアドレス。この項目があるゲームだけ、iOSのアプリから開いたときに出る
//              (項目がなければ、iOSには出さない。まだ公開していないときは、空にする(ボタンを出さない))
//   nameEn・summaryEn・pointsEn : 英語のページに出す文
window.GAMES = [
  {
    id: "escape_2",
    name: "脱出させるなゲーム",
    summary: "迷路を走って塀の部品を拾い、脱獄囚の出口をふさごう。ダッシュで脱獄囚をすくませるのがコツ。",
    points: "ステージをクリアすると、ステージごとに100〜900ポイントが貯まります。敵を捕まえると、ボーナスのポイントももらえます。",
    nameEn: "Don't Let Them Escape!",
    summaryEn: "Run through the maze, collect wall pieces and block the escaping prisoner's way out. Tip: dash to make the prisoner freeze.",
    pointsEn: "Clear a stage to earn 100 to 900 points, depending on the stage. Catching enemies earns bonus points.",
    icon: "escape_2.png",
    storeUrl: "https://play.google.com/store/apps/details?id=com.Kamooone.escapegame2",
  },
];

// 成果の種類(サーバーの EVENT_RULES・APP_EVENT_RULES の名前)の、英語の呼び方
window.eventLabelEn = function (type) {
  if (type === "stage_clear") return "Stage clear";
  let m = /^clear_(\d+)_(\d+)$/.exec(type);
  if (m) return `Stage ${m[1]}-${m[2]} clear`;
  m = /^catch_bonus_(\d+)$/.exec(type);
  if (m) return `Catch bonus (${m[1]} ${m[1] === "1" ? "enemy" : "enemies"})`;
  return null;
};
