import 'package:flutter/material.dart';
import '../models/hotel.dart';

class BookingScreen extends StatefulWidget {
  final Hotel hotel;
  const BookingScreen({super.key, required this.hotel});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTimeRange? range;
  int adults = 2;
  int children = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Booking')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          /// Date Picker
          ListTile(
            leading: const Icon(Icons.calendar_month),
            title: Text(
              range == null
                  ? 'Select dates'
                  : '${range!.start.toString().split(' ').first} → ${range!.end.toString().split(' ').first}',
            ),
            trailing: TextButton(
              onPressed: () async {
                final today = DateTime.now();
                final picked = await showDateRangePicker(
                  context: context,
                  firstDate: today,
                  lastDate: today.add(const Duration(days: 365)),
                );
                if (picked != null) setState(() => range = picked);
              },
              child: const Text('Pick'),
            ),
          ),
          const Divider(),

          /// Guests Section
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Guests",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),

                  /// Adults
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Adults", style: TextStyle(fontSize: 16)),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => setState(
                              () => adults = (adults - 1).clamp(1, 10),
                            ),
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Text("$adults", style: const TextStyle(fontSize: 16)),
                          IconButton(
                            onPressed: () => setState(
                              () => adults = (adults + 1).clamp(1, 10),
                            ),
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                        ],
                      ),
                    ],
                  ),

                  /// Children
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Children", style: TextStyle(fontSize: 16)),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => setState(
                              () => children = (children - 1).clamp(0, 10),
                            ),
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Text(
                            "$children",
                            style: const TextStyle(fontSize: 16),
                          ),
                          IconButton(
                            onPressed: () => setState(
                              () => children = (children + 1).clamp(0, 10),
                            ),
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          /// Confirm Booking
          FilledButton(
            onPressed: () {
              if (range == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please select your dates.')),
                );
                return;
              }
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  icon: const Icon(Icons.check_circle, color: Colors.green),
                  title: const Text('Booking confirmed'),
                  content: Text(
                    'Your stay at "${widget.hotel.name}" is reserved from\n${range!.start.toString().split(' ').first} to ${range!.end.toString().split(' ').first}.\n\nGuests: $adults Adults, $children Children\n\nEnjoy your trip!',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () =>
                          Navigator.popUntil(context, (r) => r.isFirst),
                      child: const Text('Done'),
                    ),
                  ],
                ),
              );
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 16.0),
              child: Text('Confirm Booking'),
            ),
          ),
        ],
      ),
    );
  }
}
