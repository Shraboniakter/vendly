// ignore_for_file: library_private_types_in_public_api, avoid_print

import 'package:david_nlm_orderid/presentation/vendor/home_part/slider1.dart';
import 'package:david_nlm_orderid/presentation/vendor/home_part/slider2_screen.dart';
import 'package:flutter/material.dart';

class CreateBusiness extends StatefulWidget {
  const CreateBusiness({super.key});
  @override
  _CreateBusinessState createState() => _CreateBusinessState();
}

class _CreateBusinessState extends State<CreateBusiness> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Create Business",
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            child: Row(
              children: [
                Expanded(child: _buildSliderSegment(0)),
                SizedBox(width: 5),
                Expanded(child: _buildSliderSegment(1)),
                SizedBox(width: 5),
                Expanded(child: _buildSliderSegment(2)),
              ],
            ),
          ),

          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (int index) =>
                  setState(() => _currentPage = index),
              children: [Slider1Screen(), Slider2Screen(), _buildStep3()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliderSegment(int index) {
    return Container(
      height: 5,
      decoration: BoxDecoration(
        color: _currentPage == index
            ? Colors.deepPurpleAccent
            : Colors.grey[200],
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  Widget _buildStep3() {
    return _pageWrapper([
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(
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
          SizedBox(width: 10),
          Expanded(child: _textField("11:00 PM", Icons.access_time)),
        ],
      ),
      _label("Working Days"),
      ...["Sunday", "Monday", "Tuesday", "Wednesday"]
          .map(
            (day) => CheckboxListTile(
              title: Text(day, style: TextStyle(fontSize: 14)),
              value: true,
              onChanged: (v) {},
              controlAffinity: ListTileControlAffinity.trailing,
            ),
          )
       ,
      SizedBox(height: 20),
      _nextButton(() => print("Business Created!")),
    ]);
  }

  Widget _pageWrapper(List<Widget> children) => SingleChildScrollView(
    padding: EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    ),
  );

  Widget _label(String text) => Padding(
    padding: EdgeInsets.only(top: 15, bottom: 8),
    child: Text(
      text,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 13,
        color: Colors.black87,
      ),
    ),
  );

  Widget _textField(String hint, IconData icon, {int maxLines = 1}) =>
      TextField(
        maxLines: maxLines,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, size: 20, color: Colors.grey),
          hintText: hint,
          filled: true,
          fillColor: Colors.grey[50],
          contentPadding: EdgeInsets.symmetric(vertical: 10),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
        ),
      );

  Widget _nextButton(VoidCallback onPressed) => Container(
    margin: EdgeInsets.only(top: 20),
    width: double.infinity,
    height: 50,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepPurpleAccent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Text(
        "Next",
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    ),
  );
}
