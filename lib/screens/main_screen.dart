
import 'package:flutter/material.dart';
import 'package:piligrim/screens/home/home_screen.dart';
import 'package:piligrim/screens/my_bookings/my_bookings_dashboard_screen.dart';
import 'package:piligrim/screens/trip_planner/trip_planner_screen.dart';
import 'package:piligrim/screens/community_emergency/community_emergency_screen.dart';
import 'package:piligrim/screens/profile_settings/profile_settings_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    // Pass a callback to the HomeScreen to allow it to trigger a tab change.
    _screens = [
      HomeScreen(onPlanTripTapped: () => _onItemTapped(2)), // Index 2 is the Trip Planner
      const MyBookingsDashboardScreen(),
      const TripPlannerScreen(),
      const CommunityEmergencyScreen(),
      const ProfileSettingsScreen(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      _pageController.jumpToPage(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        children: _screens,
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.book_online), label: 'My Bookings'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Trip Planner'),
          BottomNavigationBarItem(icon: Icon(Icons.forum), label: 'Community'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed, // Ensures all labels are visible
      ),
    );
  }
}
