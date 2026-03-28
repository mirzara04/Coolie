# Setup Checklist - Parcel Delivery Platform

Use this checklist to ensure everything is configured correctly before your interview.

## Pre-Setup Requirements

- [ ] Flutter SDK installed (3.0.0+)
- [ ] Android Studio / VS Code installed
- [ ] Android device or emulator available
- [ ] Chrome browser installed
- [ ] Node.js installed (for Firebase CLI)
- [ ] Firebase account created
- [ ] Git installed

## Firebase Setup

### Firebase Console
- [ ] Created new Firebase project
- [ ] Enabled Email/Password authentication
- [ ] Created Firestore database (test mode)
- [ ] Enabled Firebase Storage
- [ ] Added Firestore security rules
- [ ] Enabled Firebase Hosting

### Firebase CLI
- [ ] Installed Firebase CLI: `npm install -g firebase-tools`
- [ ] Logged in: `firebase login`
- [ ] Verified login: `firebase projects:list`

### FlutterFire Configuration
- [ ] Installed FlutterFire CLI: `dart pub global activate flutterfire_cli`
- [ ] Ran: `flutterfire configure`
- [ ] Selected Android platform
- [ ] Selected Web platform
- [ ] Generated `firebase_options.dart`
- [ ] Downloaded `google-services.json` (Android)

## Project Setup

### Dependencies
- [ ] Ran: `flutter pub get`
- [ ] No dependency errors
- [ ] All packages resolved

### Android Configuration
- [ ] `google-services.json` in `android/app/`
- [ ] Updated `android/app/build.gradle`
- [ ] Updated `android/build.gradle`
- [ ] Verified `AndroidManifest.xml`
- [ ] Set minSdkVersion to 21

### Web Configuration
- [ ] Updated `web/index.html`
- [ ] Updated `web/manifest.json`
- [ ] Firebase config in `firebase_options.dart`

## Testing

### Android Testing
- [ ] Connected device/emulator
- [ ] Ran: `flutter run`
- [ ] App launches successfully
- [ ] No console errors
- [ ] Firebase connection works

### Web Testing
- [ ] Ran: `flutter run -d chrome`
- [ ] App loads in browser
- [ ] No console errors
- [ ] Firebase connection works

### Feature Testing
- [ ] User registration works
- [ ] User login works
- [ ] Post trip works
- [ ] Post package works
- [ ] Trip list displays
- [ ] Trip filtering works
- [ ] Trip details show correctly
- [ ] Chat creation works
- [ ] Real-time messaging works
- [ ] Profile page displays
- [ ] Logout works

## Build & Deploy

### Android Build
- [ ] Ran: `flutter build apk --release`
- [ ] Build completed successfully
- [ ] APK file exists at `build/app/outputs/flutter-apk/app-release.apk`
- [ ] Tested APK on device
- [ ] APK size is reasonable (<50MB)

### Web Build
- [ ] Ran: `flutter build web`
- [ ] Build completed successfully
- [ ] Files exist in `build/web/`
- [ ] No build errors

### Web Deployment
- [ ] Ran: `firebase init hosting`
- [ ] Configured public directory as `build/web`
- [ ] Configured as single-page app
- [ ] Ran: `firebase deploy --only hosting`
- [ ] Deployment successful
- [ ] Web app accessible at Firebase URL
- [ ] All features work on deployed version

## Demo Preparation

### Sample Data
- [ ] Created traveler demo account
- [ ] Created sender demo account
- [ ] Posted 2-3 sample trips
- [ ] Posted 1-2 sample packages
- [ ] Tested chat between accounts

### Demo Accounts
```
Traveler Account:
Email: traveler@demo.com
Password: demo123456

Sender Account:
Email: sender@demo.com
Password: demo123456
```

### Demo Flow Practice
- [ ] Practiced registration flow
- [ ] Practiced posting trip
- [ ] Practiced searching trips
- [ ] Practiced starting chat
- [ ] Practiced sending messages
- [ ] Timed demo (should be 8-10 minutes)

## Documentation

- [ ] README.md is complete
- [ ] DEPLOYMENT_GUIDE.md reviewed
- [ ] Code comments added
- [ ] Architecture documented
- [ ] Firebase rules documented

## Backup Materials

- [ ] Screen recording of demo
- [ ] Screenshots of key features
- [ ] APK uploaded to cloud storage
- [ ] Web URL bookmarked
- [ ] GitHub repository created
- [ ] Code pushed to GitHub

## Interview Day Checklist

### Before Interview
- [ ] Charged laptop/device
- [ ] Stable internet connection
- [ ] Firebase project active
- [ ] Web app accessible
- [ ] APK available for download
- [ ] Demo accounts ready
- [ ] Sample data populated
- [ ] Backup screen recording ready

### During Interview
- [ ] Web app URL ready to share
- [ ] GitHub repo URL ready to share
- [ ] APK download link ready
- [ ] Demo script prepared
- [ ] Technical questions anticipated
- [ ] Code walkthrough prepared

## Firestore Security Rules Verification

```javascript
// Verify these rules are published in Firebase Console
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read: if true;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
    match /trips/{tripId} {
      allow read: if true;
      allow create: if request.auth != null;
      allow update, delete: if request.auth != null && request.auth.uid == resource.data.userId;
    }
    match /packages/{packageId} {
      allow read: if true;
      allow create: if request.auth != null;
      allow update, delete: if request.auth != null && request.auth.uid == resource.data.userId;
    }
    match /chats/{chatId} {
      allow read, write: if request.auth != null && request.auth.uid in resource.data.participants;
    }
    match /messages/{messageId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
    }
  }
}
```

- [ ] Rules copied to Firestore
- [ ] Rules published
- [ ] Rules tested with demo accounts

## Final Verification

Run through this complete flow one more time:

1. [ ] Open app (web or Android)
2. [ ] Register new user
3. [ ] Login with new user
4. [ ] Navigate to home screen
5. [ ] Post a trip
6. [ ] Logout
7. [ ] Register another user
8. [ ] Post a package
9. [ ] Search for trips
10. [ ] Filter by city
11. [ ] Open trip details
12. [ ] Start chat
13. [ ] Send messages
14. [ ] View profile
15. [ ] Check statistics
16. [ ] Logout

If all items are checked, you're ready for your interview! 🎉

## Emergency Contacts

- Firebase Support: https://firebase.google.com/support
- Flutter Documentation: https://flutter.dev/docs
- Stack Overflow: https://stackoverflow.com/questions/tagged/flutter

## Notes

Add any specific notes or customizations here:

_______________________________________________
_______________________________________________
_______________________________________________
