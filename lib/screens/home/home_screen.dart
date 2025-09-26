
import 'package:flutter/material.dart';

// Enum for crowd level, consistent with temple_details_screen
enum CrowdLevel { low, medium, high }

class HomeScreen extends StatelessWidget {
  final VoidCallback? onPlanTripTapped;

  const HomeScreen({super.key, this.onPlanTripTapped});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            // App Logo
            const CircleAvatar(
              radius: 18,
              backgroundColor: Colors.white,
              child: Icon(
                Icons.spa,
                size: 22,
                color: Colors.orange,
              ),
            ),
            const SizedBox(width: 12),
            const Text('Piligrim'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_outlined),
            onPressed: () => Navigator.pushNamed(context, '/notifications'),
            tooltip: 'Notifications',
          ),
        ],
        automaticallyImplyLeading: false, // Removes the back button
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/temple_search'),
                child: AbsorbPointer(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search temples, festivals, yatras...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Featured Carousel
            SizedBox(
              height: 200,
              child: PageView(
                children: [
                  _buildCarouselItem('Featured Temple', 'assets/images/temple1.jpg'),
                  _buildCarouselItem('Upcoming Festival', 'assets/images/festival1.jpg'),
                ],
              ),
            ),

            // Quick Action Cards
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Wrap(
                spacing: 16,
                runSpacing: 16,
                alignment: WrapAlignment.spaceAround,
                children: [
                  // *** FIX: Changed route to /temple_search ***
                  _buildQuickActionCard(context, Icons.confirmation_number, 'Book Darshan', () => Navigator.pushNamed(context, '/temple_search')),
                  _buildQuickActionCard(context, Icons.hotel, 'Find Rooms', () => Navigator.pushNamed(context, '/accommodation_booking')),
                  _buildQuickActionCard(context, Icons.map, 'Plan My Trip', onPlanTripTapped ?? () {}),
                  _buildQuickActionCard(context, Icons.local_taxi, 'Book a Taxi', () => Navigator.pushNamed(context, '/taxi_service')),
                  _buildQuickActionCard(context, Icons.train, 'Book Trains', () => Navigator.pushNamed(context, '/trains')),
                  _buildQuickActionCard(context, Icons.flight, 'Book Flights', () => Navigator.pushNamed(context, '/planes')),
                  _buildQuickActionCard(context, Icons.support_agent, 'Find a Guide', () => Navigator.pushNamed(context, '/guide_service')),
                  _buildQuickActionCard(context, Icons.auto_awesome, 'Transport Planner', () => Navigator.pushNamed(context, '/transport_planner')),
                ],
              ),
            ),

            // Popular Temples
            _buildSectionTitle(context, 'Popular Temples', () => Navigator.pushNamed(context, '/temple_search')),
            SizedBox(
              height: 180,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                children: [
                  _buildPopularTempleCard(context, 'Tirupati Temple', CrowdLevel.high, 'assets/images/tirupati.jpg'),
                  _buildPopularTempleCard(context, 'Golden Temple', CrowdLevel.medium, 'assets/images/golden_temple.jpg'),
                  _buildPopularTempleCard(context, 'Vaishno Devi', CrowdLevel.low, 'assets/images/vaishno_devi.jpg'),
                ],
              ),
            ),

            // Upcoming Festivals & Events
            _buildSectionTitle(context, 'Upcoming Festivals & Events', () {}),
            SizedBox(
              height: 180,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                children: [
                  _buildEventCard('Diwali Special Puja', 'Nov 12', 'assets/images/diwali.jpg'),
                  _buildEventCard('Ganga Aarti', 'Varanasi', 'assets/images/ganga_aarti.jpg'),
                ],
              ),
            ),
            
            // Notifications Preview
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListTile(
                leading: const Icon(Icons.notifications_active, color: Colors.orange),
                title: const Text('Your darshan slot is opening soon!'),
                subtitle: const Text('Tirupati Balaji Temple, 10:00 AM'),
                tileColor: Colors.orange.withOpacity(0.1),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                onTap: () => Navigator.pushNamed(context, '/notifications'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCarouselItem(String text, String imagePath) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage(imagePath), // Placeholder
          fit: BoxFit.cover,
        ),
      ),
      child: Center(child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold))),
    );
  }

  Widget _buildQuickActionCard(BuildContext context, IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 80, // Giving a fixed width for better alignment
        child: Column(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.orange.withOpacity(0.1),
              child: Icon(icon, size: 30, color: Colors.orange),
            ),
            const SizedBox(height: 8),
            Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title, VoidCallback onViewAll) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0).copyWith(top: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          TextButton(onPressed: onViewAll, child: const Text('See All')),
        ],
      ),
    );
  }

  Widget _buildPopularTempleCard(BuildContext context, String name, CrowdLevel crowdLevel, String imagePath) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/temple_details',
          arguments: {'name': name, 'imagePath': imagePath},
        );
      },
      child: SizedBox(
        width: 150, // Adjusted width for better look
        child: Card(
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Image.asset(imagePath, fit: BoxFit.cover, width: double.infinity),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(name, style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0).copyWith(bottom: 8.0),
                child: _buildCrowdChip(crowdLevel),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCrowdChip(CrowdLevel crowdLevel) {
    String text;
    Color color;
    IconData icon;

    switch (crowdLevel) {
      case CrowdLevel.low:
        text = 'Low Crowd';
        color = Colors.green;
        icon = Icons.person_outline;
        break;
      case CrowdLevel.medium:
        text = 'Medium Crowd';
        color = Colors.orange;
        icon = Icons.people_outline;
        break;
      case CrowdLevel.high:
        text = 'High Crowd';
        color = Colors.red;
        icon = Icons.people;
        break;
    }

    return Chip(
      avatar: Icon(icon, color: color, size: 16),
      label: Text(text, style: TextStyle(fontSize: 10, color: color)),
      backgroundColor: color.withOpacity(0.1),
      side: BorderSide(color: color.withOpacity(0.2)),
      padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 0),
    );
  }

  Widget _buildEventCard(String name, String date, String imagePath) {
    return SizedBox(
      width: 200,
      child: Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12.0)),
                  image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(date, style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
