cd ~/MyFirstApp
mkdir -p assets
[ -f ~/Desktop/Notchly_Icon.png ] && cp ~/Desktop/Notchly_Icon.png assets/Notchly_Icon.png

cat << 'EOF' > README.md
<p align="center">
  <img src="assets/Notchly_Icon.png" width="128" height="128" alt="Notchly Icon">
</p>

<h1 align="center">Notchly</h1>

<p align="center">
  Macのノッチに、新しい生命を。<br>
  時計タイマー、再生中の音楽、充電ステータス、AirPodsの接続をノッチに集約するmacOSネイティブユーティリティ。
</p>

<p align="center">
  <a href="https://github.com">
    <img src="https://shields.io" alt="Download">
  </a>
  <img src="https://shields.io" alt="macOS 14.0+">
  <img src="https://shields.io" alt="Swift">
</p>

---

## 主な機能

- **時計タイマー連携**  
  Mac標準「時計」アプリのカウントダウンを自動検出します。アイランドにカーソルを合わせると展開し、一時停止・再開・キャンセルをノッチから直接操作できます。
- **音楽コントロール & アートワーク表示**  
  Apple Music や Spotify の再生曲名・アーティスト・アルバムアートワークをリアルタイム表示します。一時停止中もアイランドを維持し、ワンクリックで再生を再開できます。
- **ハードウェア HUD 通知**  
  電源ケーブル接続時の充電リング表示、バッテリー残量低下の警告、AirPods や Bluetooth 機器の接続通知が滑らかにポップアップします。
- **フルスクリーン自動非表示**  
  動画鑑賞やアプリのフルスクリーン切り替えを自動検知し、アイランドが画面上端へ吸い込まれるように自動で隠れます。
- **100% ネイティブ軽量設計**  
  SwiftUI と AppKit のみで構築されており、待機時のCPU・バッテリー負荷を最小限に抑えています。

## インストール方法

1. [Releases](https://github.com) から最新の **`Notchly_Installer.dmg`** をダウンロードします。
2. ダウンロードした `.dmg` を開き、**Notchly** を **アプリケーション** フォルダへドラッグ＆ドロップします。
3. 初回起動時に表示されるセットアップ画面から、以下のプライバシー権限を許可します。
   - **アクセシビリティ**: 「時計」アプリのタイマー検出・操作に使用
   - **オートメーション**: Apple Music / Spotify の再生情報取得と操作に使用
   - **Bluetooth**: AirPods や周辺機器の接続通知に使用

## ソースからのビルド方法

```bash
git clone https://github.com
cd Notchly
./build_app.sh
```

## 動作環境

- **OS**: macOS Sonoma 14.0 以降（macOS Sequoia / macOS Tahoe 対応）
- **チップ**: Apple Silicon（M1 / M2 / M3 / M4）および Intel Mac
- **対応モデル**: ノッチ搭載 MacBook Pro / MacBook Air ほか、すべての Mac（外部ディスプレイやノッチ非搭載モデルではフローティングアイランド表示に自動対応）

## ライセンス

[MIT License](LICENSE)
EOF

python3 - << 'PY'
import subprocess, re
url = subprocess.check_output(["git", "remote", "get-url", "origin"], text=True).strip()
m = re.search(r"github\.com[:/]([^/]+)/", url)
if m:
    owner = m.group(1)
    s = open("README.md", encoding="utf-8").read().replace("OWNER_NAME", owner)
    open("README.md", "w", encoding="utf-8").write(s)
    print(f"✅ OWNER_NAME を {owner} に自動設定しました")
PY

git add README.md assets/Notchly_Icon.png .gitignore
git commit -m "Add README.md with app icon and documentation"
git push
