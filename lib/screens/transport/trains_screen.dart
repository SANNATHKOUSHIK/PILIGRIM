
import 'package:flutter/material.dart';

// --- Data Model ---
class Train {
  final String name;
  final String number;
  final String departureTime;
  final String arrivalTime;
  final String duration;
  final Map<String, double> fares;

  Train({
    required this.name,
    required this.number,
    required this.departureTime,
    required this.arrivalTime,
    required this.duration,
    required this.fares,
  });
}

class TrainsScreen extends StatefulWidget {
  const TrainsScreen({super.key});

  @override
  State<TrainsScreen> createState() => _TrainsScreenState();
}

class _TrainsScreenState extends State<TrainsScreen> {
  final _fromController = TextEditingController();
  final _toController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  bool _showResults = false;

  // --- Dummy Data ---
  final List<Train> _availableTrains = [
    Train(
      name: 'Shatabdi Express',
      number: '12001',
      departureTime: '06:00',
      arrivalTime: '14:00',
      duration: '8h 0m',
      fares: {'Sleeper': 800, 'AC Chair': 1500, 'AC 3-Tier': 2200},
    ),
    Train(
      name: 'Duronto Express',
      number: '12259',
      departureTime: '19:00',
      arrivalTime: '04:30',
      duration: '9h 30m',
      fares: {'Sleeper': 950, 'AC 3-Tier': 2500, 'AC 2-Tier': 3500},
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
        title: const Text('Book a Train'),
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
                        prefixIcon: Icon(Icons.train_outlined),
                        labelText: 'From Station',
                        hintText: 'Enter departure station',
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _toController,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.train),
                        labelText: 'To Station',
                        hintText: 'Enter arrival station',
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
                    const Text('Date of Journey:', style: TextStyle(fontSize: 16)),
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
                label: const Text('Find Trains'),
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
                    Text('Available Trains', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 16),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _availableTrains.length,
                      itemBuilder: (context, index) {
                        return TrainCard(train: _availableTrains[index]);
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

// --- Helper Widget for displaying a train ---
class TrainCard extends StatelessWidget {
  final Train train;

  const TrainCard({super.key, required this.train});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${train.name} (${train.number})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildTimeColumn('Departure', train.departureTime),
                Column(children: [const Icon(Icons.arrow_forward), Text(train.duration, style: const TextStyle(fontSize: 12))]),
                _buildTimeColumn('Arrival', train.arrivalTime),
              ],
            ),
            const Divider(height: 24),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: train.fares.entries.map((fare) {
                  return InkWell(
                    onTap: () { /* TODO: Implement booking for this class */ },
                    child: Card(
                      color: Colors.orange.shade50,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                        child: Column(
                          children: [
                            Text(fare.key, style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text('₹${fare.value.toStringAsFixed(0)}'),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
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
