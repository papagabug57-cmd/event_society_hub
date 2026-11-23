
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/sample_data.dart';
import '../widgets/app_card.dart';
import '../widgets/section_title.dart';

class StudentHomeScreen extends StatelessWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Event & Society Hub',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
const SizedBox(height: 20),

// Temporary Society Admin access
ElevatedButton.icon(
  onPressed: () {
    context.push('/society-admin');
  },
  icon: const Icon(Icons.admin_panel_settings),
  label: const Text('Open Society Admin Dashboard Temporary Button'),
),

const SizedBox(height: 12),

// Temporary Super Admin access
ElevatedButton.icon(
  onPressed: () {
    context.push('/super-admin');
  },
  icon: const Icon(Icons.admin_panel_settings),
  label: const Text('Open Super Admin Dashboard Temporary Button'),
),

const SizedBox(height: 20),

const SizedBox(height: 20),
          // Welcome section
          const Text(
            'Hello, Student!',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            'Discover events happening at your university.',
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 20),

          // Search field
          TextField(
            decoration: InputDecoration(
              hintText: 'Search events...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Categories
          const SectionTitle(title: 'Categories'),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              'All',
              'Technology',
              'Sports',
              'Education',
              'Entertainment',
            ].map((category) {
              return Chip(
                label: Text(category),
              );
            }).toList(),
          ),

          const SizedBox(height: 16),

          // Upcoming events
          const SectionTitle(
            title: 'Upcoming Events',
            trailing: 'See All',
          ),

          // Event cards
          ...sampleEvents.map((event) {
            return AppCard(
              title: event.title,
              subtitle:
                  '${event.date} • ${event.society}',
              icon: event.icon,
              onTap: () {
  final index = sampleEvents.indexOf(event);
  context.push('/event/$index');
},
            );
          }),

        ],
      ),

      // Bottom navigation
     
bottomNavigationBar: NavigationBar(
  selectedIndex: 0,

onDestinationSelected: (index) {
  if (index == 0) {
    // Already on Home
  } else if (index == 1) {
    context.push('/my-events');
  } else if (index == 2) {
    context.push('/societies');
  } else if (index == 3) {
    context.push('/profile');
  }
},

  destinations: const [
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
      label: 'Home',
    ),

    NavigationDestination(
      icon: Icon(Icons.event_note),
      label: 'My Events',
    ),

    NavigationDestination(
      icon: Icon(Icons.groups_outlined),
      label: 'Societies',
    ),

    NavigationDestination(
      icon: Icon(Icons.person_outline),
      label: 'Profile',
    ),
  ],
),

    );
  }
}
