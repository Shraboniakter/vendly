import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constansts/color_manger.dart';
import '../../../../widgets/custom_back_button.dart';
import '../../../bottom_nav/viewModel/event_bottom_nav_viewModel.dart';

class CreateServiceScreen extends ConsumerWidget {
  const CreateServiceScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(

        title: Text("Create New Service"),
        backgroundColor: ColorManager.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context,onPressed: (){
            ref
                .read(eventNavBarProvider.notifier)
                .onTabIndex(0);
          }),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Custom Progress Bar
            Row(
              children: [
                Expanded(child: Container(height: 4, color: const Color(0xFF8B66FF))),
                Expanded(child: Container(height: 4, color: Colors.grey[200])),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Service Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            const SizedBox(height: 20),
            _buildLabel('Service Name'),
            _buildTextField('Enter your service name'),

            const SizedBox(height: 15),
            _buildLabel('Event Type'),
            _buildDropdownField('Wedding'),

            const SizedBox(height: 15),
            _buildLabel('Services Included'),
            GestureDetector(
              onTap: () => _showMultiSelectDialog(context),
              child: _buildDropdownField('Select multiple'),
            ),

            const SizedBox(height: 15),
            _buildLabel('Budget Range'),
            Row(
              children: [
                Expanded(child: _buildTextField('\$')),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text('-'),
                ),
                Expanded(child: _buildTextField('\$')),
              ],
            ),

            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  ref
                      .read(eventNavBarProvider.notifier)
                      .onTabIndex(5);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B66FF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                child: const Text('Save', style: TextStyle(fontSize: 18, color: Colors.white)),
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
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15)),
    );
  }

  // Text Field Widget
  Widget _buildTextField(String hint) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: const Color(0xFFF6F7F9),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      ),
    );
  }

  // Dropdown UI (Static)
  Widget _buildDropdownField(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7F9),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text, style: TextStyle(color: Colors.grey[600])),
          const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
        ],
      ),
    );
  }


  // Multi-select Dialog Logic
  void _showMultiSelectDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor:ColorManager.white ,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Included Services', style: TextStyle(fontSize: 18)),
              IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildCheckbox('Catering', true),
              _buildCheckbox('Decor', true),
              _buildCheckbox('Photography', true),
              _buildCheckbox('Logistics', false),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCheckbox(String title, bool val) {
    return CheckboxListTile(
      value: val,
      title: Text(title),
      activeColor: const Color(0xFF8B66FF),
      onChanged: (v) {},
      controlAffinity: ListTileControlAffinity.leading,
    );
  }
}