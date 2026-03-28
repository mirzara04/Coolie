# Parcel Delivery Platform

A peer-to-peer parcel delivery platform built with Flutter and Firebase. Connect travelers with extra luggage space to people who need to send parcels.

## Features

- **User Authentication**: Email/password registration and login
- **Post Trips**: Travelers can post their trips with available luggage space
- **Post Packages**: Senders can post package delivery requests
- **Search & Filter**: Find travelers by route (from/to cities)
- **Real-time Chat**: Direct messaging between travelers and senders
- **User Profiles**: View statistics and manage account

## Tech Stack

- **Frontend**: Flutter (cross-platform)
- **Backend**: Firebase
  - Firebase Authentication
  - Cloud Firestore
  - Firebase Storage
  - Firebase Hosting (web)
- **State Management**: Provider

## Setup Instructions

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Firebase account
- Android Studio / VS Code
- Node.js (for Firebase CLI)

### 1. Clone the Repository

```bash
git clone <repository-url>
cd parcel_delivery
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Firebase Setup

#### Install Firebase CLI

```bash
npm install -g firebase-tools
```

#### Login to Firebase

```bash
firebase login
```

#### Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project
3. Enable Authentication (Email/Password)
4. Create Firestore Database (Start in test mode)
5. Enable Firebase Storage

#### Configure FlutterFire

```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase for your Flutter app
flutterfire configure
```

This will automatically generate `lib/firebase_options.dart` with your Firebase configuration.

### 4. Firestore Security Rules

Go to Firebase Console > Firestore Database > Rules and add:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read: if true;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Trips collection
    match /trips/{tripId} {
      allow read: if true;
      allow create: if request.auth != null;
      allow update, delete: if request.auth != null && request.auth.uid == resource.data.userId;
    }
    
    // Packages collection
    match /packages/{packageId} {
      allow read: if true;
      allow create: if request.auth != null;
      allow update, delete: if request.auth != null && request.auth.uid == resource.data.userId;
    }
    
    // Chats collection
    match /chats/{chatId} {
      allow read, write: if request.auth != null && request.auth.uid in resource.data.participants;
    }
    
    // Messages collection
    match /messages/{messageId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
    }
  }
}
```

### 5. Run the App

#### Android

```bash
flutter run
```

#### Web

```bash
flutter run -d chrome
```

### 6. Build for Production

#### Android APK

```bash
flutter build apk --release
```

The APK will be available at: `build/app/outputs/flutter-apk/app-release.apk`

#### Web

```bash
flutter build web
```

#### Deploy Web to Firebase Hosting

```bash
# Initialize Firebase Hosting
firebase init hosting

# Select your Firebase project
# Set public directory to: build/web
# Configure as single-page app: Yes
# Set up automatic builds: No

# Deploy
firebase deploy --only hosting
```

## Project Structure

```
lib/
├── core/
│   ├── models/          # Data models
│   ├── providers/       # State management
│   ├── routes/          # Navigation
│   └── services/        # Firebase services
├── screens/
│   ├── auth/           # Login & Register
│   ├── home/           # Dashboard
│   ├── trip/           # Trip screens
│   ├── package/        # Package screens
│   ├── chat/           # Chat screen
│   └── profile/        # Profile screen
├── firebase_options.dart
└── main.dart
```

## Database Collections

### users
- userId (string)
- name (string)
- email (string)
- rating (number)
- profileImage (string, optional)

### trips
- tripId (string)
- userId (string)
- fromCity (string)
- toCity (string)
- date (timestamp)
- availableSpaceKg (number)
- pricePerKg (number)
- notes (string)
- createdAt (timestamp)

### packages
- packageId (string)
- userId (string)
- fromCity (string)
- toCity (string)
- weightKg (number)
- description (string)
- budget (number)
- createdAt (timestamp)

### chats
- chatId (string)
- participants (array of userIds)
- lastMessage (string)
- updatedAt (timestamp)

### messages
- messageId (string)
- chatId (string)
- senderId (string)
- text (string)
- timestamp (timestamp)

## User Flow

1. **Registration/Login**: User creates account or logs in
2. **Dashboard**: Choose to post trip, post package, or search travelers
3. **Post Trip**: Traveler enters trip details and available space
4. **Post Package**: Sender enters package details
5. **Search**: Sender browses and filters available trips
6. **Trip Details**: View traveler information and trip details
7. **Chat**: Start conversation to negotiate and arrange delivery

## Testing

Run the app and test the complete flow:

1. Register a new user (Traveler)
2. Post a trip from City A to City B
3. Logout and register another user (Sender)
4. Post a package request
5. Search for travelers
6. Open trip details
7. Start chat with traveler
8. Send messages back and forth

## Troubleshooting

### Firebase Configuration Issues
- Make sure `flutterfire configure` completed successfully
- Check that all Firebase services are enabled in console
- Verify API keys in `firebase_options.dart`

### Build Issues
- Run `flutter clean` and `flutter pub get`
- Check Flutter version: `flutter --version`
- Update dependencies: `flutter pub upgrade`

### Web Deployment Issues
- Ensure Firebase CLI is installed: `firebase --version`
- Check Firebase project is selected: `firebase projects:list`
- Verify hosting configuration in `firebase.json`

## Future Enhancements

- Payment integration
- Rating system implementation
- Push notifications
- Image upload for packages
- Trip tracking
- In-app reviews
- Multi-language support

## License

This project is for demonstration purposes.
