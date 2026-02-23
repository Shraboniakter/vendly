import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';

import '../../../../../core/route/route_name.dart';
import '../../../../widgets/custom_outlined_button.dart';

class BookingRequestScreen extends StatelessWidget {
  const BookingRequestScreen({super.key});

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
          'Booking Request',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Event Header Card
            _buildEventHeader(),
            const SizedBox(height: 16),

            // Main Details Container
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade200),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Your Service',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  _buildDetailRow(
                    Icons.inventory_2_outlined,
                    'Services',
                    'Wedding Ceremony',
                  ),
                  _buildDetailRow(
                    Icons.calendar_month_outlined,
                    'Date',
                    'Sat, 24 Jan 2025',
                  ),
                  _buildDetailRow(
                    Icons.location_on_outlined,
                    'Location',
                    'San Francisco, CA',
                  ),
                  _buildDetailRow(Icons.people_outline, 'Guest', '100'),
                  _buildDetailRow(
                    Icons.account_balance_wallet_outlined,
                    'Budget',
                    '\$120K',
                  ),
                  _buildDetailRow(Icons.access_time, 'Duration', '4 hrs'),

                  const Divider(height: 32, thickness: 1),
                  const Text(
                    'Included Requirements',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _buildRequirementItem('Catering'),
                  _buildRequirementItem('Decor'),
                  _buildRequirementItem('Photography'),

                  const Divider(height: 32, thickness: 1),
                  const Text(
                    'Reference Images',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _buildImageGrid(),
                ],
              ),
            ),
            const SizedBox(height: 24),


            PrimaryButton(
              title: "Accept Request",
              onTap: () {
                Navigator.pushNamed(context, RouteName.milestonesScreen);
              },
            ),

            const SizedBox(height: 12),
            CustomOutlinedButton(
              text: 'Cancel Request',
              onTap: () {
                print("Category Added!");
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }


  Widget _buildEventHeader() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(
              'https://images.unsplash.com/photo-1519741497674-611481863552?w=200',
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Wedding Ceremony',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const Text(
                  'Looking for a full-service planner...',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: const [
                    Icon(Icons.star, color: Colors.amber, size: 16),
                    Text(
                      ' 4.5',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      ' | (120 Reviews)',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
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


  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.black87),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildRequirementItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle_outline,
            size: 20,
            color: Colors.black54,
          ),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ],
      ),
    );
  }


  Widget _buildImageGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: 6,
      itemBuilder: (context, index) => ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(
          'https://images.unsplash.com/photo-1511795409834-ef04bbd61622?w=150',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
