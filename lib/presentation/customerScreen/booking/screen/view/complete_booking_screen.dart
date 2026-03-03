import 'package:david_nlm_orderid/core/extension/num_extension.dart';
import 'package:david_nlm_orderid/presentation/widgets/custom_back_button.dart';
import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/route/route_name.dart';
import '../../../bottom_nav/viewmodel/bottom_nav_bar_viewmodel.dart';

class CompleteBookingScreen extends ConsumerStatefulWidget {
  const CompleteBookingScreen({super.key});

  @override
  ConsumerState<CompleteBookingScreen> createState() =>
      _CompleteBookingScreenState();
}

class _CompleteBookingScreenState extends ConsumerState<CompleteBookingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: CustomBackButton(context),
        title: Text('Complete Booking', style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildCard(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.deepPurpleAccent[100],
                    child: Icon(Icons.check, color: Colors.white, size: 40),
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Booking Completed Successfully",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Text(
                    "Thank you for using our service!",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            _buildCard(
              child: Column(
                children: [
                  ListTile(
                    leading: CircleAvatar(
                      backgroundImage: AssetImage(
                        "assets/images/Ellipse 3351.png",
                      ),
                    ),
                    title: Text(
                      "Jose Villa (CA)",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("Completed on 31 Dec 2025"),
                    trailing: GestureDetector(
                      onTap:(){
                        Navigator.pushNamed(
                          context,
                          RouteName
                              .allReviewsScreen,
                        );
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.star, color: Colors.orange, size: 20),
                          Text(" 4.6 (124)"),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    height: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: AssetImage("assets/images/Map1.png"),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            _buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Price Details",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Divider(height: 30, thickness: 1, color: Colors.grey[100]),
                  _priceRow("Regular Price", "\$100.00"),
                  _priceRow("Discount Price", "\$20.00"),
                  _priceRow("Travel Fee", "\$50.00"),
                  Divider(height: 30, thickness: 1, color: Colors.grey[100]),
                  _priceRow("Total price", "\$130.00", isTotal: true),
                ],
              ),
            ),

            _buildCard(
              child: Column(
                children: [
                  Text(
                    "How was your experience?",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Your feedback helps our improve",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      5,
                      (index) => Icon(
                        Icons.star,
                        color: index < 4 ? Colors.orange : Colors.grey[300],
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    decoration: InputDecoration(
                      hintText: "Write a quick review (optional)...",
                      filled: true,
                      fillColor: Colors.grey[50],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    maxLines: 3,
                  ),
                ],
              ),
            ),
            PrimaryButton(
              title: "Book Again",
              onTap: () {
                ref.read(customerNavBarProvider.notifier).onTabIndex(2);
                Navigator.pushNamed(context, RouteName.customerBottomNavScreen);
              },
            ),
            20.verticalSpace,
          ],
        ),
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: child,
    );
  }

  Widget _priceRow(String label, String price, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            price,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
