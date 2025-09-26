
import 'package:flutter/material.dart';

class BookingConfirmationScreen extends StatelessWidget {
  final String bookingId;
  final String templeName;
  final String date;
  final String timeSlot;
  final String userName;
  final int numberOfAttendees;
  final String bookingType; // e.g., 'Darshan', 'Accommodation', 'Transport'

  const BookingConfirmationScreen({
    super.key,
    required this.bookingId,
    required this.templeName,
    required this.date,
    required this.timeSlot,
    required this.userName,
    required this.numberOfAttendees,
    this.bookingType = 'Darshan',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Confirmed'),
        automaticallyImplyLeading: false, // No back button on confirmation
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(
              Icons.check_circle_outline,
              color: Colors.green,
              size: 100,
            ),
            const SizedBox(height: 16),
            Text(
              'Your $bookingType Booking is Confirmed!',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            // Booking Summary Card
            Card(
              margin: const EdgeInsets.only(bottom: 24.0),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSummaryRow('Booking ID', bookingId, isBold: true),
                    _buildSummaryRow('Temple/Service', templeName),
                    _buildSummaryRow('Date', date),
                    _buildSummaryRow('Time Slot', timeSlot),
                    _buildSummaryRow('Booked For', userName),
                    _buildSummaryRow('Attendees', '$numberOfAttendees'),
                  ],
                ),
              ),
            ),

            // QR Code / E-Ticket
            Card(
              margin: const EdgeInsets.only(bottom: 24.0),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      'Show this QR code at the entry point',
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    // Placeholder for actual QR code image
                    Container(
                      width: 200,
                      height: 200,
                      color: Colors.grey[200],
                      child: const Center(child: Text('QR Code Here')),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () { /* TODO: Implement download ticket */ },
                          icon: const Icon(Icons.download),
                          label: const Text('Download Ticket'),
                        ),
                        ElevatedButton.icon(
                          onPressed: () { /* TODO: Implement share ticket */ },
                          icon: const Icon(Icons.share),
                          label: const Text('Share'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Add to Calendar
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.calendar_month),
                label: const Text('Add to Calendar'),
                onPressed: () { /* TODO: Implement add to calendar */ },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Next Steps
            Text(
              "What's next?",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNextStepButton(context, Icons.hotel, 'Book Accommodation', () => Navigator.pushNamed(context, '/accommodation_booking')),
                _buildNextStepButton(context, Icons.directions_car, 'Book Transport', () => Navigator.pushNamed(context, '/transport_booking')),
                _buildNextStepButton(context, Icons.explore, 'Plan Your Trip', () => Navigator.pushNamed(context, '/trip_planner')),
              ],
            ),
            const SizedBox(height: 24),

            // Support Links
            TextButton.icon(
              icon: const Icon(Icons.contact_support),
              label: const Text('Contact Support'),
              onPressed: () { /* TODO: Navigate to support screen */ },
            ),
            const SizedBox(height: 16),

            // Return to Home
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.popUntil(context, ModalRoute.withName('/')), // Assuming '/' is the home route
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Return to Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }

  Widget _buildNextStepButton(BuildContext context, IconData icon, String label, VoidCallback onTap) {
    return Column(
      children: [
        IconButton(
          icon: Icon(icon, size: 40, color: Colors.orange),
          onPressed: onTap,
        ),
        Text(label, textAlign: TextAlign.center),
      ],
    );
  }
}
