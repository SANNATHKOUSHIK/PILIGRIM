
import 'package:flutter/material.dart';

class TempleSearchScreen extends StatefulWidget {
  const TempleSearchScreen({super.key});

  @override
  State<TempleSearchScreen> createState() => _TempleSearchScreenState();
}

class _TempleSearchScreenState extends State<TempleSearchScreen> {
  bool _isListView = true;
  String _sortValue = 'Popularity';

  // Dummy data for search results
  final List<Map<String, dynamic>> _temples = [
    {
      'name': 'Tirupati Balaji Temple',
      'location': 'Tirumala, Andhra Pradesh',
      'description': 'An ancient and sacred temple of Sri Venkateswara.',
      'rating': 4.9,
      'reviewCount': 15000,
      'imagePath': 'assets/images/tirupati.jpg',
      'crowdStatus': 'Moderate',
      'nextSlot': '10:00 AM',
    },
    {
      'name': 'Vaishno Devi Temple',
      'location': 'Katra, Jammu and Kashmir',
      'description': 'A holy pilgrimage destination for devotees of Mata Vaishno Devi.',
      'rating': 4.8,
      'reviewCount': 12000,
      'imagePath': 'assets/images/vaishno_devi.jpg',
      'crowdStatus': 'High',
      'nextSlot': '11:30 AM',
    },
     {
      'name': 'Golden Temple',
      'location': 'Amritsar, Punjab',
      'description': 'The Harmandir Sahib, a central religious place of the Sikhs.',
      'rating': 4.9,
      'reviewCount': 18000,
      'imagePath': 'assets/images/golden_temple.jpg',
      'crowdStatus': 'High',
      'nextSlot': '09:00 AM',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find Your Temple'),
      ),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  // Search Bar
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search temples, deities, locations…',
                        prefixIcon: Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(30.0)),
                        ),
                      ),
                    ),
                  ),

                  // Filters
                  _buildFilterPanel(),

                  // Sort and View Toggle
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildSortDropdown(),
                        _buildViewToggle(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ];
        },
        body: _isListView
            ? ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: _temples.length,
                itemBuilder: (context, index) {
                  final temple = _temples[index];
                  return TempleCard(
                    name: temple['name'],
                    location: temple['location'],
                    description: temple['description'],
                    rating: temple['rating'],
                    reviewCount: temple['reviewCount'],
                    imagePath: temple['imagePath'],
                    crowdStatus: temple['crowdStatus'],
                    nextSlot: temple['nextSlot'],
                  );
                },
              )
            : const Center(
                child: Text('Map view is not implemented yet.'), // Placeholder for map view
              ),
      ),
    );
  }

  Widget _buildFilterPanel() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Wrap(
        spacing: 8.0,
        runSpacing: 4.0,
        children: [
          FilterChip(label: const Text('Location'), onSelected: (s) {}),
          FilterChip(label: const Text('Deity'), onSelected: (s) {}),
          FilterChip(label: const Text('Accessibility'), onSelected: (s) {}),
          FilterChip(label: const Text('Crowds'), onSelected: (s) {}),
        ],
      ),
    );
  }

  Widget _buildSortDropdown() {
    return DropdownButton<String>(
      value: _sortValue,
      icon: const Icon(Icons.sort),
      items: <String>['Popularity', 'Distance', 'Rating', 'Next Slot']
          .map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
      onChanged: (String? newValue) {
        setState(() {
          _sortValue = newValue!;
        });
      },
    );
  }

  Widget _buildViewToggle() {
    return ToggleButtons(
      isSelected: [_isListView, !_isListView],
      onPressed: (int index) {
        setState(() {
          _isListView = index == 0;
        });
      },
      borderRadius: BorderRadius.circular(20.0),
      children: const [
        Icon(Icons.list),
        Icon(Icons.map),
      ],
    );
  }
}

class TempleCard extends StatelessWidget {
  final String name, location, description, imagePath, crowdStatus, nextSlot;
  final double rating;
  final int reviewCount;

  const TempleCard({
    super.key,
    required this.name,
    required this.location,
    required this.description,
    required this.imagePath,
    required this.crowdStatus,
    required this.nextSlot,
    required this.rating,
    required this.reviewCount,
  });

  Color _getCrowdColor() {
    switch (crowdStatus) {
      case 'High':
        return Colors.red;
      case 'Moderate':
        return Colors.orange;
      default:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      child: InkWell(
        // *** FIX: Pass arguments to the temple details screen ***
        onTap: () => Navigator.pushNamed(
          context,
          '/temple_details',
          arguments: {'name': name, 'imagePath': imagePath},
        ),
        child: Column(
          children: [
            SizedBox(
              height: 180,
              width: double.infinity,
              child: Image.asset(imagePath, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(location, style: TextStyle(color: Colors.grey[600])),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 4),
                      Text(rating.toString(), style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(width: 8),
                      Text('($reviewCount reviews)', style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(description, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.grey[700])),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Next Slot:', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(nextSlot, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                      ElevatedButton(onPressed: () {}, child: const Text('Book Now')),
                    ],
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
