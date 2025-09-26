
import 'package:flutter/material.dart';

// --- Data Model ---
class AppNotification {
  final String id;
  final String title;
  final String body;
  final DateTime timestamp;
  final IconData icon;
  bool isRead;

  AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
    required this.icon,
    this.isRead = false,
  });
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // --- Dummy Data ---
  final List<AppNotification> _notifications = [
    AppNotification(
      id: '1',
      title: 'Darshan Slot Reminder',
      body: 'Your darshan slot at Tirupati Balaji Temple is tomorrow at 10:00 AM.',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      icon: Icons.event_available,
    ),
    AppNotification(
      id: '2',
      title: 'New Festival Added',
      body: 'The Diwali Special Puja has been added to the list of events. Book now!',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      icon: Icons.celebration,
      isRead: true,
    ),
    AppNotification(
      id: '3',
      title: 'Payment Successful',
      body: 'Your payment of ₹1200 for accommodation has been successfully processed.',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      icon: Icons.payment,
      isRead: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                for (var notification in _notifications) {
                  notification.isRead = true;
                }
              });
            },
            child: const Text('Mark all as read'),
          ),
        ],
      ),
      body: _notifications.isEmpty
          ? const Center(
              child: Text(
                'You have no new notifications.',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: _notifications.length,
              itemBuilder: (context, index) {
                final notification = _notifications[index];
                return NotificationCard(notification: notification);
              },
            ),
    );
  }
}

// --- Helper Widget for displaying a notification ---
class NotificationCard extends StatelessWidget {
  final AppNotification notification;

  const NotificationCard({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      color: notification.isRead ? Colors.white : Colors.orange.shade50,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: notification.isRead ? Colors.grey.shade200 : Colors.orange.shade100,
          child: Icon(notification.icon, color: notification.isRead ? Colors.grey : Colors.orange, size: 24),
        ),
        title: Text(notification.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(notification.body),
        trailing: Text(
          '${notification.timestamp.day}/${notification.timestamp.month}\n${notification.timestamp.hour}:${notification.timestamp.minute.toString().padLeft(2, '0')}',
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
        onTap: () {
          // In a real app, this might navigate to a relevant screen
        },
      ),
    );
  }
}
