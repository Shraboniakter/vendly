import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectId extends StatefulWidget {
  const SelectId({super.key});

  @override
  State<SelectId> createState() => _SelectIdState();
}

class _SelectIdState extends State<SelectId> {
  String selectedMethod = "passport";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Expanded(
              child: Container(
                height: 4,
                color: Colors.deepPurpleAccent,
                margin: const EdgeInsets.symmetric(horizontal: 2),
              ),
            ),
            Expanded(
              child: Container(
                height: 4,
                color: Colors.grey.shade200,
                margin: const EdgeInsets.symmetric(horizontal: 2),
              ),
            ),
            Expanded(
              child: Container(
                height: 4,
                color: Colors.grey.shade200,
                margin: const EdgeInsets.symmetric(horizontal: 2),
              ),
            ),
            Expanded(
              child: Container(
                height: 4,
                color: Colors.grey.shade200,
                margin: const EdgeInsets.symmetric(horizontal: 2),
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            Text(
              "Select ID type",
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8.h),
            Text(
              "Document Issuing Country/Region",
              style: TextStyle(fontSize: 14.sp, color: Colors.grey),
            ),
            SizedBox(height: 15.h),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 5.h),
              decoration: BoxDecoration(
                color: const Color(0xFFF4F6F9),
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("🇬🇧", style: TextStyle(fontSize: 20)),
                  SizedBox(width: 10.w),
                  const Text(
                    "London",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  const Icon(Icons.arrow_drop_down),
                ],
              ),
            ),

            SizedBox(height: 30.h),
            Text(
              "What method would you prefer to use?",
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20.h),

            _buildSelectionCard(
              id: "passport",
              title: "State ID or passport",
              icon: Icons.badge_outlined,
            ),

            SizedBox(height: 15.h),

            _buildSelectionCard(
              id: "license",
              title: "Business License",
              icon: Icons.description_outlined,
            ),

            SizedBox(height: 20.h),
            PrimaryButton(title: 'Agree and continue', onTap: () {}),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionCard({
    required String id,
    required String title,
    required IconData icon,
  }) {
    bool isSelected = selectedMethod == id;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedMethod = id;
        });
      },
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? Colors.deepPurpleAccent : Colors.grey.shade200,
            width: 2,
          ),
          color: Colors.white,
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: const Color(0xFFF4F0FF),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(icon, color: Colors.deepPurpleAccent, size: 24.sp),
            ),
            SizedBox(width: 15.w),

            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),

            Container(
              height: 20.h,
              width: 20.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? Colors.deepPurpleAccent
                      : Colors.grey.shade300,
                  width: isSelected ? 6 : 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
