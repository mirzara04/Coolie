# Architecture Documentation

## System Overview

The Parcel Delivery Platform is a cross-platform mobile and web application built using Flutter and Firebase. It follows clean architecture principles with clear separation between UI, business logic, and data layers.

## Architecture Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                         Presentation Layer                   │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐   │
│  │  Auth    │  │   Home   │  │   Trip   │  │   Chat   │   │
│  │ Screens  │  │  Screen  │  │ Screens  │  │  Screen  │   │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘   │
└─────────────────────────────────────────────────────────────┘
                            ↕
┌─────────────────────────────────────────────────────────────┐
│                      State Management Layer                  │
│                    (Provider Pattern)                        │
│  ┌──────────────────────────────────────────────────────┐  │
│  │              AuthProvider                             │  │
│  │  - User state management                              │  │
│  │  - Authentication status                              │  │
│  └──────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                            ↕
┌─────────────────────────────────────────────────────────────┐
│                        Business Logic Layer                  │
│  ┌──────────────────┐         ┌──────────────────┐         │
│  │  AuthService     │         │ FirestoreService │         │
│  │  - Register      │         │  - CRUD Trips    │         │
│  │  - Login         │         │  - CRUD Packages │         │
│  │  - Logout        │         │  - Chat Ops      │         │
│  └──────────────────┘         └──────────────────┘         │
└─────────────────────────────────────────────────────────────┘
                            ↕
┌─────────────────────────────────────────────────────────────┐
│                          Data Layer                          │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐   │
│  │   User   │  │   Trip   │  │ Package  │  │   Chat   │   │
│  │  Model   │  │  Model   │  │  Model   │  │  Model   │   │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘   │
└─────────────────────────────────────────────────────────────┘
                            ↕
┌─────────────────────────────────────────────────────────────┐
│                      Firebase Backend                        │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐     │
│  │ Firebase     │  │  Firestore   │  │   Storage    │     │
│  │ Auth         │  │  Database    │  │              │     │
│  └──────────────┘  └──────────────┘  └──────────────┘     │
└─────────────────────────────────────────────────────────────┘
```

## Project Structure

```
parcel_delivery/
├── lib/
│   ├── core/                      # Core functionality
│   │   ├── models/                # Data models
│   │   │   ├── user_model.dart
│   │   │   ├── trip_model.dart
│   │   │   ├── package_model.dart
│   │   │   └── chat_model.dart
│   │   ├── providers/             # State management
│   │   │   └── auth_provider.dart
│   │   ├── routes/                # Navigation
│   │   │   └── app_routes.dart
│   │   └── services/              # Business logic
│   │       ├── auth_service.dart
│   │       └── firestore_service.dart
│   ├── screens/                   # UI screens
│   │   ├── auth/
│   │   │   ├── login_screen.dart
│   │   │   └── register_screen.dart
│   │   ├── home/
│   │   │   └── home_screen.dart
│   │   ├── trip/
│   │   │   ├── post_trip_screen.dart
│   │   │   ├── trip_list_screen.dart
│   │   │   └── trip_detail_screen.dart
│   │   ├── package/
│   │   │   └── post_package_screen.dart
│   │   ├── chat/
│   │   │   └── chat_screen.dart
│   │   ├── profile/
│   │   │   └── profile_screen.dart
│   │   └── splash_screen.dart
│   ├── firebase_options.dart      # Firebase config
│   └── main.dart                  # App entry point
├── android/                       # Android config
├── web/                          # Web config
└── pubspec.yaml                  # Dependencies
```

## Design Patterns

### 1. Provider Pattern (State Management)
- **Purpose**: Manage application state and notify listeners
- **Implementation**: AuthProvider manages user authentication state
- **Benefits**: Simple, efficient, built-in to Flutter

### 2. Service Layer Pattern
- **Purpose**: Separate business logic from UI
- **Implementation**: AuthService, FirestoreService
- **Benefits**: Reusable, testable, maintainable

### 3. Repository Pattern
- **Purpose**: Abstract data sources
- **Implementation**: FirestoreService acts as repository
- **Benefits**: Easy to swap data sources, centralized data access

### 4. Model-View Pattern
- **Purpose**: Separate data from presentation
- **Implementation**: Models for data, Screens for views
- **Benefits**: Clear separation of concerns

## Data Flow

### User Registration Flow
```
RegisterScreen → AuthProvider → AuthService → Firebase Auth
                                            ↓
                                    Create User Document
                                            ↓
                                        Firestore
                                            ↓
                                    Return UserModel
                                            ↓
                                    Update Provider State
                                            ↓
                                    Navigate to Home
