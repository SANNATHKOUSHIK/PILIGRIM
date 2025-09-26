
import 'package:flutter/material.dart';
import 'package:piligrim/screens/splash/splash_screen.dart';
import 'package:piligrim/screens/onboarding/onboarding_screen.dart';
import 'package:piligrim/screens/main_screen.dart';
import 'package:piligrim/screens/auth/login_signup_screen.dart';
import 'package:piligrim/screens/temple_search/temple_search_screen.dart';
import 'package:piligrim/screens/temple_details/temple_details_screen.dart';
import 'package:piligrim/screens/darshan_ticket_booking/darshan_ticket_booking_screen.dart';
import 'package:piligrim/screens/booking_confirmation/booking_confirmation_screen.dart';
import 'package:piligrim/screens/accommodation_booking/accommodation_booking_screen.dart';
import 'package:piligrim/screens/help_support/help_support_screen.dart';
import 'package:piligrim/screens/notifications/notifications_screen.dart';

// Import new transport screens
import 'package:piligrim/screens/transport/taxi_service_screen.dart';
import 'package:piligrim/screens/transport/guide_service_screen.dart';
import 'package:piligrim/screens/transport/trains_screen.dart';
import 'package:piligrim/screens/transport/planes_screen.dart';
import 'package:piligrim/screens/transport/transport_planner_screen.dart';

void main() {
  runApp(const MyApp());
}

// Convert to StatefulWidget to manage theme state
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();

  // Helper method to allow child widgets to access the theme changer
  static _MyAppState of(BuildContext context) => context.findAncestorStateOfType<_MyAppState>()!;
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void changeTheme(ThemeMode themeMode) {
    setState(() {
      _themeMode = themeMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pilgrim',
      themeMode: _themeMode, // Use the state variable to set the theme
      
      // Define the light theme
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: const Color(0xFFFDF9F2),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFDF9F2),
          foregroundColor: Colors.black87,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),

      // Define the dark theme
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF121212),
          elevation: 0,
        ),
        cardColor: const Color(0xFF1E1E1E),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),

      home: const SplashScreen(),
      routes: {
        '/onboarding': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginSignupScreen(),
        '/home': (context) => const MainScreen(),
        '/temple_search': (context) => const TempleSearchScreen(),
        '/temple_details': (context) => const TempleDetailsScreen(),
        '/darshan_booking': (context) => const DarshanTicketBookingScreen(),
        '/accommodation_booking': (context) => const AccommodationBookingScreen(),
        '/help_support': (context) => const HelpSupportScreen(),
        '/notifications': (context) => const NotificationsScreen(),

        // Register new transport routes
        '/taxi_service': (context) => const TaxiServiceScreen(),
        '/guide_service': (context) => const GuideServiceScreen(),
        '/trains': (context) => const TrainsScreen(),
        '/planes': (context) => const PlanesScreen(),
        '/transport_planner': (context) => const TransportPlannerScreen(),

        '/booking_confirmation': (context) => const BookingConfirmationScreen(
          bookingId: 'P123456789',
          templeName: 'Tirupati Balaji Temple',
          date: '15th Nov 2024',
          timeSlot: '10:00 AM',
          userName: 'Pilgrim User',
          numberOfAttendees: 2,
        ),
      },
    );
  }
}
