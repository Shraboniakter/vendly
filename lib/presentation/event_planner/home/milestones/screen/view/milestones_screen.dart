import 'package:david_nlm_orderid/presentation/widgets/custom_back_button.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/route/route_name.dart';

class MilestonesScreen extends StatelessWidget {
  const MilestonesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final them = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: CustomBackButton(context),
        title: const Text('Milestones'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCountdownCard(context),

            const SizedBox(height: 24),
            const Text(
              'Milestone',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 16),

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

  Widget _buildCountdownCard(BuildContext context) {
    final them = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: them.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Wedding Event',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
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
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF8B66FF),
            ),
          ),
          Text(
            unit,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
    );
  }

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
            Icons.event_busy_rounded,
            size: 70,
            color: Color(0xFF8B66FF),
          ),
          const SizedBox(height: 16),
          const Text(
            'Milestone Not Found',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () {
              Navigator.pushNamed(context, RouteName.createMilestoneScreen);
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF8B66FF)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            child: const Text(
              'Add your milestone',
              style: TextStyle(color: Color(0xFF8B66FF)),
            ),
          ),
        ],
      ),
    );
  }
}
