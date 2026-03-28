import 'package:flutter/material.dart';
import '../../screens/splash_screen.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/auth/register_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/trip/post_trip_screen.dart';
import '../../screens/package/post_package_screen.dart';
import '../../screens/trip/trip_list_screen.dart';
import '../../screens/trip/trip_detail_screen.dart';
import '../../screens/chat/chat_screen.dart';
import '../../screens/profile/profile_screen.dart';
import '../models/trip_model.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String postTrip = '/post-trip';
  static const String postPackage = '/post-package';
  static const String tripList = '/trip-list';
  static const String tripDetail = '/trip-detail';
  static const String chat = '/chat';
  static const String profile = '/profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case postTrip:
        return MaterialPageRoute(builder: (_) => const PostTripScreen());
      case postPackage:
        return MaterialPageRoute(builder: (_) => const PostPackageScreen());
      case tripList:
        return MaterialPageRoute(builder: (_) => const TripListScreen());
      case tripDetail:
        final trip = settings.arguments as TripModel;
        return MaterialPageRoute(
          builder: (_) => TripDetailScreen(trip: trip),
        );
      case chat:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => ChatScreen(
            chatId: args['chatId'],
            otherUserId: args['otherUserId'],
            otherUserName: args['otherUserName'],
          ),
        );
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
