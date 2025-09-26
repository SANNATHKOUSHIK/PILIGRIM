
import 'package:flutter/material.dart';

class DarshanTicketBookingScreen extends StatefulWidget {
  const DarshanTicketBookingScreen({super.key});

  @override
  State<DarshanTicketBookingScreen> createState() =>
      _DarshanTicketBookingScreenState();
}

class _DarshanTicketBookingScreenState
    extends State<DarshanTicketBookingScreen> {
  DateTime? _selectedDate = DateTime.now();
  int _selectedTimeSlot = 0;
  int _numberOfPeople = 1;
  bool _specialPuja = false;
  bool _agreeToTerms = false;
  int _paymentMethod = 1;

  final int _ticketPrice = 200;
  final int _specialPujaPrice = 150;
  final double _taxRate = 0.05; // 5% tax

  void _presentDatePicker() {
    showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 60)),
    ).then((pickedDate) {
      if (pickedDate == null) return;
      setState(() => _selectedDate = pickedDate);
    });
  }

  Map<String, double> _calculatePricing() {
    double baseTotal = (_numberOfPeople * _ticketPrice).toDouble();
    if (_specialPuja) {
      baseTotal += _specialPujaPrice;
    }
    double tax = baseTotal * _taxRate;
    double finalTotal = baseTotal + tax;
    return {'base': baseTotal, 'tax': tax, 'total': finalTotal};
  }

  @override
  Widget build(BuildContext context) {
    final pricing = _calculatePricing();
    final timeSlots = ['08:00 AM', '10:00 AM', '12:00 PM', '02:00 PM'];

    return Scaffold(
      appBar: AppBar(title: const Text('Book Darshan Ticket')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0).copyWith(bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBookingSummary(timeSlots[_selectedTimeSlot]),
            _buildSection(
              title: 'Select Date & Time',
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.calendar_today, color: Colors.orange),
                    title: Text('${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'),
                    trailing: TextButton(onPressed: _presentDatePicker, child: const Text('Change Date')),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8.0,
                    children: List.generate(timeSlots.length, (index) {
                      return ChoiceChip(
                        label: Text(timeSlots[index]),
                        selected: _selectedTimeSlot == index,
                        onSelected: (selected) => setState(() => _selectedTimeSlot = index),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            _buildSection(
              title: 'Number of Devotees',
              child: _buildStepper(title: 'Adults', value: _numberOfPeople, onChanged: (val) => setState(() => _numberOfPeople = val)),
            ),
            _buildSection(
              title: 'Add-ons & Special Puja',
              child: CheckboxListTile(
                title: const Text('Special Puja'),
                subtitle: Text('+ ₹$_specialPujaPrice'),
                value: _specialPuja,
                onChanged: (val) => setState(() => _specialPuja = val!),
              ),
            ),
            _buildSection(
              title: 'Pricing Summary',
              child: _buildPricingSummary(pricing),
            ),
            _buildSection(
              title: 'Payment Method',
              child: Column(
                children: [
                  RadioListTile(title: const Text('UPI'), value: 1, groupValue: _paymentMethod, onChanged: (v) => setState(() => _paymentMethod = v!)),
                  RadioListTile(title: const Text('Credit/Debit Card'), value: 2, groupValue: _paymentMethod, onChanged: (v) => setState(() => _paymentMethod = v!)),
                ],
              ),
            ),
            _buildTermsAndConditions(),
          ],
        ),
      ),
      bottomSheet: _buildBottomAction(pricing['total']!),
    );
  }

  Widget _buildBookingSummary(String timeSlot) {
    return Card(
      margin: const EdgeInsets.only(bottom: 24.0),
      child: ListTile(
        leading: ClipRRect(borderRadius: BorderRadius.circular(8.0), child: Image.asset('assets/images/tirupati.jpg', width: 50, height: 50, fit: BoxFit.cover)),
        title: const Text('Tirupati Balaji Temple', style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}, $timeSlot'),
        trailing: IconButton(icon: const Icon(Icons.edit), onPressed: () {}),
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _buildStepper({required String title, required int value, required ValueChanged<int> onChanged}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 16)),
        Row(
          children: [
            IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () => value > 1 ? onChanged(value - 1) : null),
            Text('$value', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () => onChanged(value + 1)),
          ],
        ),
      ],
    );
  }

  Widget _buildPricingSummary(Map<String, double> pricing) {
    return Column(
      children: [
        _buildPriceRow('Base Fare ($_numberOfPeople x ₹$_ticketPrice)', '₹${pricing['base']!.toStringAsFixed(2)}'),
        if (_specialPuja) _buildPriceRow('Special Puja', '₹${_specialPujaPrice.toStringAsFixed(2)}'),
        _buildPriceRow('Taxes & Fees (${(_taxRate * 100).toStringAsFixed(0)}%)', '₹${pricing['tax']!.toStringAsFixed(2)}'),
        const Divider(),
        _buildPriceRow('Total Amount', '₹${pricing['total']!.toStringAsFixed(2)}', isTotal: true),
      ],
    );
  }

  Widget _buildPriceRow(String title, String amount, {bool isTotal = false}) {
    final style = TextStyle(fontSize: isTotal ? 18 : 16, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(title, style: style), Text(amount, style: style)]),
    );
  }

  Widget _buildTermsAndConditions() {
    return CheckboxListTile(
      title: const Text('I agree to the Terms & Conditions and booking policies.'),
      value: _agreeToTerms,
      onChanged: (val) => setState(() => _agreeToTerms = val!),
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget _buildBottomAction(double total) {
    return Container(
      padding: const EdgeInsets.all(16.0).copyWith(bottom: MediaQuery.of(context).padding.bottom + 16),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text.rich(
            TextSpan(children: [
              const TextSpan(text: 'Total\n', style: TextStyle(color: Colors.grey)),
              TextSpan(text: '₹${total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ]),
          ),
          ElevatedButton(
            onPressed: _agreeToTerms ? () {} : null,
            style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
            child: const Text('Proceed to Pay'),
          ),
        ],
      ),
    );
  }
}
