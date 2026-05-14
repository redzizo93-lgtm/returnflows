# ReturnFlow Android APK — Build Instructions

## Prerequisites

- **Android Studio** Hedgehog (2023.1.1) or newer
- **JDK 17** (bundled with Android Studio)
- **Google Firebase account** (for push notifications — optional)

---

## Step 1 — Update the App URL

Open `app/src/main/kotlin/com/returnflow/app/MainActivity.kt` and update the `APP_URL` constant to your production URL:

```kotlin
const val APP_URL = "https://YOUR-REPLIT-DOMAIN.replit.app/returnflow/"
```

Your current dev URL (works immediately for testing):
```
https://af35122b-0fa9-4991-abf5-70d2f02de17b-00-20wx738jwxyew.spock.replit.dev/returnflow/
```

---

## Step 2 — Setup Firebase (Push Notifications)

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project → Add Android app
3. Package name: `com.returnflow.app`
4. Download `google-services.json`
5. Place it at: `app/google-services.json` (replacing the `.example` file)

> **Skip this step** if you don't need push notifications — just remove the Firebase dependencies from `app/build.gradle` and the `PushNotificationService` from the manifest.

---

## Step 3 — Build the Debug APK (for testing)

```bash
./gradlew assembleDebug
```

Output: `app/build/outputs/apk/debug/app-debug.apk`

Install on device:
```bash
adb install app/build/outputs/apk/debug/app-debug.apk
```

---

## Step 4 — Build the Release APK

### Create a keystore (first time only):
```bash
keytool -genkey -v -keystore returnflow.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias returnflow
```

### Configure signing in `app/build.gradle`:
```groovy
signingConfigs {
    release {
        storeFile file("returnflow.jks")
        storePassword "your-store-password"
        keyAlias "returnflow"
        keyPassword "your-key-password"
    }
}
buildTypes {
    release {
        signingConfig signingConfigs.release
        // ... other config
    }
}
```

### Build:
```bash
./gradlew assembleRelease
```

Output: `app/build/outputs/apk/release/app-release.apk`

---

## App Features

| Feature | Implementation |
|---------|---------------|
| WebView | Full-screen WebView loading ReturnFlow web app |
| Splash Screen | 1.8s branded splash on app launch |
| Camera | Permission requested on first launch (for barcode scanner) |
| Offline Detection | Shows friendly error page with retry button |
| Pull-to-refresh | Swipe down to reload the app |
| Back navigation | Hardware back button navigates within WebView |
| Push Notifications | Firebase Cloud Messaging (FCM) |
| Session persistence | Returns to last viewed page after backgrounding |
| JS Bridge | `AndroidBridge.isOnline()` / `AndroidBridge.getPlatform()` |

---

## Package Details

| Setting | Value |
|---------|-------|
| Package name | `com.returnflow.app` |
| App name | ReturnFlow |
| Min Android | API 24 (Android 7.0) |
| Target Android | API 34 (Android 14) |
| Version | 1.0.0 (versionCode 1) |

---

## Sending Push Notifications

Once Firebase is configured, send notifications from the Firebase Console → Cloud Messaging → Send your first message, or via the FCM REST API:

```bash
curl -X POST https://fcm.googleapis.com/fcm/send \
  -H "Authorization: key=YOUR_SERVER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "to": "/topics/all",
    "notification": {
      "title": "Nouveau colis retourné",
      "body": "SD000123456MA vient d'\''être retourné"
    }
  }'
```
