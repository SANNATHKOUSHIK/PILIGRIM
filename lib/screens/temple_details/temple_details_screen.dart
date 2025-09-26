
import 'package:flutter/material.dart';

// --- Data Models ---
enum CrowdLevel { low, medium, high, full }

class TimeSlot {
  final String time;
  final CrowdLevel crowdLevel;

  TimeSlot({required this.time, required this.crowdLevel});
}

// --- Main Screen ---
class TempleDetailsScreen extends StatefulWidget {
  const TempleDetailsScreen({super.key});

  @override
  State<TempleDetailsScreen> createState() => _TempleDetailsScreenState();
}

class _TempleDetailsScreenState extends State<TempleDetailsScreen> {
  DateTime? _selectedDate;
  TimeSlot? _selectedTimeSlot;

  // --- Data Sources ---

  // Dummy data for temple descriptions
  final Map<String, String> _templeDescriptions = {
    'Tirupati Temple': 'The Tirumala Venkateswara Temple is a renowned Hindu temple situated in the hill town of Tirumala at Tirupati in Tirupati district of Andhra Pradesh, India. The Temple is dedicated to Venkateswara, a form of Vishnu, who is believed to have appeared here to save mankind from trials and troubles of Kali Yuga.',
    'Golden Temple': 'The Golden Temple, also known as Harmandir Sahib, is a gurdwara located in the city of Amritsar, Punjab, India. It is the preeminent spiritual site of Sikhism. The temple is built around a man-made pool (sarovar) that was completed by the fourth Sikh Guru, Guru Ram Das in 1577.',
    'Vaishno Devi': 'Vaishno Devi is a manifestation of the Hindu Mother Goddess, Devi. The words \"maa\" and \"mata\" are commonly used in India for \"mother\", and thus are often used in connection with Vaishno Devi. The temple is located in Katra at the Trikuta Mountains, within the Indian union territory of Jammu and Kashmir.',
  };

  // Dummy data for available time slots with crowd levels
  final List<TimeSlot> _timeSlots = [
    TimeSlot(time: '06:00 AM', crowdLevel: CrowdLevel.low),
    TimeSlot(time: '07:00 AM', crowdLevel: CrowdLevel.low),
    TimeSlot(time: '08:00 AM', crowdLevel: CrowdLevel.medium),
    TimeSlot(time: '09:00 AM', crowdLevel: CrowdLevel.high),
    TimeSlot(time: '10:00 AM', crowdLevel: CrowdLevel.high),
    TimeSlot(time: '11:00 AM', crowdLevel: CrowdLevel.full),
    TimeSlot(time: '01:00 PM', crowdLevel: CrowdLevel.medium),
    TimeSlot(time: '02:00 PM', crowdLevel: CrowdLevel.low),
    TimeSlot(time: '03:00 PM', crowdLevel: CrowdLevel.low),
    TimeSlot(time: '04:00 PM', crowdLevel: CrowdLevel.medium),
    TimeSlot(time: '05:00 PM', crowdLevel: CrowdLevel.high),
    TimeSlot(time: '06:00 PM', crowdLevel: CrowdLevel.full),
  ];

