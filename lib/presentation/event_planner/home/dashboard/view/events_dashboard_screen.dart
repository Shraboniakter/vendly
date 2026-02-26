// ignore_for_file: deprecated_member_use

import 'package:david_nlm_orderid/presentation/widgets/custom_back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/route/route_name.dart';


class EventsDashboard extends ConsumerWidget {
  const EventsDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final them = Theme.of(context);
    return Scaffold(

      appBar: AppBar(

        centerTitle: true,
        leading: CustomBackButton(context),

        title: const Text('Dashboard',),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage("assets/images/Ellipse 1.png"),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text(
              'Analytics',
              style: them.textTheme.titleLarge
            ),
            const SizedBox(height: 16),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: [
                _buildStatCard('Active Events', '05', const Color(0xFF8B66FF)),
                _buildStatCard(
                  'Pending Requests',
                  '03',
                  const Color(0xFF9E81FF),
                ),
                _buildStatCard('Event Services', '04', const Color(0xFF8B66FF)),
                _buildStatCard(
                  'Total Revenue',
                  '\$1200',
                  const Color(0xFF9E81FF),
                ),
              ],
            ),

            const SizedBox(height: 24),
            const Text(
              'Recent Events',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            InkWell(
              onTap: () {
                Navigator.pushNamed(context, RouteName.bookingRequestScreen);
              },
              child: _buildEventItem(
                'Wedding Ceremony',
                'Jan 24',
                'Corp Gala',
                'Active',
                Colors.green,
                'https://images.unsplash.com/photo-1519741497674-611481863552?w=100',
              ),
            ),
            _buildEventItem(
              'Birthday Party',
              'Jan 20',
              'Grand Ballroom',
              'Pending',
              Colors.orange,
              'https://images.unsplash.com/photo-1464349095431-e9a21285b5f3?w=100',
            ),
            _buildEventItem(
              'Corporate Seminar',
              'Jan 17',
              'Garden Suite',
              'Active',
              Colors.green,
              'https://images.unsplash.com/photo-1540575861501-7cf05a4b125a?w=100',
            ),
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, RouteName.cancelEventScreen);
              },
              child: _buildEventItem(
                'Annual Meetup',
                'Jan 14',
                'Main Hall',
                'Cancel',
                Colors.red,
                'https://images.unsplash.com/photo-1511795409834-ef04bbd61622?w=100',
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF8B66FF),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        child: const Icon(Icons.add, color: Colors.white, size: 35),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventItem(
    String name,
    String date,
    String location,
    String status,
    Color statusColor,
    String imgUrl,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imgUrl,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    _buildStatusBadge(status, statusColor),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 14,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '$date  •  $location',
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 3, backgroundColor: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
