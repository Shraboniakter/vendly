// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Slider3Screen extends StatelessWidget {
  const Slider3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Business Settings')),
      body: _buildStep3(),
    );
  }

  Widget _buildStep3() {
    return _pageWrapper([
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: const Text(
          "Toggle Business Availability",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        value: true,
        onChanged: (v) {},
        activeThumbColor: Colors.deepPurpleAccent,
      ),
      _label("Default Working Hours"),
      Row(
        children: [
          Expanded(child: _textField("11:00 AM", Icons.access_time)),
          const SizedBox(width: 10),
          Expanded(child: _textField("11:00 PM", Icons.access_time)),
        ],
      ),

      _label("Intra-service interval"),
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFF0F4F7),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            _buildPicker("hours", 24),
            const SizedBox(width: 10),
            _buildPicker("minutes", 60),
          ],
        ),
      ),

      _label("Working Days"),
      ...["Sunday", "Monday", "Tuesday", "Wednesday"].map(
        (day) => CheckboxListTile(
          title: Text(day, style: const TextStyle(fontSize: 14)),
          value: true,
          onChanged: (v) {},
          controlAffinity: ListTileControlAffinity.trailing,
        ),
      ),

      const SizedBox(height: 20),

      Container(
        height: 52,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFF4F6F9),
          borderRadius: BorderRadius.circular(30),
        ),
        child: const Row(
          children: [
            Icon(
              Icons.discount_outlined,
              color: Colors.deepPurpleAccent,
              size: 20,
            ),
            SizedBox(width: 10),
            Text('gp6544142', style: TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
      ),

      const SizedBox(height: 20),

      ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurpleAccent,
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: () {},
        child: const Text(
          "Save And Proceed",
          style: TextStyle(color: Colors.white),
        ),
      ),
    ]);
  }

  Widget _buildPicker(String label, int count) {
    return Expanded(
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: CupertinoPicker(
          itemExtent: 35,
          selectionOverlay: Container(
            decoration: BoxDecoration(
              color: Colors.deepPurpleAccent.withOpacity(0.2),
            ),
          ),
          onSelectedItemChanged: (i) {},
          children: List.generate(
            count,
            (i) => Center(child: Text("$i $label")),
          ),
        ),
      ),
    );
  }

  Widget _pageWrapper(List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView(children: children),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _textField(String hint, IconData icon) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
      ),
    );
  }
}
