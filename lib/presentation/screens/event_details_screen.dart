
import 'package:flutter/material.dart';

import '../../data/sample_data.dart';
import '../widgets/primary_button.dart';

class EventDetailsScreen extends StatelessWidget {
  final EventSample event;

  const EventDetailsScreen({
    super.key,
    required this.event,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Details'),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          // Event poster placeholder
          Container(
            height: 190,
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              event.icon,
              size: 75,
              color: Colors.blue.shade800,
            ),
          ),

          const SizedBox(height: 20),

          // Event category
          Align(
            alignment: Alignment.centerLeft,
            child: Chip(
              label: Text(event.category),
              backgroundColor: Colors.blue.shade50,
            ),
          ),

          // Event title
          Text(
            event.title,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          // Event information
          _infoRow(
            Icons.calendar_month,
            event.date,
          ),

          _infoRow(
            Icons.access_time,
            event.time,
          ),

          _infoRow(
            Icons.location_on,
            event.location,
          ),

          _infoRow(
            Icons.groups,
            event.society,
          ),

          _infoRow(
            Icons.event_seat,
            '${event.availableSeats} seats available',
          ),

          const SizedBox(height: 20),

          // Description heading
          const Text(
            'About This Event',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          // Event description
          Text(
            event.description,
            style: const TextStyle(
              fontSize: 15,
              height: 1.6,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 30),

          // Registration button
          PrimaryButton(
            label: 'Register for Event',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Registration feature coming soon!',
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            icon,
            color: Colors.blue,
            size: 22,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
