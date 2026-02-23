import 'package:flutter/material.dart';

import '../../../../../../core/route/route_name.dart';

class CreatePaymentScreen extends StatefulWidget {
  @override
  _CreatePaymentScreenState createState() => _CreatePaymentScreenState();
}

class _CreatePaymentScreenState extends State<CreatePaymentScreen> {
  // Breakdown list maintain korar jonno ekti list
  List<int> breakdowns = [1, 2, 3];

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
        title: const Text('Create Payment',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Event Budget Section
            Text("Event Budget", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            SizedBox(height: 10),
            _buildTextField("Enter your total budget"),

            SizedBox(height: 25),
            Text("Payment Breakdown", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            SizedBox(height: 15),

            // Dynamic Payment Breakdown Cards
            Column(
              children: breakdowns.map((index) => _buildBreakdownCard()).toList(),
            ),

            // Add New Breakdown Button
            SizedBox(height: 10),
            OutlinedButton(
              onPressed: () {
                setState(() {
                  breakdowns.add(breakdowns.length + 1);
                });
              },
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.deepPurpleAccent),
                minimumSize: Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: Text("Add New Breakdown", style: TextStyle(color: Colors.deepPurpleAccent, fontSize: 16)),
            ),

            // Save & Continue Button
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  RouteName.paymentBreakdownView,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurpleAccent, // Image er sathe mil rekhe
                minimumSize: Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: Text("Save & Continue", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  // Protiti Breakdown Card er jonno Widget
  Widget _buildBreakdownCard() {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Color(0xFFF6F8FA),// Light background
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLabelAndField("Payment Type", "Enter your payment type"),
          SizedBox(height: 15),
          _buildLabelAndField("Budget", "Enter your budget"),
          SizedBox(height: 15),
          _buildLabelAndField("Due Date", "Enter your due date"),
        ],
      ),
    );
  }

  // Label ebong Input Field er shortcut widget
  Widget _buildLabelAndField(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black87)),
        SizedBox(height: 8),
        _buildTextField(hint),
      ],
    );
  }

  // Custom Styled TextField
  Widget _buildTextField(String hint) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
        filled: true,
        fillColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
      ),
    );
  }
}