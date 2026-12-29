#!/usr/bin/env bash
# Builds the CNG Driver 3D debug APK (landscape, offline) for an Android phone.
# Run from this folder (cng-driver-android/). Needs: Node.js LTS, JDK 17, Android SDK (ANDROID_HOME set).
set -e

if [ ! -f www/three.min.js ]; then
  echo "ERROR: put three.min.js (Three.js r128) inside the www/ folder first. See README.md, step 'Offline setup'."
  exit 1
fi

# 1. Install Capacitor (first run only)
[ -d node_modules ] || npm install

# 2. Create the Android project (first run only)
[ -d android ] || npx cap add android

# 3. Force landscape on the phone (idempotent)
MANIFEST=android/app/src/main/AndroidManifest.xml
if ! grep -q 'sensorLandscape' "$MANIFEST"; then
  sed -i 's/android:name=".MainActivity"/android:name=".MainActivity" android:screenOrientation="sensorLandscape"/' "$MANIFEST"
fi
grep -q 'sensorLandscape' "$MANIFEST" || { echo "ERROR: could not set landscape in $MANIFEST"; exit 1; }

# 4. Copy the game into the Android project and build the APK
npx cap sync android
cd android
chmod +x gradlew
./gradlew assembleDebug
cd ..

echo ""
echo "Done. APK file: android/app/build/outputs/apk/debug/app-debug.apk"
echo "Copy it to your phone, allow 'Install unknown apps', and install it."
