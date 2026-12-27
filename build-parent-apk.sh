#!/usr/bin/env bash
set -e
echo "========================================================"
echo "Abhyasmitra Parent App Builder (Bubblewrap TWA - Linux/macOS)"
echo "========================================================"

if ! command -v npm &> /dev/null; then
    echo "[ERROR] Node.js is required but not installed."
    exit 1
fi

echo "[1/3] Installing Bubblewrap CLI..."
npm install -g @bubblewrap/cli

echo "[2/3] Generating Keystore if not present..."
if [ ! -f android.keystore ]; then
    keytool -genkey -v -keystore android.keystore -alias abhyasmitra -keyalg RSA -keysize 2048 -validity 10000 -storepass abhyasmitra123 -keypass abhyasmitra123 -dname "CN=Pragati Education, OU=Abhyasmitra, O=Pragati, L=Karad, ST=Maharashtra, C=IN"
    echo "[OK] android.keystore generated."
fi

echo "[3/3] Building Android App Bundle (.aab) and Signed APK (.apk)..."
bubblewrap build --manifest ./twa-manifest.json

echo "========================================================"
echo "Build finished successfully!"
echo "========================================================"
