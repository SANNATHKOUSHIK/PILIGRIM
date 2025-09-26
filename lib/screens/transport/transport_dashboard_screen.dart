
import 'package:flutter/material.dart';

class TransportDashboardScreen extends StatelessWidget {
  const TransportDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transport Services'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Smart Transport Planner Card
            Card(
              color: Colors.orange.shade50,
              clipBehavior: Clip.antiAlias,
              margin: const EdgeInsets.only(bottom: 24.0),
              child: InkWell(
                onTap: () => Navigator.pushNamed(context, '/transport_planner'),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      const Icon(Icons.auto_awesome, color: Colors.orange, size: 40),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Smart Transport Planner',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: Colors.orange.shade800),
                            ),
                            const SizedBox(height: 4),
                            const Text('Find the cheapest & fastest routes for your entire trip.'),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios, color: Colors.orange),
                    ],
                  ),
                ),
              ),
            ),

            // Grid of individual services
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _buildServiceCard(
                  context,
                  icon: Icons.local_taxi,
                  label: 'Book a Taxi',
                  onTap: () => Navigator.pushNamed(context, '/taxi_service'),
                ),
                _buildServiceCard(
                  context,
                  icon: Icons.train,
                  label: 'Book Trains',
                  onTap: () => Navigator.pushNamed(context, '/trains'),
                ),
                _buildServiceCard(
                  context,
                  icon: Icons.flight,
                  label: 'Book Flights',
                  onTap: () => Navigator.pushNamed(context, '/planes'),
                ),
                _buildServiceCard(
                  context,
                  icon: Icons.support_agent,
                  label: 'Find a Guide',
                  onTap: () => Navigator.pushNamed(context, '/guide_service'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceCard(BuildContext context, {required IconData icon, required String label, required VoidCallback onTap}) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Colors.orange),
            const SizedBox(height: 16),
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
