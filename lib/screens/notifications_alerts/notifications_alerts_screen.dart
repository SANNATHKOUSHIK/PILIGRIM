
import 'package:flutter/material.dart';

// --- Data Models ---
enum NotificationType { booking, alert, info }

class NotificationItem {
  final String title;
  final String subtitle;
  final String time;
  final NotificationType type;
  final bool isRead;

  NotificationItem({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.type,
    this.isRead = false,
  });
}

// --- Main Screen ---
class NotificationsAlertsScreen extends StatefulWidget {
  const NotificationsAlertsScreen({super.key});

  @override
  State<NotificationsAlertsScreen> createState() => _NotificationsAlertsScreenState();
}

class _NotificationsAlertsScreenState extends State<NotificationsAlertsScreen> {
  NotificationType? _selectedFilter;

  // --- Dummy Data ---
  final List<NotificationItem> _allNotifications = [
    NotificationItem(title: 'Booking Confirmed!', subtitle: 'Your darshan ticket for Tirupati has been confirmed.', time: '2h ago', type: NotificationType.booking),
    NotificationItem(title: 'Trip Reminder', subtitle: 'Your trip to Vaishno Devi starts tomorrow.', time: '1d ago', type: NotificationType.alert, isRead: true),
    NotificationItem(title: 'Festival Announcement', subtitle: 'Special pujas for Diwali at all major temples.', time: '3d ago', type: NotificationType.info, isRead: true),
    NotificationItem(title: 'Payment Successful', subtitle: 'Your payment for accommodation at Shanti Nivas was successful.', time: '4d ago', type: NotificationType.booking, isRead: true),
  ];

  @override
  Widget build(BuildContext context) {
    final filteredNotifications = _selectedFilter == null
        ? _allNotifications
        : _allNotifications.where((n) => n.type == _selectedFilter).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              // TODO: Navigate to notification settings screen
            },
            tooltip: 'Notification Settings',
          ),
        ],
      ),
      body: Column(
        children: [
          _buildFilterChips(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: filteredNotifications.length,
              itemBuilder: (context, index) {
                return NotificationCard(item: filteredNotifications[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Wrap(
        spacing: 8.0,
        alignment: WrapAlignment.center,
        children: [
          ChoiceChip(
            label: const Text('All'),
            selected: _selectedFilter == null,
            onSelected: (isSelected) {
              if (isSelected) {
                setState(() => _selectedFilter = null);
              }
            },
          ),
          ...NotificationType.values.map((type) {
            return ChoiceChip(
              label: Text(type.name[0].toUpperCase() + type.name.substring(1)),
              selected: _selectedFilter == type,
              onSelected: (isSelected) {
                if (isSelected) {
                  setState(() => _selectedFilter = type);
                }
              },
            );
          }).toList(),
        ],
      ),
    );
  }
}

// --- Notification Card Widget ---
class NotificationCard extends StatelessWidget {
  final NotificationItem item;

  const NotificationCard({super.key, required this.item});

  IconData _getIcon() {
    switch (item.type) {
      case NotificationType.booking:
        return Icons.confirmation_number_outlined;
      case NotificationType.alert:
        return Icons.warning_amber_rounded;
      case NotificationType.info:
        return Icons.info_outline;
    }
  }

  Color _getIconColor() {
    switch (item.type) {
      case NotificationType.booking:
        return Colors.green;
      case NotificationType.alert:
        return Colors.orange;
      case NotificationType.info:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      color: item.isRead ? Colors.white : _getIconColor().withOpacity(0.05),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getIconColor().withOpacity(0.1),
          child: Icon(_getIcon(), color: _getIconColor()),
        ),
        title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(item.subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: Text(item.time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        onTap: () {
          // TODO: Handle notification tap to show details
        },
      ),
    );
  }
}
