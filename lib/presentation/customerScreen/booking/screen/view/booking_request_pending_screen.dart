// ignore_for_file: deprecated_member_use

import 'package:david_nlm_orderid/presentation/widgets/custom_outlined_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/route/route_name.dart';
import '../../../../widgets/custom_back_button.dart';

class BookingRequestPendingScreen extends StatelessWidget {
  const BookingRequestPendingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
        title: Text("Photographer"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.0.r),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Color(0xffF6F8FA),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 60,
                    width: 60,
                    child: CircularProgressIndicator(
                      strokeWidth: 6,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Colors.deepPurpleAccent.withOpacity(0.5),
                      ),
                      backgroundColor: Colors.grey[200],
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Pending Confirmation",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "We have sent your request to the vendor.\nPlease wait for their acceptance.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Color(0xffF6F8FA),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage(
                      "assets/images/Ellipse 3351.png",
                    ),
                  ),
                  SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Jose Villa (CA)",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.settings, size: 14, color: Colors.grey),
                          SizedBox(width: 4),
                          Text(
                            "Media Studio",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap:(){
                      Navigator.pushNamed(
                        context,
                        RouteName
                            .allReviewsScreen,
                      );
                    },
                    child: Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 20),
                        Text(
                          " 4.6",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          " (124)",
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Booking Details",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 15),
                  _buildDetailRow(
                    Icons.inventory_2_outlined,
                    "Services",
                    "Wedding Photography",
                  ),
                  _buildDetailRow(
                    Icons.storefront,
                    "Vendor",
                    "Jose Villa (CA)",
                  ),
                  _buildDetailRow(Icons.grid_view, "Type", "Home"),
                  _buildDetailRow(
                    Icons.calendar_today,
                    "Dates",
                    "Wed, 31 Dec 2025",
                  ),
                  _buildDetailRow(Icons.access_time, "Duration", "4 Hour"),

                  Divider(height: 30, thickness: 1, color: Colors.grey[100]),

                  Text(
                    "Price Details",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 10),
                  _buildPriceRow("Regular Price", "\$100.00"),
                  _buildPriceRow("Discount Price", "\$20.00"),
                  _buildPriceRow("Travel Fee", "\$50.00"),
                  Divider(height: 20, thickness: 1, color: Colors.grey[100]),
                  _buildPriceRow("Total price", "\$130.00", isTotal: true),
                ],
              ),
            ),
            SizedBox(height: 30),

            Text(
              "Waiting for vendor response...",
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 10),
            CustomOutlinedButton(
              text: "Cancel Request",
              onTap: () {
                Navigator.pushNamed(context, RouteName.upcomingBookingScreen);
              },
              color: Color(0xffEB3D4D),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.black54),
          SizedBox(width: 10),
          Text(title, style: TextStyle(color: Colors.black87)),
          Spacer(),
          Text(value, style: TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String title, String price, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: isTotal ? Colors.black : Colors.grey[600],
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            price,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
