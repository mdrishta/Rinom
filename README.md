# CNG Driver 3D: Android APK (landscape, offline)

This folder is a ready Android project. The game is already in `www/index.html`.

## Quick build (on your computer)
1. Download `three.min.js` (Three.js r128) from `https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js`, save it as `three.min.js` and put it in the `www/` folder.
2. Open a terminal in this folder and run `bash build.sh`.
3. Copy `android/app/build/outputs/apk/debug/app-debug.apk` to the phone and install it.

Requirements: Node.js LTS, JDK 17, Android Studio with the SDK (`ANDROID_HOME` set).

The detailed manual steps below still work if the script fails.

## Files
- `../cng_driver_3d.html` : the game (copy it to `www/index.html`)
- `capacitor.config.json` : Capacitor settings

## Build steps (on your computer)

1. Install Node.js (LTS) and Android Studio.
2. Create a project folder and install Capacitor:

   ```
   npm init -y
   npm install @capacitor/core @capacitor/cli @capacitor/android
   ```

3. Copy `capacitor.config.json` into the project root.
4. Create `www/` and copy the game in as `index.html`:

   ```
   mkdir www
   cp /path/to/cng_driver_3d.html www/index.html
   ```

5. Add the Android project and sync:

   ```
   npx cap add android
   npx cap sync android
   ```

6. Force landscape. Open `android/app/src/main/AndroidManifest.xml` and find the `<activity>` tag for `.MainActivity`. Add this attribute:

   ```
   android:screenOrientation="sensorLandscape"
   ```

   `sensorLandscape` lets the phone rotate between the two landscape positions. The game will not switch to portrait.

7. Open the project in Android Studio:

   ```
   npx cap open android
   ```

8. In Android Studio choose **Build → Build Bundle(s) / APK(s) → Build APK(s)**. The APK is saved under `android/app/build/outputs/apk/debug/`.

## Notes
- Offline setup (required for offline play): download Three.js r128 from `https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js` (open it in a browser and save as `three.min.js`). Put that file in the `www/` folder next to `index.html`. Then run `npx cap sync android` again. The game loads the local file, so no internet is needed.
- The HTML falls back to the CDN only if the local file is missing, so if the APK shows a blank screen offline, check that `three.min.js` is in `www/`.
- The game also works in portrait, but landscape is the intended mode.
- The APK made this way is a debug build. For Play Store upload you need a signed release build (**Build → Generate Signed Bundle / APK**).
