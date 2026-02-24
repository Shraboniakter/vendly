import 'package:flutter/material.dart';

import '../../../../widgets/invitation_card.dart';

class Invitations2ndScreen extends StatelessWidget {
  const Invitations2ndScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: const BoxDecoration(
              color: Color(0xFFF6F7F9),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: const Text(
          'Invitations',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          InvitationCard(
            name: "Elina Jane",
            role: "Event Planner",
            title: "Wedding Ceremony",
            date: "Sat, 24 Jan 2025",
            time: "02:00 PM - 06:00 PM",
            location: "San Francisco, CA",
            imageUrl: "assets/images/Ellipse 1.png",
          ),
          SizedBox(height: 16),
          InvitationCard(
            name: "Stive Smith",
            role: "Event Planner",
            title: "Birthday Celebration",
            date: "Sat, 24 Jan 2025",
            time: "02:00 PM - 06:00 PM",
            location: "San Francisco, CA",
            imageUrl:"assets/images/Ellipse 1.png",
          ),
          SizedBox(height: 16),
          InvitationCard(
            name: "Stive Smith",
            role: "Event Planner",
            title: "Birthday Celebration",
            date: "Sat, 24 Jan 2025",
            time: "02:00 PM - 06:00 PM",
            location: "San Francisco, CA",
            imageUrl:"assets/images/Ellipse 1.png",
          ),
          SizedBox(height: 16),
          InvitationCard(
            name: "Stive Smith",
            role: "Event Planner",
            title: "Birthday Celebration",
            date: "Sat, 24 Jan 2025",
            time: "02:00 PM - 06:00 PM",
            location: "San Francisco, CA",
            imageUrl:"assets/images/Ellipse 1.png",
          ),
        ],
      ),
    );
  }
}
