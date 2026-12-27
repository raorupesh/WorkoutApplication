![WorkoutRival project preview](docs/branding/github-social-preview.png)

# Workout Application

**Workout Application** is a **mobile app** built with **Flutter** and **Firebase** that lets users **download workouts from URLs**, track exercises, and compete with friends. Users can perform workouts **solo** or start **friendly competitions** by scanning a QR code with friends. Scores are assigned based on completed targets, making fitness engaging, social, and goal-oriented.  

This project demonstrates **mobile app development, real-time database integration, interactive features, and personalized workout tracking**.  

---

## ✨ Features  

- 📥 **Workout Import** – Automatically add workouts from URLs to the local device  
- 🏋️ **Exercise Tracking** – Record completed exercises and monitor performance  
- 🏆 **Scoring System** – Earn points based on targets achieved for each workout  
- 👥 **Social Competitions** – Challenge friends via QR code and workout together  
- 📊 **Workout History** – View past workouts and track progress over time  
- 🔔 **Reminders & Notifications** – Stay on schedule with alerts and push notifications  
- ⚡ **Offline Support** – Workouts stored locally for access without internet  

---

## 🛠️ Tech Stack  

- **Frontend:** Flutter (cross-platform mobile app)  
- **Backend & Database:** Firebase (Firestore / Realtime Database)  
- **Authentication:** Firebase Authentication (Email/Google Sign-In)  
- **Storage:** Firebase Storage (for downloaded workouts)  
- **Notifications:** Firebase Cloud Messaging (FCM)  

---

## 🚀 Getting Started  

### Prerequisites  

- Flutter SDK (latest stable version)  
- Firebase project configured with Authentication & Firestore  
- Device or emulator to run the app  

---

## 📱 Running on Your Phone (Testing)

Steps to install and run this app on a physical **Android** device via USB. (This project currently targets Android first — iOS setup is not finalized yet.)

### 1. Install the Flutter SDK

- Download from https://docs.flutter.dev/get-started/install and unzip it somewhere permanent (e.g. `C:\src\flutter`).
- Add `<flutter-install-dir>\bin` to your system `PATH`.
- Open a **new** terminal and confirm it resolves:
  ```
  flutter --version
  ```
  > ⚠️ If this machine previously had `C:\Users\raoru\FlutterSDK\bin` on `PATH` but that folder doesn't actually exist, remove the stale entry and point `PATH` at wherever you actually installed the SDK.
- Run the built-in doctor and fix anything it flags (Android toolchain, Android Studio, accepted licenses):
  ```
  flutter doctor
  ```

### 2. Enable USB debugging on your phone

1. Settings → About phone → tap **Build number** 7 times to unlock Developer Options.
2. Settings → Developer Options → enable **USB debugging**.
3. Connect your phone to your computer with a USB cable and accept the "Allow USB debugging?" prompt on the phone.

### 3. Confirm the device is detected

From the project root:
```
flutter devices
```
Your phone should appear in the list. If it doesn't, run `flutter doctor` again and check the Android platform tools / drivers are installed.

### 4. Install dependencies

```
flutter pub get
```

### 5. Run the app

```
flutter run
```
This installs a debug build on your phone and hot-reloads on save (press `r` to hot reload, `R` to hot restart, `q` to quit). If you have multiple devices/emulators connected, target your phone explicitly:
```
flutter run -d <device-id>   # device-id from `flutter devices`
```

### 6. (Optional) Build a standalone APK to sideload

If you'd rather install a build without keeping a cable/terminal session open:
```
flutter build apk --debug
```
The APK lands at `build/app/outputs/flutter-apk/app-debug.apk`. Copy it to your phone and install it directly, or push it via adb:
```
adb install build/app/outputs/flutter-apk/app-debug.apk
```
(A `--release` build will fail to sign properly for a real Play Store upload until the release signing config is set up — fine for local sideload testing in the meantime.)

### What to test right now

- **Build My Weekly Plan** (new): Home screen → "Build My Weekly Plan" → step through body info, diet, goal, and schedule → confirm the loading screen appears → verify the generated weekly plan matches the goal and days you picked. This flow is functionality-only for now — nothing is saved yet, so leaving the results screen discards the plan.
- Existing flows: workout URL import, solo workout recording, workout history tabs, and QR-code-based competitive/collaborative workouts (needs a second device or emulator to fully test the "compete with a friend" path).

---

## 🎯 How It Works

1. Paste a workout URL to download it locally
2. Perform exercises **solo** or **with friends** via QR code competitions
3. Record completion and earn a **score** based on targets met
4. Track your performance and compare with friends

---

## 🎯 Why This Project Matters

* Demonstrates **Flutter mobile app development with Firebase integration**
* Showcases **dynamic content import and offline support**
* Introduces **social and competitive fitness features**
* Highlights ability to build **real-time, interactive, and user-friendly mobile applications**

---

## Project guide

[Business requirements](ENGINEERING.md#business-requirements) · [Architecture](ENGINEERING.md#architecture) · [SDLC](ENGINEERING.md#software-development-lifecycle) · [Future enhancements](ENGINEERING.md#future-enhancements)

The [MIT license](LICENSE) covers original contributions by Rupeshwar Rao. Other contributors retain their rights. Third-party code, course materials, datasets, media and dependencies remain subject to their respective terms.
