# Quick Start Guide - 15 Minutes to Running App

Follow these steps to get the app running quickly.

## Prerequisites Check (2 minutes)

```bash
# Check Flutter
flutter --version
# Should be 3.0.0 or higher

# Check Node.js (for Firebase CLI)
node --version
# Should be 14.0.0 or higher

# Check if you have a device/emulator
flutter devices
# Should show at least one device
```

If any command fails, install the missing tool first.

## Step 1: Install Dependencies (2 minutes)

```bash
# Navigate to project directory
cd parcel_delivery

# Get Flutter packages
flutter pub get

# Install Firebase CLI globally
npm install -g firebase-tools

# Install FlutterFire CLI
dart pub global activate flutterfire_cli
```

## Step 2: Firebase Setup (5 minutes)

### Create Firebase Project
1. Go to https://console.firebase.google.com/
2. Click "Add project"
3. Name: "parcel-delivery-demo"
4. Click Continue (disable Analytics if you want)
5. Click "Create project"

### Enable Services
1. **Authentication**
   - Click "Authentication" in left menu
   - Click "Get started"
   - Click "Email/Password"
   - Toggle "Enable"
   - Click "Save"

2. **Firestore**
   - Click "Firestore Database" in left menu
   - Click "Create database"
   - Select "Start in test mode"
   - Choose location (closest to you)
   - Click "Enable"

3. **Add Security Rules**
   - In Firestore, click "Rules" tab
   - Replace content with:
   ```javascript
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
   - Click "Publish"

## Step 3: Configure FlutterFire (3 minutes)

```bash
# Login to Firebase
firebase login

# Configure Flutter app with Firebase
flutterfire configure

# Follow prompts:
# 1. Select your project (parcel-delivery-demo)
# 2. Select platforms: android, web (use spacebar to select)
# 3. Press Enter
```

This creates `lib/firebase_options.dart` automatically.

## Step 4: Run the App (3 minutes)

### Option A: Run on Android

```bash
# Make sure device/emulator is connected
flutter devices

# Run the app
flutter run
```

### Option B: Run on Web

```bash
# Run on Chrome
flutter run -d chrome
```

## Step 5: Test the App (5 minutes)

### Create First User (Traveler)
1. Click "Don't have an account? Register"
2. Enter:
   - Name: John Traveler
   - Email: traveler@test.com
   - Password: test123456
3. Click "Register"

### Post a Trip
1. Click "Offer Travel Space"
2. Fill in:
   - From: Lahore
   - To: New York
   - Date: (select tomorrow)
   - Space: 5
   - Price: 1000
   - Notes: "Reliable traveler"
3. Click "Post Trip"

### Create Second User (Sender)
1. Click profile icon → Logout
2. Register new user:
   - Name: Jane Sender
   - Email: sender@test.com
   - Password: test123456

### Search and Chat
1. Click "Find Travelers"
2. Enter:
   - From: Lahore
   - To: New York
3. Click "Search"
4. Click on the trip card
5. Click "Start Chat"
6. Send a message: "Hi, is this still available?"

## Troubleshooting

### "Firebase not configured" error
```bash
# Re-run configuration
flutterfire configure --force
```

### "Permission denied" in Firestore
- Check that security rules are published
- Make sure you're logged in (check auth state)

### Build errors
```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run
```

### Can't find device
```bash
# For Android emulator
# Open Android Studio → AVD Manager → Start emulator

# For web
flutter run -d chrome
```

## Next Steps

Once the app is running:

1. **Test all features**:
   - Registration/Login
   - Post Trip
   - Post Package
   - Search Trips
   - Chat functionality
   - Profile page

2. **Build for production**:
   ```bash
   # Android APK
   flutter build apk --release
   
   # Web
   flutter build web
   ```

3. **Deploy web version**:
   ```bash
   firebase init hosting
   # Public directory: build/web
   # Single-page app: Yes
   
   firebase deploy --only hosting
   ```

## Success Checklist

- [ ] App runs without errors
- [ ] Can register new user
- [ ] Can login
- [ ] Can post trip
- [ ] Can search trips
- [ ] Can start chat
- [ ] Messages send in real-time
- [ ] Can logout

If all items are checked, you're ready to go! 🎉

## Need Help?

- Check README.md for detailed documentation
- Review DEPLOYMENT_GUIDE.md for interview prep
- See ARCHITECTURE.md for technical details

## Demo Credentials

For quick testing, use these accounts:

```
Traveler:
Email: traveler@test.com
Password: test123456

Sender:
Email: sender@test.com
Password: test123456
```

Good luck! 🚀
