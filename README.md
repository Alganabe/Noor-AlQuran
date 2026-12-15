# Noor - نور - Real Android App

## What is this?
This is the REAL app project (Flutter), not a web preview. It becomes a real APK for Google Play.

## Why web preview failed for Quran + Audio?
Web preview blocks external fetch URLs. Real Android app does NOT block them, and Quran text is stored INSIDE the app (offline).

## Steps to build APK (15 min)

1. Install Flutter: https://docs.flutter.dev/get-started/install
2. Install Android Studio
3. Open this folder in Android Studio / VS Code
4. Run: flutter pub get
5. Download full Quran JSON (offline):
   - Go to https://tanzil.net/download/ or https://api.alquran.cloud/v1/quran/quran-uthmani
   - Save as assets/quran/quran.json
   - Full list of 114 surahs is in assets/quran/surahs.json (already included template)
6. Audio - NO download needed, it streams from:
   - Alafasy: https://server8.mp3quran.net/afs/001.mp3 (001 = Surah number, padded to 3 digits)
   - Al-Qatami: https://server6.mp3quran.net/qtm/001.mp3
   - AbdulBasit: https://server7.mp3quran.net/basit/001.mp3
   - If one fails, app auto-switches to Alafasy.
7. Run on phone: flutter run
8. Build APK: flutter build apk --release
   APK will be in build/app/outputs/flutter-apk/app-release.apk
9. Publish to Google Play:
   - Create Google Play Developer account ($25 once)
   - Create new app: name "Noor - نور", category: Lifestyle / Books
   - Upload APK / AAB: flutter build appbundle --release
   - Add icon, screenshots, description Arabic + German, Privacy Policy (no data collected)
   - Submit for review (3-7 days)

## Features
- Prayer times Melle, Germany (adhan package, auto by location)
- Quran 114 surahs - Reading (offline file) + Listening (2 tabs)
- Adhkar many, Duas 30+, Tasbih counter, Hadith daily, Qibla 129°
- Arabic + German toggle, No Ads, No Music, No tracking
- For Ajr - صدقة جارية

## Files
- lib/main.dart - full app code
- pubspec.yaml - dependencies
- assets/quran/surahs.json - list
