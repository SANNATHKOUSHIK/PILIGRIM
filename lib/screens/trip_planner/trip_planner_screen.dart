
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Import for Clipboard
import 'dart:ui' as ui;

// A simple data model for a stop in the itinerary
class ItineraryStop {
  final String id;
  String name;
  DateTime? date;
  bool darshanBooked;
  bool accommodationBooked;
  bool transportBooked;
  final Offset position; // For map visualization

  ItineraryStop({
    required this.id,
    required this.name,
    required this.position,
    this.date,
    this.darshanBooked = false,
    this.accommodationBooked = false,
    this.transportBooked = false,
  });
}

class TripPlannerScreen extends StatefulWidget {
  const TripPlannerScreen({super.key});

  @override
  State<TripPlannerScreen> createState() => _TripPlannerScreenState();
}

class _TripPlannerScreenState extends State<TripPlannerScreen> {
  // Updated data structure to group stops by day
  final Map<String, List<ItineraryStop>> _stopsByDay = {
    'Day 1': [
      ItineraryStop(id: '1', name: 'Tirupati Balaji Temple', date: DateTime.now().add(const Duration(days: 7)), darshanBooked: true, position: const Offset(80, 150)),
    ],
    'Day 2': [
      ItineraryStop(id: '2', name: 'Sri Kalahasti Temple', date: DateTime.now().add(const Duration(days: 8)), accommodationBooked: true, position: const Offset(180, 80)),
    ],
    'Day 3': [
      ItineraryStop(id: '3', name: 'Kanipakam Temple', date: DateTime.now().add(const Duration(days: 9)), transportBooked: true, position: const Offset(280, 160)),
    ],
  };

  // Helper to get all stops in a single list for other parts of the UI
  List<ItineraryStop> get _allStops => _stopsByDay.values.expand((stops) => stops).toList();

  void _addStop() {
    setState(() {
      final String newDay = 'Day ${_stopsByDay.length + 1}';
      _stopsByDay[newDay] = []; // Start with an empty day
    });
  }

  void _removeStop(String day, String stopId) {
    setState(() {
      _stopsByDay[day]?.removeWhere((stop) => stop.id == stopId);
      if (_stopsByDay[day]?.isEmpty ?? false) {
        _stopsByDay.remove(day);
      }
    });
  }

  void _handleDrop(ItineraryStop stop, String targetDay) {
    setState(() {
      // Find and remove the stop from its original day
      String? originalDay;
      for (var entry in _stopsByDay.entries) {
        if (entry.value.any((s) => s.id == stop.id)) {
          originalDay = entry.key;
          break;
        }
      }

      if (originalDay != null && originalDay != targetDay) {
        _stopsByDay[originalDay]?.removeWhere((s) => s.id == stop.id);
      }

      // Add the stop to the new day if it's not already there
      if (!_stopsByDay[targetDay]!.any((s) => s.id == stop.id)) {
         _stopsByDay.putIfAbsent(targetDay, () => []).add(stop);
      }
    });
  }

