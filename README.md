<p align="center">
  <img src="assets/Notchly_Icon.png" width="120" height="120" alt="Notchly Icon">
</p>

<h1 align="center">Notchly</h1>

<p align="center">
  Macのノッチを、リアルタイムなライブアクティビティへ。<br>
  タイマー・音楽・充電・Bluetooth機器の接続をノッチに集約するmacOSネイティブユーティリティ。
</p>

<p align="center">
  <a href="https://github.com">
    <img src="https://img.shields.io/badge/Download-Notchly_Installer.dmg-0071e3" alt="Download">
  </a>
  <img src="https://img.shields.io/badge/macOS-14.0%2B-black" alt="macOS">
  <img src="https://img.shields.io/badge/Swift-SwiftUI_%26_AppKit-orange" alt="Swift">
</p>



---

## 主な機能

- **時計タイマー連携**: Mac標準「時計」アプリのタイマーを自動検出し、ホバー展開から一時停止・再開・キャンセルが可能
- **音楽コントロール & ジャケット表示**: Apple Music / Spotify の再生曲とアートワークを表示（一時停止中も待機表示してワンクリック再開）
- **ハードウェア通知 HUD**: 充電リング表示、バッテリー低下警告、AirPods や Bluetooth 機器の接続ポップアップ
- **フルスクリーン自動非表示**: 映画やアプリのフルスクリーン時は画面上端へ自動で隠れるスマート設計

## インストール方法

1. [Releases](https://github.com) から **`Notchly_Installer.dmg`** をダウンロードして開きます。
2. **Notchly** を **アプリケーション** フォルダへドラッグします。
3. 初回起動時の設定画面から「アクセシビリティ」「オートメーション」「Bluetooth」の権限を許可します。

## インストールと初回起動の方法

1. ダウンロードした `Notchly_Installer.dmg` を開き、`Notchly` を `Applications` フォルダにドラッグ＆ドロップします。
2. 初回起動時は、Appleの公証（Notarization）未取得のためセキュリティ警告が表示されます。以下の手順で起動してください。

### 初回起動の手順（macOS Sequoia 15 以降）
1. `Applications` フォルダ内の `Notchly` をダブルクリックします（「開発元を確認できないため開けません」という警告が出たら「完了」または「OK」を押します）。
2. Macの **「システム設定」＞「プライバシーとセキュリティ」** を開きます。
3. 画面を下にスクロールし、セキュリティ欄にある **「“Notchly”はブロックされました〜」の横の「このまま開く」** をクリックします。
4. 確認画面で再度 **「このまま開く」** を押し、パスワード（またはTouch ID）を入力すると起動します。

### 初回起動の手順（macOS Sonoma 14 以前）
1. `Applications` フォルダ内の `Notchly` を **Controlキーを押しながらクリック（または右クリック）** します。
2. メニューから **「開く」** を選択し、警告ダイアログでもう一度 **「開く」** をクリックします。

※ 2回目以降は通常通りダブルクリックで起動できます。


## ソースからのビルド

```bash
git clone https://github.com/Notchly-App/Notchly.git
cd Notchly
./build_app.sh
```

## 動作環境 & ライセンス

- **対応OS / チップ**: macOS Sonoma 14.0 以降 / Apple Silicon & Intel Mac
- **ライセンス**: [MIT License](LICENSE)
