
import 'package:flutter/material.dart';

class AccommodationBookingScreen extends StatefulWidget {
  const AccommodationBookingScreen({super.key});

  @override
  State<AccommodationBookingScreen> createState() =>
      _AccommodationBookingScreenState();
}

class _AccommodationBookingScreenState
    extends State<AccommodationBookingScreen> {
  bool _isMapView = false;
  int _selectedIndex = 0; // Default to Home, but should be passed in a real app

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    // TODO: Implement navigation logic based on index
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Accommodation'),
        actions: [
          IconButton(
            icon: Icon(_isMapView ? Icons.list : Icons.map),
            onPressed: () {
              setState(() {
                _isMapView = !_isMapView;
              });
            },
            tooltip: _isMapView ? 'List View' : 'Map View',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search by location or name...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(30.0)),
                ),
              ),
            ),
          ),

          // Filter Chips
          _buildFilterChips(),

          // Accommodation List or Map View
          Expanded(
            child: _isMapView
                ? const Center(
                    child: Text('Map view is not implemented yet.'), // Placeholder for map view
                  )
                : ListView(
                    padding: const EdgeInsets.all(16.0),
                    children: const [
                      AccommodationCard(
                        name: 'Sri Krishna Guest House',
                        type: 'Hotel',
                        distance: '1 km from temple',
                        rating: 4.5,
                        reviewCount: 120,
                        price: 1200,
                        imagePath: 'assets/images/hotel1.jpg', // Placeholder
                      ),
                      AccommodationCard(
                        name: 'Shanti Nivas Ashram',
                        type: 'Ashram',
                        distance: '500 m from temple',
                        rating: 4.8,
                        reviewCount: 250,
                        price: 800,
                        imagePath: 'assets/images/ashram1.jpg', // Placeholder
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

  Widget _buildFilterChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Wrap(
        spacing: 8.0,
        children: [
          FilterChip(label: const Text('Price'), onSelected: (s) {}),
          FilterChip(label: const Text('Dharamshala'), onSelected: (s) {}),
          FilterChip(label: const Text('Hotel'), onSelected: (s) {}, selected: true),
          FilterChip(label: const Text('AC'), onSelected: (s) {}),
          FilterChip(label: const Text('Wi-Fi'), onSelected: (s) {}),
          FilterChip(label: const Text('Meals'), onSelected: (s) {}),
        ],
      ),
    );
  }
}

class AccommodationCard extends StatelessWidget {
  final String name, type, distance, imagePath;
  final double rating;
  final int reviewCount, price;

  const AccommodationCard({
    super.key,
    required this.name,
    required this.type,
    required this.distance,
    required this.imagePath,
    required this.rating,
    required this.reviewCount,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      child: InkWell(
        onTap: () {
          // TODO: Navigate to accommodation details screen
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                  Text(type, style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(distance, style: TextStyle(color: Colors.grey[600])),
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
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0).copyWith(bottom: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '₹$price',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange),
                        ),
                        const TextSpan(text: ' / night', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                  OutlinedButton(
                    onPressed: () { /* TODO: Navigate to details */ },
                    child: const Text('View Details'),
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
