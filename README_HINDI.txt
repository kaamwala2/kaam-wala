KAAM WALA ADMIN STARTER

Included:
- Firebase phone OTP login
- Firestore worker profiles pending approval
- Admin moderation UI to approve/delete pending workers
- Admin job moderation (close jobs)
- Search approved workers and browse open jobs
- Photo URL placeholder (not actual image picker/upload)

Setup (computer required):
1) Install Flutter, Android Studio, Firebase CLI.
2) Create Firebase project; enable Phone Authentication and Firestore.
3) Extract ZIP; run flutter pub get.
4) Install FlutterFire CLI: dart pub global activate flutterfire_cli
5) Run flutterfire configure.
6) In lib/main.dart, import firebase_options.dart and replace Firebase.initializeApp()
   with Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform).
7) Deploy rules: firebase deploy --only firestore:rules (after Firebase CLI setup).
8) Run flutter run or build: flutter build apk --release.

ADMIN ROLE:
Admin page requires users/{your UID}.role == 'admin'. Assign this role only through
trusted Admin SDK or tightly controlled console access. Never let ordinary users
set admin role. Test rules in Firebase Emulator before launch.

Prototype, not a ready APK. Photo URL field is a placeholder; image upload, privacy
policy, abuse moderation, account deletion, maps and production security review
are still needed.
