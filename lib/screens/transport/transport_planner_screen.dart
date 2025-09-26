
import 'package:flutter/material.dart';

// --- Data Models ---

enum TransportMode { train, flight, taxi }

class TransportOption {
  final TransportMode mode;
  final double cost;
  final Duration duration;
  final String details;

  TransportOption({
    required this.mode,
    required this.cost,
    required this.duration,
    required this.details,
  });
}

class TripLeg {
  final String from;
  final String to;
  final List<TransportOption> options;

  TripLeg({required this.from, required this.to, required this.options});
}

// --- Main Screen ---

class TransportPlannerScreen extends StatefulWidget {
  const TransportPlannerScreen({super.key});

  @override
  State<TransportPlannerScreen> createState() => _TransportPlannerScreenState();
}

class _TransportPlannerScreenState extends State<TransportPlannerScreen> {
  // --- Dummy Data ---
  final List<TripLeg> _tripLegs = [
    TripLeg(
      from: 'Your Location',
      to: 'Tirupati Temple',
      options: [
        TransportOption(mode: TransportMode.train, cost: 800, duration: const Duration(hours: 8), details: 'Sleeper Class'),
        TransportOption(mode: TransportMode.flight, cost: 3500, duration: const Duration(hours: 1, minutes: 30), details: 'Economy Class'),
        TransportOption(mode: TransportMode.taxi, cost: 5000, duration: const Duration(hours: 6), details: 'Sedan, 4-seater'),
      ],
    ),
    TripLeg(
      from: 'Tirupati Temple',
      to: 'Golden Temple',
      options: [
        TransportOption(mode: TransportMode.train, cost: 2500, duration: const Duration(hours: 30), details: 'AC 3-Tier'),
        TransportOption(mode: TransportMode.flight, cost: 7000, duration: const Duration(hours: 4), details: 'Connecting Flight'),
      ],
    ),
    TripLeg(
      from: 'Golden Temple',
      to: 'Your Location',
      options: [
        TransportOption(mode: TransportMode.train, cost: 2200, duration: const Duration(hours: 28), details: 'Sleeper Class'),
        TransportOption(mode: TransportMode.flight, cost: 6500, duration: const Duration(hours: 3, minutes: 30), details: 'Direct Flight'),
      ],
    ),
  ];

  final Map<int, TransportOption> _selectedOptions = {};

  void _selectOption(int legIndex, TransportOption option) {
    setState(() {
      _selectedOptions[legIndex] = option;
    });
  }

  double get _totalCost {
    return _selectedOptions.values.fold(0, (sum, option) => sum + option.cost);
  }

  Duration get _totalDuration {
    return _selectedOptions.values.fold(Duration.zero, (sum, option) => sum + option.duration);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Transport Planner'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 100), // Padding for bottom bar
        itemCount: _tripLegs.length,
        itemBuilder: (context, index) {
          final leg = _tripLegs[index];
          final selectedOption = _selectedOptions[index];
          return LegCard(
            leg: leg,
            legNumber: index + 1,
            selectedOption: selectedOption,
            onOptionSelected: (option) => _selectOption(index, option),
          );
        },
      ),
      bottomNavigationBar: _buildSummaryBar(),
    );
  }

  Widget _buildSummaryBar() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: const [BoxShadow(blurRadius: 5, color: Colors.black12, offset: Offset(0, -2))],
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total Estimated Cost:', style: Theme.of(context).textTheme.titleMedium),
              Text('₹${_totalCost.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.orange, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Estimated Duration:'),
              Text('${_totalDuration.inHours}h ${_totalDuration.inMinutes.remainder(60)}m'),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _selectedOptions.length == _tripLegs.length ? () {} : null,
              child: const Text('Book Selected Trip'),
            ),
          ),
        ],
      ),
    );
  }
}

// --- Helper Widgets ---

class LegCard extends StatelessWidget {
  final TripLeg leg;
  final int legNumber;
  final TransportOption? selectedOption;
  final ValueChanged<TransportOption> onOptionSelected;

  const LegCard({
    super.key,
    required this.leg,
    required this.legNumber,
    this.selectedOption,
    required this.onOptionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Leg $legNumber: ${leg.from} to ${leg.to}', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const Divider(height: 24),
            ...leg.options.map((option) {
              final isSelected = selectedOption == option;
              return OptionCard(
                option: option,
                isSelected: isSelected,
                onTap: () => onOptionSelected(option),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}

class OptionCard extends StatelessWidget {
  final TransportOption option;
  final bool isSelected;
  final VoidCallback onTap;

  const OptionCard({super.key, required this.option, required this.isSelected, required this.onTap});

  IconData _getIcon() {
    switch (option.mode) {
      case TransportMode.train: return Icons.train;
      case TransportMode.flight: return Icons.flight;
      case TransportMode.taxi: return Icons.local_taxi;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isSelected ? Colors.orange.shade50 : Theme.of(context).canvasColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: isSelected ? Colors.orange : Colors.grey.shade300, width: isSelected ? 2 : 1),
      ),
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Icon(_getIcon(), color: Colors.orange, size: 30),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(option.mode.name[0].toUpperCase() + option.mode.name.substring(1), style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(option.details, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('₹${option.cost.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                  Text('${option.duration.inHours}h ${option.duration.inMinutes.remainder(60)}m', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
