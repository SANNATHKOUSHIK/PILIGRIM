
import 'package:flutter/material.dart';

// --- Data Model ---
class Guide {
  final String name;
  final List<String> languages;
  final double rating;
  final double hourlyRate;
  final String avatarPath;

  Guide({
    required this.name,
    required this.languages,
    required this.rating,
    required this.hourlyRate,
    required this.avatarPath,
  });
}

class GuideServiceScreen extends StatefulWidget {
  const GuideServiceScreen({super.key});

  @override
  State<GuideServiceScreen> createState() => _GuideServiceScreenState();
}

class _GuideServiceScreenState extends State<GuideServiceScreen> {
  final _locationController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  bool _showResults = false;

  // --- Dummy Data ---
  final List<Guide> _availableGuides = [
    Guide(name: 'Ramesh Kumar', languages: ['English', 'Hindi', 'Tamil'], rating: 4.8, hourlyRate: 500, avatarPath: 'assets/images/guide1.png'),
    Guide(name: 'Priya Sharma', languages: ['English', 'Telugu'], rating: 4.9, hourlyRate: 600, avatarPath: 'assets/images/guide2.png'),
    Guide(name: 'Anand Singh', languages: ['Hindi', 'Punjabi'], rating: 4.7, hourlyRate: 450, avatarPath: 'assets/images/guide3.png'),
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
        title: const Text('Find a Local Guide'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Location field
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: _locationController,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.location_on),
                    labelText: 'Location',
                    hintText: 'Enter temple or city name',
                  ),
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
                    const Text('Select Date:', style: TextStyle(fontSize: 16)),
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
                label: const Text('Find Guides'),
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
                    Text('Available Guides in ${_locationController.text}', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 16),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _availableGuides.length,
                      itemBuilder: (context, index) {
                        return GuideCard(guide: _availableGuides[index]);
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

// --- Helper Widget for displaying a guide ---
class GuideCard extends StatelessWidget {
  final Guide guide;

  const GuideCard({super.key, required this.guide});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              // In a real app, you would use Image.asset(guide.avatarPath) or a NetworkImage
              child: Text(guide.name[0], style: const TextStyle(fontSize: 24, color: Colors.white)),
              backgroundColor: Colors.orange,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(guide.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(guide.languages.join(', '), style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                      Text(guide.rating.toString()),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('₹${guide.hourlyRate.toStringAsFixed(0)}/hr', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 16)),
                const SizedBox(height: 8),
                ElevatedButton(onPressed: () {}, child: const Text('Book Now')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
