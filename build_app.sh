#!/bin/bash
set -e

EXEC_NAME="MyFirstApp"
APP_BUNDLE_NAME="Notchly"
BUNDLE_ID="com.haruomi.notchly"
VERSION="1.0.0"

echo "1. リリースビルドを実行中..."
swift build -c release

echo "2. ${APP_BUNDLE_NAME}.app バンドルを組み立て中..."
rm -rf dist
mkdir -p "dist/${APP_BUNDLE_NAME}.app/Contents/MacOS"
mkdir -p "dist/${APP_BUNDLE_NAME}.app/Contents/Resources"

cp ".build/release/${EXEC_NAME}" "dist/${APP_BUNDLE_NAME}.app/Contents/MacOS/${EXEC_NAME}"
chmod +x "dist/${APP_BUNDLE_NAME}.app/Contents/MacOS/${EXEC_NAME}"

if [ -f "AppIcon.icns" ]; then
    cp AppIcon.icns "dist/${APP_BUNDLE_NAME}.app/Contents/Resources/AppIcon.icns"
fi

cat << PLIST > "dist/${APP_BUNDLE_NAME}.app/Contents/Info.plist"
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://apple.com">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>${EXEC_NAME}</string>
    <key>CFBundleIconFile</key>
    <string>AppIcon</string>
    <key>CFBundleIdentifier</key>
    <string>${BUNDLE_ID}</string>
    <key>CFBundleName</key>
    <string>${APP_BUNDLE_NAME}</string>
    <key>CFBundleDisplayName</key>
    <string>${APP_BUNDLE_NAME}</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleShortVersionString</key>
    <string>${VERSION}</string>
    <key>CFBundleVersion</key>
    <string>1</string>
    <key>LSMinimumSystemVersion</key>
    <string>26.0</string>
    <key>NSHighResolutionCapable</key>
    <true/>
    <key>NSPrincipalClass</key>
    <string>NSApplication</string>
    <key>NSCameraUsageDescription</key>
    <string>2D顔認証（Face ID風ロック解除・ウェルカム演出）に内蔵カメラを使用します。</string>
    <key>NSBluetoothAlwaysUsageDescription</key>
    <string>AirPodsやBluetoothデバイスの接続通知をアイランドに表示するために使用します。</string>
    <key>NSAppleEventsUsageDescription</key>
    <string>Apple MusicやSpotifyの再生状況の取得および操作に使用します。</string>
</dict>
</plist>
PLIST

echo "3. 固定証明書で署名（権限を永続維持）..."
xattr -cr "dist/${APP_BUNDLE_NAME}.app"
codesign --force --deep --sign "NotchlyLocalSign" "dist/${APP_BUNDLE_NAME}.app" 2>/dev/null || codesign --force --deep --sign - "dist/${APP_BUNDLE_NAME}.app"

echo "4. 旧アプリを終了し、/Applications へ自動上書きインストール＆起動..."
pkill -x "${EXEC_NAME}" 2>/dev/null || true
sleep 0.5
rm -rf "/Applications/${APP_BUNDLE_NAME}.app"
cp -R "dist/${APP_BUNDLE_NAME}.app" "/Applications/${APP_BUNDLE_NAME}.app"
open "/Applications/${APP_BUNDLE_NAME}.app"

echo "✅ 自動更新＆起動が完了しました！"
