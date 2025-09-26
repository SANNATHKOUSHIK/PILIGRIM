
import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar for FAQs
            const TextField(
              decoration: InputDecoration(
                hintText: 'Search for help articles...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(30.0)),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // FAQ Section
            _buildSectionTitle(context, 'Frequently Asked Questions'),
            _buildFaqCategory(
              title: 'Booking & Payments',
              questions: {
                'How do I book a darshan ticket?': 'Navigate to the temple details screen and click \'Book Darshan\'. Follow the on-screen instructions to select a date, time, and number of devotees before proceeding to payment.',
                'What payment methods are accepted?': 'We accept UPI, credit/debit cards, net banking, and most mobile wallets.',
                'Can I cancel my booking?': 'Yes, cancellation policies vary by temple and booking type. You can view the cancellation policy and initiate a cancellation from the \'My Bookings\' screen.',
              },
            ),
            _buildFaqCategory(
              title: 'Trip Planner',
              questions: {
                'How do I create a trip plan?': 'Go to the Trip Planner screen and use the \'Add Temple\' button to start building your itinerary. You can reorder stops and add accommodation or transport for each leg of your journey.',
              },
            ),
            const SizedBox(height: 24),

            // Chatbot/Live Chat Card
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
              child: ListTile(
                leading: const Icon(Icons.chat_bubble_outline, color: Colors.orange, size: 30),
                title: const Text('Chat with our Support Bot', style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: const Text('Get instant answers to your questions'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () { /* TODO: Implement chatbot functionality */ },
              ),
            ),
            const SizedBox(height: 16),

            // Contact Information Card
            _buildSectionTitle(context, 'Contact Us'),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildContactRow(Icons.phone_outlined, 'Call Us', '+91-123-456-7890', () {}),
                    const Divider(),
                    _buildContactRow(Icons.email_outlined, 'Email Us', 'support@pilgrimapp.com', () {}),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Troubleshooting Guides
            _buildSectionTitle(context, 'Troubleshooting Guides'),
            ListTile(
              leading: const Icon(Icons.build_circle_outlined, color: Colors.orange),
              title: const Text('Payment Failed Issues'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () { /* TODO: Navigate to troubleshooting guide */ },
            ),
            ListTile(
              leading: const Icon(Icons.build_circle_outlined, color: Colors.orange),
              title: const Text('Booking Cancellation Process'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () { /* TODO: Navigate to troubleshooting guide */ },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildFaqCategory({required String title, required Map<String, String> questions}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        children: questions.entries.map((entry) {
          return ListTile(
            title: Text(entry.key),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
              child: Text(entry.value),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String title, String subtitle, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.orange),
      title: Text(title),
      subtitle: Text(subtitle),
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
    );
  }
}