```

### Trip Search Flow
```
TripListScreen → FirestoreService.getTrips()
                        ↓
                Stream<QuerySnapshot>
                        ↓
                Map to List<TripModel>
                        ↓
                StreamBuilder updates UI
                        ↓
                Display trip cards
```

### Chat Flow
```
TripDetailScreen → Start Chat Button
                        ↓
                FirestoreService.createOrGetChat()
                        ↓
                Check existing chats
                        ↓
                Create new chat if needed
                        ↓
                Navigate to ChatScreen
                        ↓
                Stream messages in real-time
                        ↓
                Display message bubbles
```

## Database Schema

### Firestore Collections

#### users
```json
{
  "userId": "string (document ID)",
  "name": "string",
  "email": "string",
  "rating": "number (default: 5.0)",
  "profileImage": "string (optional)"
}
```

#### trips
```json
{
  "tripId": "string (document ID)",
  "userId": "string (reference to users)",
  "fromCity": "string",
  "toCity": "string",
  "date": "timestamp",
  "availableSpaceKg": "number",
  "pricePerKg": "number",
  "notes": "string",
  "createdAt": "timestamp"
}
```

#### packages
```json
{
  "packageId": "string (document ID)",
  "userId": "string (reference to users)",
  "fromCity": "string",
  "toCity": "string",
  "weightKg": "number",
  "description": "string",
  "budget": "number",
  "createdAt": "timestamp"
}
```

#### chats
```json
{
  "chatId": "string (document ID)",
  "participants": ["userId1", "userId2"],
  "lastMessage": "string",
  "updatedAt": "timestamp"
}
```

#### messages
```json
{
  "messageId": "string (document ID)",
  "chatId": "string (reference to chats)",
  "senderId": "string (reference to users)",
  "text": "string",
  "timestamp": "timestamp"
}
```

### Indexes Required

For optimal query performance:

1. **trips collection**
   - Composite: `fromCity` (Ascending) + `createdAt` (Descending)
   - Composite: `toCity` (Ascending) + `createdAt` (Descending)

2. **messages collection**
   - Composite: `chatId` (Ascending) + `timestamp` (Ascending)

## Security Rules

### Firestore Security
```javascript
// Users: Read all, write own
match /users/{userId} {
  allow read: if true;
  allow write: if request.auth.uid == userId;
}

// Trips: Read all, write own
match /trips/{tripId} {
  allow read: if true;
  allow create: if request.auth != null;
  allow update, delete: if request.auth.uid == resource.data.userId;
}

// Chats: Read/write only participants
match /chats/{chatId} {
  allow read, write: if request.auth.uid in resource.data.participants;
}
```

## State Management

### AuthProvider
```dart
class AuthProvider extends ChangeNotifier {
  UserModel? _user;              // Current user
  bool _isLoading;               // Loading state
  
  // Getters
  bool get isAuthenticated;      // Check if logged in
  
  // Methods
  Future<bool> register();       // Register new user
  Future<bool> login();          // Login existing user
  Future<void> logout();         // Logout user
}
```

## Navigation Flow

```
SplashScreen
    ↓
Check Authentication
    ↓
