import 'package:flutter/material.dart';

import '../../../../../core/route/route_name.dart';
import '../../../../widgets/custom_outlined_button.dart';
import '../../../../widgets/primary_button.dart';


class ReviewApprovalScreen extends StatelessWidget {
  const ReviewApprovalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        elevation: 0,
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
          'Review & Approval',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildCard(
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      'assets/images/Image.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Wedding Ceremony",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Looking for a full-service planner...",
                          style: TextStyle(color: Colors.grey),
                        ),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 16),
                            Text(
                              " 4.5  (120 Reviews)",
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            _buildCard(
              title: "Your Service",
              child: Column(
                children: [
                  _detailRow(
                    Icons.business_center,
                    "Services",
                    "Wedding Ceremony",
                  ),
                  _detailRow(Icons.calendar_today, "Date", "Sat, 24 Jan 2025"),
                  _detailRow(
                    Icons.location_on,
                    "Location",
                    "San Francisco, CA",
                  ),
                  _detailRow(Icons.people, "Guest", "100"),
                  Divider(),
                  Text(
                    "Services & Pricing",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  _priceRow("Venue & Rentals", "\$25,000"),
                  _priceRow("Decoration", "\$20,000"),
                  _priceRow("Catering & Service", "\$20,000"),
                  _priceRow("Photography", "\$10,000"),
                ],
              ),
            ),

            _buildCard(
              title: "Timeline Preview",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _timelineItem(
                    "Initial Consultation",
                    "Completed Jan 02, 2026",
                  ),
                  _timelineItem(
                    "Approve Proposal & Deposit",
                    "Due by Jan 12, 2026",
                  ),
                  _timelineItem(
                    "Vendor Finalization",
                    "Estimated Jan 13, 2026",
                  ),
                ],
              ),
            ),

            _buildCard(
              title: "Payment Schedule",
              child: Column(
                children: [
                  _priceRow(
                    "Deposit (30%)",
                    "\$30,000",
                    subtitle: "Jan 02, 2026",
                  ),
                  _priceRow("Mid-Event", "\$40,000", subtitle: "Jan 15, 2026"),
                  _priceRow(
                    "Final Payment",
                    "\$40,000",
                    subtitle: "Jan 25, 2026",
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),
            PrimaryButton(onTap: () {
              Navigator.pushNamed(
                context,
                RouteName.requestChangesScreen,
              );

            }, title: "Approve & Pay"),

            SizedBox(height: 10),
            CustomOutlinedButton(
              text: 'Request Changes',
              onTap: () {
               
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard({String? title, required Widget child}) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(
              title,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
          ],
          child,
        ],
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey),
          SizedBox(width: 8),
          Text(label, style: TextStyle(color: Colors.grey[700])),
          Spacer(),
          Text(value, style: TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _priceRow(String label, String price, {String? subtitle}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(fontSize: 14)),
              if (subtitle != null)
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
            ],
          ),
          Text(price, style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _timelineItem(String title, String status) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
          Text(status, style: TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}