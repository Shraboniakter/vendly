import 'package:flutter/material.dart';

class PaymentBreakdownView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:AppBar(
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
        title: const Text('Payment Breakdown',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Total Budget Header Card
            _buildHeaderCard(),

            SizedBox(height: 30),
            Text("Payment Breakdown", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            SizedBox(height: 20),

            // Timeline with Payment Cards
            _buildTimelineSection(),

            SizedBox(height: 30),

            // Send to Customer Button
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF8161FF), // Purple color
                minimumSize: Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: Text("Send To Customer", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Header Section
  Widget _buildHeaderCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 30),
      decoration: BoxDecoration(
        color: Color(0xFFF7F8FA),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text("Total Event Budget", style: TextStyle(color: Colors.grey[600], fontSize: 14)),
          SizedBox(height: 10),
          Text("\$110,000.00", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black)),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Color(0xFFEBE6FF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.circle, size: 8, color: Color(0xFF8161FF)),
                SizedBox(width: 5),
                Text("Budget Balanced", style: TextStyle(color: Color(0xFF8161FF), fontSize: 12, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Timeline & Cards Section
  Widget _buildTimelineSection() {
    List<Map<String, dynamic>> items = [
      {"title": "Deposit", "amount": "\$30,000.00", "date": "Jan 02, 2026", "status": "done"},
      {"title": "Mid-Event Payment", "amount": "\$40,000.00", "date": "Jan 15, 2026", "status": "current"},
      {"title": "Final Payment", "amount": "\$40,000.00", "date": "Jan 25, 2026", "status": "pending"},
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return IntrinsicHeight(
          child: Row(
            children: [
              // Left Timeline Line
              Column(
                children: [
                  _getIndicator(items[index]['status']),
                  if (index != items.length - 1)
                    Expanded(
                      child: Container(
                        width: 3,
                        color: items[index]['status'] == 'done' ? Color(0xFF8161FF) : Color(0xFFEBE6FF),
                      ),
                    ),
                ],
              ),
              SizedBox(width: 15),
              // Right Card
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: _buildPaymentCard(items[index]),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Step Indicator (Circle)
  Widget _getIndicator(String status) {
    if (status == 'done') {
      return Container(
        padding: EdgeInsets.all(2),
        decoration: BoxDecoration(shape: BoxShape.circle, color: Color(0xFF8161FF)),
        child: Icon(Icons.check, size: 16, color: Colors.white),
      );
    } else if (status == 'current') {
      return Container(
        height: 20, width: 20,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Color(0xFF8161FF), width: 2),
        ),
        child: Center(child: Icon(Icons.check, size: 14, color: Color(0xFF8161FF))),
      );
    } else {
      return Container(
        height: 20, width: 20,
        decoration: BoxDecoration(shape: BoxShape.circle, color: Color(0xFFF3F3F3)),
        child: Center(child: Icon(Icons.check, size: 14, color: Colors.white)),
      );
    }
  }

  // Payment Info Card Widget
  Widget _buildPaymentCard(Map<String, dynamic> data) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(data['title'], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Color(0xFFF0EDFF),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    Icon(Icons.edit_outlined, size: 14, color: Color(0xFF8161FF)),
                    SizedBox(width: 4),
                    Text("Edit", style: TextStyle(color: Color(0xFF8161FF), fontSize: 12)),
                  ],
                ),
              )
            ],
          ),
          SizedBox(height: 8),
          Text(data['amount'], style: TextStyle(color: Color(0xFF8161FF), fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.calendar_today_outlined, size: 14, color: Colors.grey),
              SizedBox(width: 6),
              Text("Due Date: ${data['date']}", style: TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}