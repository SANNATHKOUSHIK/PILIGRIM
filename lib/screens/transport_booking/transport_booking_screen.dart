
import 'package:flutter/material.dart';

class TransportBookingScreen extends StatefulWidget {
  const TransportBookingScreen({super.key});

  @override
  State<TransportBookingScreen> createState() => _TransportBookingScreenState();
}

class _TransportBookingScreenState extends State<TransportBookingScreen> {
  int _selectedIndex = 0; // Default to Home
  DateTime _selectedDate = DateTime.now();

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    // TODO: Implement navigation logic
  }

  void _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Transport'),
      ),
      body: Column(
        children: [
          _buildSearchAndFilterCard(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('Available Options', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              children: const [
                TransportOptionCard(
                  icon: Icons.directions_bus,
                  operatorName: 'State Roadways',
                  departureTime: '08:00 AM',
                  arrivalTime: '11:30 AM',
                  duration: '3h 30m',
                  price: 350,
                  availability: 'Available',
                ),
                TransportOptionCard(
                  icon: Icons.train,
                  operatorName: 'Pilgrim Express',
                  departureTime: '09:15 AM',
                  arrivalTime: '12:00 PM',
                  duration: '2h 45m',
                  price: 250,
                  availability: 'Filling Fast',
                ),
                TransportOptionCard(
                  icon: Icons.directions_car,
                  operatorName: 'Tirumala Cabs',
                  departureTime: '10:00 AM',
                  arrivalTime: '12:30 PM',
                  duration: '2h 30m',
                  price: 1200,
                  availability: 'Available',
                ),
              ],
            ),
          ),
        ],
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
      ),
    );
  }

  Widget _buildSearchAndFilterCard() {
    return Card(
      margin: const EdgeInsets.all(16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Row(
              children: [
                Expanded(child: TextField(decoration: InputDecoration(labelText: 'From'))),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.0),
                  child: Icon(Icons.swap_horiz),
                ),
                Expanded(child: TextField(decoration: InputDecoration(labelText: 'To'))),
              ],
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: Text('${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}'),
              onTap: _selectDate,
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Wrap(
                spacing: 8.0,
                children: [
                  FilterChip(label: const Text('Bus'), onSelected: (s) {}, selected: true),
                  FilterChip(label: const Text('Train'), onSelected: (s) {}),
                  FilterChip(label: const Text('Taxi'), onSelected: (s) {}),
                  FilterChip(label: const Text('Shared Cab'), onSelected: (s) {}),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TransportOptionCard extends StatelessWidget {
  final IconData icon;
  final String operatorName, departureTime, arrivalTime, duration, availability;
  final int price;

  const TransportOptionCard({
    super.key,
    required this.icon,
    required this.operatorName,
    required this.departureTime,
    required this.arrivalTime,
    required this.duration,
    required this.availability,
    required this.price,
  });

  Color _getAvailabilityColor() {
    if (availability == 'Filling Fast') return Colors.orange;
    if (availability == 'Available') return Colors.green;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.orange, size: 30),
                const SizedBox(width: 16),
                Text(operatorName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildTimeColumn(departureTime, 'Departs'),
                Column(children: [const Icon(Icons.arrow_forward, color: Colors.grey), Text(duration, style: const TextStyle(color: Colors.grey))]),
                _buildTimeColumn(arrivalTime, 'Arrives'),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text(availability),
                  backgroundColor: _getAvailabilityColor().withOpacity(0.1),
                  labelStyle: TextStyle(color: _getAvailabilityColor(), fontWeight: FontWeight.bold),
                ),
                Text('₹$price', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange)),
                ElevatedButton(onPressed: () {}, child: const Text('Book Now')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeColumn(String time, String label) {
    return Column(
      children: [
        Text(time, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
