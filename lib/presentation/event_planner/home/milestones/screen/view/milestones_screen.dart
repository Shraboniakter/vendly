import 'package:flutter/material.dart';

import '../../../../../../core/route/route_name.dart';


class MilestonesScreen extends StatelessWidget {
  const MilestonesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: const BoxDecoration(
                color: Color(0xFFF6F7F9), shape: BoxShape.circle),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: const Text('Milestones',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Event Countdown Card
            _buildCountdownCard(),

            const SizedBox(height: 24),
            const Text('Milestone',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
            const SizedBox(height: 16),

            // Milestone Empty State
            _buildEmptyMilestoneState(context),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF8B66FF),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }

  // Countdown Card Widget
  Widget _buildCountdownCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF4F4), // Light greenish/gray tint
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Wedding Event',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            children: const [
              Icon(Icons.calendar_today_outlined, size: 16, color: Colors.grey),
              SizedBox(width: 4),
              Text('Jan 24, 2026', style: TextStyle(color: Colors.grey)),
              SizedBox(width: 12),
              Icon(Icons.location_on_outlined, size: 16, color: Colors.grey),
              SizedBox(width: 4),
              Text('San Francisco, CA', style: TextStyle(color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 20),
          // Timer Grid
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildTimerItem('14', 'Days'),
              _buildTimerItem('06', 'Hrs'),
              _buildTimerItem('30', 'Min'),
              _buildTimerItem('00', 'Sec'),
            ],
          ),
        ],
      ),
    );
  }

  // Timer Unit Widget
  Widget _buildTimerItem(String value, String unit) {
    return Container(
      width: 70,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(value, style: const TextStyle(fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF8B66FF))),
          Text(unit,
              style: const TextStyle(fontSize: 12, color: Colors.black54)),
        ],
      ),
    );
  }

  // Empty State Widget
  Widget _buildEmptyMilestoneState(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 60),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Icon(
              Icons.event_busy_rounded, size: 70, color: Color(0xFF8B66FF)),
          const SizedBox(height: 16),
          const Text('Milestone Not Found',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                RouteName.createMilestoneScreen,
              );
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF8B66FF)),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25)),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            child: const Text('Add your milestone',
                style: TextStyle(color: Color(0xFF8B66FF))),
          ),
        ],
      ),
    );
  }
}