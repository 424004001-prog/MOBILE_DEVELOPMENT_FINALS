import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/uride_models.dart';
import '../theme/app_theme.dart';
import 'available_routes_screen.dart';
import 'bookings_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

class MainShell extends StatefulWidget {
  final int initialIndex;

  const MainShell({super.key, this.initialIndex = 0});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _currentIndex;
  String _pickupLocation = 'Divisoria';
  String _destination = 'NTC Main';
  List<BookingRecord> _bookings = List<BookingRecord>.from(
    MockData.bookings,
  );

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _handleBookingCreated(BookingRecord newBooking) {
    setState(() {
      _bookings = [newBooking, ..._bookings];
      _currentIndex = 1;
    });
  }

  void _openAvailableRoutes() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AvailableRoutesScreen(
          pickupLocation: _pickupLocation,
          destination: _destination,
          onSelectionUpdated: (ShuttleRoute selectedRoute, ScheduleSlot selectedSlot) {
            setState(() {
              _pickupLocation = selectedRoute.title;
              _destination = selectedSlot.departureTime;
            });
          },
          onBookingCreated: _handleBookingCreated,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        pickupLocation: _pickupLocation,
        destination: _destination,
        onPickupChanged: (val) => setState(() => _pickupLocation = val),
        onDestinationChanged: (val) => setState(() => _destination = val),
        onSearchRoutes: _openAvailableRoutes,
        onQuickTabJump: (tabIndex) => setState(() => _currentIndex = tabIndex),
        onBookingCreated: _handleBookingCreated,
      ),
      BookingsScreen(
        bookings: _bookings,
        onBookingsChanged: () => setState(() {}),
      ),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: AppColors.borderLight),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          selectedItemColor: AppColors.primaryNavy,
          unselectedItemColor: AppColors.textMuted,
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w800,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.confirmation_number_outlined),
              activeIcon: Icon(Icons.confirmation_number_rounded),
              label: 'Bookings',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded),
              activeIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}