┌───────────────┬───────────────┐
│ Not Logged In │   Logged In   │
↓               ↓               ↓
LoginScreen     HomeScreen
    ↓               ↓
RegisterScreen  ┌───┴───┬───────┬────────┐
                ↓       ↓       ↓        ↓
            PostTrip PostPkg TripList Profile
                            ↓
                        TripDetail
                            ↓
                        ChatScreen
```

## API Integration Points

### Firebase Authentication
- `createUserWithEmailAndPassword()` - Register
- `signInWithEmailAndPassword()` - Login
- `signOut()` - Logout
- `authStateChanges()` - Listen to auth state

### Firestore Operations
- `collection().add()` - Create document
- `collection().doc().set()` - Set document
- `collection().doc().get()` - Read document
- `collection().where().get()` - Query documents
- `collection().snapshots()` - Real-time stream
- `collection().doc().update()` - Update document
- `collection().doc().delete()` - Delete document

## Performance Optimizations

### 1. Lazy Loading
- Trip list loads incrementally
- Messages load on-demand

### 2. Caching
- Firestore automatic caching
- User data cached in provider

### 3. Efficient Queries
- Indexed queries for fast search
- Limited result sets

### 4. Real-time Updates
- StreamBuilder for live data
- Minimal re-renders

## Error Handling

### Network Errors
```dart
try {
  await firestoreService.createTrip(trip);
} catch (e) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Error: ${e.toString()}')),
  );
}
```

### Authentication Errors
```dart
try {
  await authProvider.login(email, password);
} on FirebaseAuthException catch (e) {
  // Handle specific auth errors
  if (e.code == 'user-not-found') {
    // Show user not found message
  }
}
```

## Testing Strategy

### Unit Tests
- Model serialization/deserialization
- Service methods
- Provider state changes

### Widget Tests
- Screen rendering
- User interactions
- Navigation

### Integration Tests
- Complete user flows
- Firebase integration
- Cross-platform compatibility

## Scalability Considerations

### Current MVP Limitations
- No pagination (loads all trips)
- No image uploads
- No payment processing
- No push notifications
- No offline support

### Production Enhancements
1. **Pagination**: Implement infinite scroll
2. **Caching**: Add offline-first architecture
3. **Images**: Integrate Firebase Storage
4. **Payments**: Add Stripe/PayPal
5. **Notifications**: FCM integration
6. **Analytics**: Firebase Analytics
7. **Monitoring**: Crashlytics
8. **Search**: Algolia integration
9. **Maps**: Google Maps for routes
10. **Ratings**: Implement review system

## Deployment Architecture

### Android
```
Flutter App → Android APK → Google Play Store
                ↓
            Firebase Services
```

### Web
```
Flutter App → Web Build → Firebase Hosting
                ↓
            Firebase Services
```

### CI/CD Pipeline (Future)
```
GitHub → GitHub Actions → Build → Test → Deploy
                                    ↓
                            Firebase Hosting
                            Google Play Store
```

## Security Best Practices

1. **Authentication**: Firebase Auth handles security
2. **Authorization**: Firestore rules enforce access control
3. **Data Validation**: Client and server-side validation
4. **HTTPS**: All Firebase connections encrypted
5. **API Keys**: Stored in firebase_options.dart (gitignored)
6. **User Data**: Minimal PII collection

## Monitoring & Analytics

### Firebase Console
- User authentication metrics
- Firestore read/write counts
- Storage usage
- Hosting traffic

### Future Additions
- Custom event tracking
- User behavior analytics
- Error reporting
- Performance monitoring

## Conclusion

This architecture provides:
- ✅ Clean separation of concerns
- ✅ Scalable structure
- ✅ Maintainable codebase
- ✅ Cross-platform compatibility
- ✅ Real-time capabilities
- ✅ Secure data handling
- ✅ Production-ready foundation

The MVP can be extended with additional features while maintaining the same architectural principles.
