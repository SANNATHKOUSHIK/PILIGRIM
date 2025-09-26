
import 'package:flutter/material.dart';

// --- Data Model ---
class Flight {
  final String airline;
  final String flightNumber;
  final String departureTime;
  final String arrivalTime;
  final String duration;
  final double price;
  final String logoPath;

  Flight({
    required this.airline,
    required this.flightNumber,
    required this.departureTime,
    required this.arrivalTime,
    required this.duration,
    required this.price,
    required this.logoPath,
  });
}

class PlanesScreen extends StatefulWidget {
  const PlanesScreen({super.key});

  @override
  State<PlanesScreen> createState() => _PlanesScreenState();
}

class _PlanesScreenState extends State<PlanesScreen> {
  final _fromController = TextEditingController();
  final _toController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  bool _showResults = false;

  // --- Dummy Data ---
  final List<Flight> _availableFlights = [
    Flight(
      airline: 'IndiGo',
      flightNumber: '6E 204',
      departureTime: '08:30',
      arrivalTime: '10:30',
      duration: '2h 0m',
      price: 4500,
      logoPath: 'assets/images/indigo_logo.png',
    ),
    Flight(
      airline: 'Air India',
      flightNumber: 'AI 505',
      departureTime: '14:00',
      arrivalTime: '16:15',
      duration: '2h 15m',
      price: 5200,
      logoPath: 'assets/images/airindia_logo.png',
    ),
    Flight(
      airline: 'Vistara',
      flightNumber: 'UK 820',
      departureTime: '18:45',
      arrivalTime: '20:45',
      duration: '2h 0m',
      price: 5800,
      logoPath: 'assets/images/vistara_logo.png',
    ),
  ];

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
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
        title: const Text('Book a Flight'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // From and To fields
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    TextField(
                      controller: _fromController,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.flight_takeoff_outlined),
                        labelText: 'From Airport',
                        hintText: 'Enter departure airport',
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _toController,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.flight_land_outlined),
                        labelText: 'To Airport',
                        hintText: 'Enter arrival airport',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Date selection
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Departure Date:', style: TextStyle(fontSize: 16)),
                    TextButton(
                      onPressed: () => _selectDate(context),
                      child: Text(
                        '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Search Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.search),
                label: const Text('Find Flights'),
                onPressed: () {
                  setState(() {
                    _showResults = true;
                  });
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),

            // Results Section
            if (_showResults)
              Padding(
                padding: const EdgeInsets.only(top: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Available Flights', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 16),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _availableFlights.length,
                      itemBuilder: (context, index) {
                        return FlightCard(flight: _availableFlights[index]);
                      },
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// --- Helper Widget for displaying a flight ---
class FlightCard extends StatelessWidget {
  final Flight flight;

  const FlightCard({super.key, required this.flight});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // In a real app, you would use Image.asset(flight.logoPath)
            CircleAvatar(
              backgroundColor: Colors.grey.shade200,
              child: const Icon(Icons.flight, color: Colors.orange),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(flight.airline, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(flight.flightNumber, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildTimeColumn('Departure', flight.departureTime),
                      Column(children: [const Icon(Icons.arrow_forward), Text(flight.duration, style: const TextStyle(fontSize: 12))]),
                      _buildTimeColumn('Arrival', flight.arrivalTime),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('₹${flight.price.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 18)),
                const SizedBox(height: 8),
                ElevatedButton(onPressed: () {}, child: const Text('Book')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeColumn(String title, String time) {
    return Column(
      children: [
        Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        Text(time, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    );
  }
}
