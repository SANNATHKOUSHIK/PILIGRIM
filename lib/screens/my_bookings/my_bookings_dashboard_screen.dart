
import 'package:flutter/material.dart';

// --- Data Models ---
enum BookingType { darshan, accommodation, transport }
enum BookingStatus { upcoming, past, canceled }

class Booking {
  final String id;
  final String title;
  final String subtitle;
  final String imagePath;
  final BookingType type;
  final BookingStatus status;

  Booking({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.type,
    required this.status,
  });
}

// --- Main Screen ---
class MyBookingsDashboardScreen extends StatefulWidget {
  const MyBookingsDashboardScreen({super.key});

  @override
  State<MyBookingsDashboardScreen> createState() => _MyBookingsDashboardScreenState();
}

class _MyBookingsDashboardScreenState extends State<MyBookingsDashboardScreen> {
  // --- Dummy Data ---
  final List<Booking> _allBookings = [
    Booking(id: '1', title: 'Darshan at Tirupati', subtitle: '15th Nov 2024, 10:00 AM', imagePath: 'assets/images/tirupati.jpg', type: BookingType.darshan, status: BookingStatus.upcoming),
    Booking(id: '2', title: 'Room at Shanti Nivas', subtitle: '14th Nov - 16th Nov 2024', imagePath: 'assets/images/hotel1.jpg', type: BookingType.accommodation, status: BookingStatus.upcoming),
    Booking(id: '3', title: 'Cab to Tirumala', subtitle: '14th Nov 2024, 8:00 AM', imagePath: 'assets/images/transport1.jpg', type: BookingType.transport, status: BookingStatus.upcoming),
    Booking(id: '4', title: 'Darshan at Vaishno Devi', subtitle: '05th Sep 2024', imagePath: 'assets/images/vaishno_devi.jpg', type: BookingType.darshan, status: BookingStatus.past),
    Booking(id: '5', title: 'Room at Jammu Inn', subtitle: '04th Sep - 06th Sep 2024', imagePath: 'assets/images/hotel2.jpg', type: BookingType.accommodation, status: BookingStatus.canceled),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Bookings'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Darshan'),
              Tab(text: 'Accommodation'),
              Tab(text: 'Transport'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            BookingListView(bookings: _allBookings.where((b) => b.type == BookingType.darshan).toList()),
            BookingListView(bookings: _allBookings.where((b) => b.type == BookingType.accommodation).toList()),
            BookingListView(bookings: _allBookings.where((b) => b.type == BookingType.transport).toList()),
          ],
        ),
      ),
    );
  }
}

// --- Booking List View (for each tab) ---
class BookingListView extends StatefulWidget {
  final List<Booking> bookings;
  const BookingListView({super.key, required this.bookings});

  @override
  State<BookingListView> createState() => _BookingListViewState();
}

class _BookingListViewState extends State<BookingListView> {
  BookingStatus _selectedStatus = BookingStatus.upcoming;

  @override
  Widget build(BuildContext context) {
    final filteredBookings = widget.bookings.where((b) => b.status == _selectedStatus).toList();

    return Column(
      children: [
        // Status Filter Chips
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Wrap(
            spacing: 8.0,
            alignment: WrapAlignment.center,
            children: BookingStatus.values.map((status) {
              return ChoiceChip(
                label: Text(status.name[0].toUpperCase() + status.name.substring(1)),
                selected: _selectedStatus == status,
                onSelected: (isSelected) {
                  if (isSelected) {
                    setState(() {
                      _selectedStatus = status;
                    });
                  }
                },
              );
            }).toList(),
          ),
        ),
        // Bookings List
        Expanded(
          child: filteredBookings.isEmpty
              ? Center(child: Text('No ${ _selectedStatus.name} bookings found.', style: const TextStyle(color: Colors.grey)))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  itemCount: filteredBookings.length,
                  itemBuilder: (context, index) {
                    return BookingCard(booking: filteredBookings[index]);
                  },
                ),
        ),
      ],
    );
  }
}

// --- Booking Card Widget ---
class BookingCard extends StatelessWidget {
  final Booking booking;
  const BookingCard({super.key, required this.booking});

  Color _getStatusColor() {
    switch (booking.status) {
      case BookingStatus.upcoming:
        return Colors.green;
      case BookingStatus.past:
        return Colors.grey;
      case BookingStatus.canceled:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.asset(booking.imagePath, width: 60, height: 60, fit: BoxFit.cover),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(booking.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text(booking.subtitle, style: TextStyle(color: Colors.grey[600])),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text(booking.status.name.toUpperCase()),
                  backgroundColor: _getStatusColor().withOpacity(0.1),
                  labelStyle: TextStyle(color: _getStatusColor(), fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    if (booking.status == BookingStatus.upcoming)
                      TextButton(onPressed: () {}, child: const Text('Cancel')),
                    const SizedBox(width: 8),
                    ElevatedButton(onPressed: () {}, child: Text(booking.status == BookingStatus.past ? 'View Receipt' : 'View Ticket')),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
