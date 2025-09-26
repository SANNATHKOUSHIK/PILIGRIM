
import 'package:flutter/material.dart';

// --- Data Model ---
class Vehicle {
  final String type;
  final String description;
  final double price;
  final String eta;
  final IconData icon;

  Vehicle({
    required this.type,
    required this.description,
    required this.price,
    required this.eta,
    required this.icon,
  });
}

class TaxiServiceScreen extends StatefulWidget {
  const TaxiServiceScreen({super.key});

  @override
  State<TaxiServiceScreen> createState() => _TaxiServiceScreenState();
}

class _TaxiServiceScreenState extends State<TaxiServiceScreen> {
  final _fromController = TextEditingController();
  final _toController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();

  bool _showResults = false;

  // --- Dummy Data ---
  final List<Vehicle> _availableVehicles = [
    Vehicle(type: 'Hatchback', description: 'Compact & economical', price: 450, eta: '8 mins', icon: Icons.directions_car),
    Vehicle(type: 'Sedan', description: 'Comfortable & spacious', price: 600, eta: '10 mins', icon: Icons.local_taxi),
    Vehicle(type: 'SUV', description: 'For larger groups', price: 850, eta: '12 mins', icon: Icons.airport_shuttle),
    Vehicle(type: 'Luxury', description: 'Premium experience', price: 1200, eta: '7 mins', icon: Icons.star),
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

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book a Taxi'),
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
                        prefixIcon: Icon(Icons.my_location),
                        labelText: 'From',
                        hintText: 'Enter pickup location',
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _toController,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.location_on),
                        labelText: 'To',
                        hintText: 'Enter drop-off location',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Date and Time selection
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        const Text('Pickup Date', style: TextStyle(color: Colors.grey)),
                        TextButton(
                          onPressed: () => _selectDate(context),
                          child: Text(
                            '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        const Text('Pickup Time', style: TextStyle(color: Colors.grey)),
                        TextButton(
                          onPressed: () => _selectTime(context),
                          child: Text(
                            _selectedTime.format(context),
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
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
                label: const Text('Find Taxis'),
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
                    Text('Available Vehicles', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 16),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _availableVehicles.length,
                      itemBuilder: (context, index) {
                        return VehicleCard(vehicle: _availableVehicles[index]);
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

// --- Helper Widget for displaying a vehicle ---
class VehicleCard extends StatelessWidget {
  final Vehicle vehicle;

  const VehicleCard({super.key, required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12.0),
      child: ListTile(
        leading: Icon(vehicle.icon, size: 40, color: Colors.orange),
        title: Text(vehicle.type, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(vehicle.description),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text('₹${vehicle.price.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 16)),
            Text(vehicle.eta, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
        onTap: () {
          // TODO: Implement booking logic
        },
      ),
    );
  }
}