  void _shareItinerary() {
    final summary = StringBuffer();
    summary.writeln('My Pilgrim Trip Plan:');
    summary.writeln('====================');

    _stopsByDay.forEach((day, stops) {
      summary.writeln('\n$day:');
      if (stops.isEmpty) {
        summary.writeln('  - No stops planned');
      } else {
        for (var stop in stops) {
          summary.writeln('  - ${stop.name}');
        }
      }
    });

    showModalBottomSheet(
      context: context,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Share Itinerary', style: Theme.of(context).textTheme.titleLarge),
            const Divider(height: 24),
            Expanded(
              child: SingleChildScrollView(
                child: Text(summary.toString()),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.copy),
                label: const Text('Copy to Clipboard'),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: summary.toString()));
                  Navigator.of(ctx).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Itinerary copied to clipboard!')),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final int totalEstimatedCost = _allStops.length * 2500; // Dummy calculation

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Trip Planner'),
        actions: [
          IconButton(icon: const Icon(Icons.save), onPressed: () { /* TODO: Save itinerary */ }),
          IconButton(icon: const Icon(Icons.share), onPressed: _shareItinerary),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 80), // Space for bottom nav bar
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Route Visualization Map
            Card(
              margin: const EdgeInsets.all(16.0),
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text('Route Overview', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  ),
                  Container(
                    height: 250,
                    color: const Color(0xFFF0EAE4), // A map-like cream color
                    child: Stack(
                      children: [
                        CustomPaint(
                          size: Size.infinite,
                          painter: RoutePainter(stops: _allStops),
                        ),
                        ..._allStops.asMap().entries.map((entry) {
                          final index = entry.key;
                          final stop = entry.value;
                          return Positioned(
                            left: stop.position.dx - 15,
                            top: stop.position.dy - 35,
                            child: Column(
                              children: [
                                const Icon(Icons.location_on, color: Colors.red, size: 30),
                                Text('Day ${index + 1}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black)),
                              ],
                            ),
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      'Estimated travel time: ${_allStops.length > 1 ? '${(_allStops.length - 1) * 2} hours' : 'N/A'}',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ),
                ],
              ),
            ),

            // Itinerary Overview
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text('Your Itinerary', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            ),
            _stopsByDay.isEmpty
                ? const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Center(
                      child: Text(
                        'Your itinerary is empty.\nAdd a day to get started!',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      children: _stopsByDay.entries.map((entry) {
                        return DayColumn(
                          day: entry.key,
                          stops: entry.value,
                          onRemoveStop: _removeStop,
                          onDrop: (stop) => _handleDrop(stop, entry.key),
                        );
                      }).toList(),
                    ),
                  ),

            // Add Day Button
            Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: OutlinedButton.icon(
                  onPressed: _addStop,
                  icon: const Icon(Icons.add), // Add icon
                  label: const Text('Add Day'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                ),
              ),
            ),

            // Trip Summary
            Card(
              margin: const EdgeInsets.all(16.0),
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Trip Summary', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                    const Divider(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total Days:', style: TextStyle(fontSize: 16)),
                        Text('${_stopsByDay.length}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Estimated Cost:', style: TextStyle(fontSize: 16)),
                        Text('₹$totalEstimatedCost', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.orange)),
                      ],
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          backgroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: _allStops.isEmpty
                            ? null
                            : () {
                                // TODO: Implement "Book All" functionality
                              },
                        child: const Text('Book All Items', style: TextStyle(fontSize: 18)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DayColumn extends StatelessWidget {
  final String day;
  final List<ItineraryStop> stops;
  final Function(String, String) onRemoveStop;
  final Function(ItineraryStop) onDrop;

  const DayColumn({super.key, required this.day, required this.stops, required this.onRemoveStop, required this.onDrop});

  @override
  Widget build(BuildContext context) {
    return DragTarget<ItineraryStop>(
      onAccept: onDrop,
      builder: (context, candidateData, rejectedData) {
        return Container(
          margin: const EdgeInsets.only(bottom: 16.0),
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: candidateData.isNotEmpty ? Colors.orange.shade50 : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(color: candidateData.isNotEmpty ? Colors.orange : Colors.transparent, width: 2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(day, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              ),
              if (stops.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24.0),
                  child: Center(child: Text('Drop a stop here', style: TextStyle(color: Colors.grey))),
                )
              else
                ...stops.map((stop) {
                  return Draggable<ItineraryStop>(
                    data: stop,
                    feedback: SizedBox(
                      width: MediaQuery.of(context).size.width - 32, // Match padding
                      child: Material(
                        elevation: 4.0,
                        child: ItineraryItemCard(stop: stop, onRemove: () {}, onEdit: () {}),
                      ),
                    ),
                    childWhenDragging: Opacity(
                      opacity: 0.5,
                      child: ItineraryItemCard(stop: stop, onRemove: () {}, onEdit: () {}),
                    ),
                    child: ItineraryItemCard(
                      stop: stop,
                      onRemove: () => onRemoveStop(day, stop.id),
                      onEdit: () { /* TODO: Implement edit stop details */ },
                    ),
                  );
                }).toList(),
            ],
          ),
        );
      },
    );
  }
}

class ItineraryItemCard extends StatelessWidget {
  final ItineraryStop stop;
  final VoidCallback onRemove;
  final VoidCallback onEdit;

  const ItineraryItemCard({
    super.key,
    required this.stop,
    required this.onRemove,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      child: ExpansionTile(
        leading: const Icon(Icons.location_on, color: Colors.orange),
        title: Text(stop.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit, size: 20, color: Colors.blueGrey),
              onPressed: onEdit,
              tooltip: 'Edit Stop',
            ),
            IconButton(
              icon: const Icon(Icons.remove_circle_outline, size: 20, color: Colors.red),
              onPressed: onRemove,
              tooltip: 'Remove Stop',
            ),
          ],
        ),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBookingStatusRow('Darshan', stop.darshanBooked, Icons.confirmation_number, context),
                _buildBookingStatusRow('Accommodation', stop.accommodationBooked, Icons.hotel, context),
                _buildBookingStatusRow('Transport', stop.transportBooked, Icons.directions_car, context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingStatusRow(String type, bool booked, IconData icon, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: booked ? Colors.green : Colors.grey),
          const SizedBox(width: 8),
          Text('$type: '),
          Text(
            booked ? 'Booked' : 'Pending',
            style: TextStyle(color: booked ? Colors.green : Colors.orange, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

// Custom painter for drawing the route lines
class RoutePainter extends CustomPainter {
  final List<ItineraryStop> stops;

  RoutePainter({required this.stops});

  @override
  void paint(Canvas canvas, Size size) {
    if (stops.length < 2) return;

    final paint = Paint()
      ..color = Colors.orange.withOpacity(0.8)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < stops.length - 1; i++) {
      canvas.drawLine(stops[i].position, stops[i + 1].position, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
