

import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';

import '../../core/route/route_name.dart';
import 'custom_outlined_button.dart';

class InvitationCard extends StatelessWidget {
  final String name, role, title, date, time, location, imageUrl;

  const InvitationCard({
    super.key,
    required this.name,
    required this.role,
    required this.title,
    required this.date,
    required this.time,
    required this.location,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFFF8F9FB),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(radius: 25, backgroundImage: AssetImage(imageUrl)),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    role,
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 20),

          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          SizedBox(height: 12),

          Row(
            children: [
              Icon(
                Icons.calendar_month_outlined,
                size: 20,
                color: Colors.black87,
              ),
              SizedBox(width: 8),
              Text("$date  •  $time", style: TextStyle(color: Colors.black54)),
            ],
          ),
          SizedBox(height: 8),

          Row(
            children: [
              Icon(Icons.location_on_outlined, size: 20, color: Colors.black87),
              SizedBox(width: 8),
              Text(location, style: TextStyle(color: Colors.black54)),
            ],
          ),
          SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: CustomOutlinedButton(
                  text: "Cancel Invite",
                  onTap: () {},
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: PrimaryButton(title: "View Details", onTap: () {
                  Navigator.pushNamed(
                      context,
                      RouteName.invitationDetailsScreen
                  );
                },),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
