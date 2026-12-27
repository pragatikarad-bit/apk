@echo off
TITLE Abhyasmitra Parent App — Play Store APK & AAB Builder
echo ========================================================
echo Abhyasmitra Parent App Builder (Bubblewrap TWA)
echo ========================================================

where npm >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is required but not found in PATH. Please install Node.js (https://nodejs.org).
    pause
    exit /b 1
)

echo [1/3] Checking / Installing Bubblewrap CLI...
call npm install -g @bubblewrap/cli >nul 2>&1

echo [2/3] Generating Keystore if not present...
if not exist android.keystore (
    keytool -genkey -v -keystore android.keystore -alias abhyasmitra -keyalg RSA -keysize 2048 -validity 10000 -storepass abhyasmitra123 -keypass abhyasmitra123 -dname "CN=Pragati Education, OU=Abhyasmitra, O=Pragati, L=Karad, ST=Maharashtra, C=IN"
    echo [OK] Created android.keystore successfully.
)

echo [3/3] Building Android App Bundle (.aab) and Signed APK (.apk)...
call bubblewrap build --manifest ./twa-manifest.json

echo ========================================================
echo Build Completed! Check for app-release-signed.apk and app-release-bundle.aab.
echo ========================================================
pause
