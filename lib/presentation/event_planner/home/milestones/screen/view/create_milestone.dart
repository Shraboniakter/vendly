import 'package:flutter/material.dart';

import '../../../../../../core/route/route_name.dart';

class CreateMilestoneScreen extends StatelessWidget {
  const CreateMilestoneScreen({super.key});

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
          'Create Milestone',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Milestone Details',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Milestone Details Section
            _buildLabel('Event Name'),
            _buildTextField('Enter your service name'),

            const SizedBox(height: 16),
            _buildLabel('Event Budget'),
            _buildTextField('Enter your address'),

            const SizedBox(height: 16),
            _buildLabel('Event Location'),
            _buildTextField('Enter your address'),

            const SizedBox(height: 16),
            _buildLabel('Event Date'),
            _buildDropdownField('Select'),

            const SizedBox(height: 16),
            _buildLabel('Total Service'),
            _buildDropdownField('3'),

            const SizedBox(height: 24),
            const Text(
              'Services',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Services Inner Card Section
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF6F7F9),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Service Type'),
                  _buildWhiteDropdownField('Catering'),

                  const SizedBox(height: 16),
                  _buildLabel('Budget'),
                  _buildWhiteTextField('\$4,800'),

                  const SizedBox(height: 16),
                  _buildLabel('Guest Count'),
                  _buildWhiteTextField('150'),

                  const SizedBox(height: 16),
                  _buildLabel('Food Menu'),
                  _buildWhiteTextField('Enter your food menu'),

                  const SizedBox(height: 16),
                  _buildLabel('Service Duration'),
                  Row(
                    children: [
                      Expanded(child: _buildWhiteDropdownField('Select')),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text('-'),
                      ),
                      Expanded(child: _buildWhiteDropdownField('Select')),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 16,),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF6F7F9),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Service Type'),
                  _buildWhiteDropdownField('Catering'),

                  const SizedBox(height: 16),
                  _buildLabel('Budget'),
                  _buildWhiteTextField('\$4,800'),

                  const SizedBox(height: 16),
                  _buildLabel('Guest Count'),
                  _buildWhiteTextField('150'),

                  const SizedBox(height: 16),
                  _buildLabel('Decor Type'),
                  _buildWhiteDropdownField('Decor'),
                  const SizedBox(height: 16),
                  _buildLabel('Decor Items'),
                  _buildWhiteDropdownField('Decor'),
                  const SizedBox(height: 16),
                  _buildLabel('Service Duration'),
                  Row(
                    children: [
                      Expanded(child: _buildWhiteDropdownField('Select')),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text('-'),
                      ),
                      Expanded(child: _buildWhiteDropdownField('Select')),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 16,),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF6F7F9),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Service Type'),
                  _buildWhiteDropdownField('Catering'),

                  const SizedBox(height: 16),
                  _buildLabel('Budget'),
                  _buildWhiteTextField('\$4,800'),

                  const SizedBox(height: 16),
                  _buildLabel('Number of Photographers'),
                  _buildWhiteTextField('2'),

                  const SizedBox(height: 16),
                  _buildLabel('Delivery Timeline'),
                  _buildWhiteDropdownField('Photography'),
                  const SizedBox(height: 16),
                  _buildLabel('Service Duration'),
                  Row(
                    children: [
                      Expanded(child: _buildWhiteDropdownField('Select')),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text('-'),
                      ),
                      Expanded(child: _buildWhiteDropdownField('Select')),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),


            // Action Buttons
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  // Navigator.pushNamed(
                  //   context,
                  //   RouteName.milestonesScreen,
                  // );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B66FF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  elevation: 0,
                ),
                child: const Text('Accept Request', style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF8B66FF)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text('Cancel Request', style: TextStyle(fontSize: 16, color: Color(0xFF8B66FF), fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Label Widget
  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15),
      ),
    );
  }

  // Main Background Text Field
  Widget _buildTextField(String hint) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        filled: true,
        fillColor: const Color(0xFFF6F7F9),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
    );
  }

  // White Background Text Field (for inside the gray card)
  Widget _buildWhiteTextField(String hint) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
    );
  }

  // Dropdown UI
  Widget _buildDropdownField(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7F9),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text, style: const TextStyle(color: Colors.grey)),
          const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
        ],
      ),
    );
  }

  // White Dropdown UI (for inside the gray card)
  Widget _buildWhiteDropdownField(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text, style: const TextStyle(color: Colors.grey)),
          const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
        ],
      ),
    );
  }
}