  @override
  Widget build(BuildContext context) {
    final arguments = ModalRoute.of(context)!.settings.arguments as Map<String, String>;
    final templeName = arguments['name']!;
    final imagePath = arguments['imagePath']!;
    final description = _templeDescriptions[templeName] ?? 'No description available for this temple.';

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250.0,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(templeName, style: const TextStyle(shadows: [Shadow(blurRadius: 10)])),
              background: Image.asset(imagePath, fit: BoxFit.cover),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Temple Description
                  Text(
                    'About $templeName',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description, // Use the fetched description
                    style: const TextStyle(color: Colors.black54, height: 1.5, fontSize: 15),
                  ),
                  const Divider(height: 32),

                  // Date Selection
                  Text(
                    'Select Date',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 80,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 30, // Show next 30 days
                      itemBuilder: (context, index) {
                        final date = DateTime.now().add(Duration(days: index));
                        final isSelected = _selectedDate != null &&
                            date.day == _selectedDate!.day &&
                            date.month == _selectedDate!.month &&
                            date.year == _selectedDate!.year;
                        return DateCard(
                          date: date,
                          isSelected: isSelected,
                          onTap: () {
                            setState(() {
                              _selectedDate = date;
                              _selectedTimeSlot = null; // Reset time slot when date changes
                            });
                          },
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Time Slot Selection
                  if (_selectedDate != null)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Select Time Slot',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            childAspectRatio: 2.5,
                            crossAxisSpacing: 8,
                            mainAxisSpacing: 8,
                          ),
                          itemCount: _timeSlots.length,
                          itemBuilder: (context, index) {
                            final timeSlot = _timeSlots[index];
                            final isSelected = _selectedTimeSlot == timeSlot;
                            return TimeSlotChip(
                              timeSlot: timeSlot,
                              isSelected: isSelected,
                              onTap: timeSlot.crowdLevel != CrowdLevel.full
                                  ? () {
                                      setState(() {
                                        _selectedTimeSlot = timeSlot;
                                      });
                                    }
                                  : null, // Disable tap if slot is full
                            );
                          },
                        ),
                        const SizedBox(height: 16),
                        const CrowdLegend(), // Add the legend
                      ],
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBookingButton(),
    );
  }

  Widget _buildBookingButton() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ElevatedButton(
        onPressed: _selectedDate != null && _selectedTimeSlot != null
            ? () {
                Navigator.pushNamed(context, '/darshan_booking');
              }
            : null, // Button is disabled if date or time is not selected
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: const Text('Proceed to Book', style: TextStyle(fontSize: 18)),
      ),
    );
  }
}

// --- Helper Widgets ---

class DateCard extends StatelessWidget {
  final DateTime date;
  final bool isSelected;
  final VoidCallback onTap;

  const DateCard({super.key, required this.date, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: isSelected ? Colors.orange : Colors.white,
        child: SizedBox(
          width: 60,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _getWeekday(date.weekday),
                style: TextStyle(color: isSelected ? Colors.white : Colors.grey, fontSize: 12),
              ),
              const SizedBox(height: 4),
              Text(
                date.day.toString(),
                style: TextStyle(color: isSelected ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getWeekday(int weekday) {
    const weekdays = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
    return weekdays[weekday - 1];
  }
}

class TimeSlotChip extends StatelessWidget {
  final TimeSlot timeSlot;
  final bool isSelected;
  final VoidCallback? onTap;

  const TimeSlotChip({super.key, required this.timeSlot, required this.isSelected, this.onTap});

  Color _getBackgroundColor(BuildContext context) {
    if (isSelected) return Colors.orange;
    switch (timeSlot.crowdLevel) {
      case CrowdLevel.low: return Colors.green.withOpacity(0.1);
      case CrowdLevel.medium: return Colors.yellow.withOpacity(0.2);
      case CrowdLevel.high: return Colors.red.withOpacity(0.2);
      case CrowdLevel.full: return Colors.grey.withOpacity(0.2);
    }
  }

  Color _getBorderColor() {
    switch (timeSlot.crowdLevel) {
      case CrowdLevel.low: return Colors.green;
      case CrowdLevel.medium: return Colors.yellow.shade700;
      case CrowdLevel.high: return Colors.red;
      case CrowdLevel.full: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: _getBackgroundColor(context),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: _getBorderColor()),
        ),
        child: Center(
          child: Text(
            timeSlot.time,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black87,
              decoration: timeSlot.crowdLevel == CrowdLevel.full ? TextDecoration.lineThrough : null,
            ),
          ),
        ),
      ),
    );
  }
}

class CrowdLegend extends StatelessWidget {
  const CrowdLegend({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildLegendItem(Colors.green, 'Low Crowd'),
          _buildLegendItem(Colors.yellow.shade700, 'Medium Crowd'),
          _buildLegendItem(Colors.red, 'High Crowd'),
          _buildLegendItem(Colors.grey, 'Full'),
        ],
      ),
    );
  }

  Widget _buildLegendItem(Color color, String text) {
    return Row(
      children: [
        Container(width: 12, height: 12, color: color),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
