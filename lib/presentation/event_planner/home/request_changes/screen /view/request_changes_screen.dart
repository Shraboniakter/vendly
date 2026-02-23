import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/route/route_name.dart';
import '../../../../../widgets/common_input_field.dart';
import '../../../../../widgets/custom_dropdown_button.dart';
import '../../../../../widgets/field_label.dart';

class RequestChangesScreen extends StatelessWidget {
  const RequestChangesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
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
          'Request Changes',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10.h),
              Text(
                "What would you like to adjust?",
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8.h),
              Text(
                "Select multiple topic for your feedback to help the planner understand your needs.",
                style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
              ),
              SizedBox(height: 25.h),
        
              CustomMultiSelectDropdown(
                items: const [
                  "Budget",
                  "Timeline",
                  "Guest Count",
                  "Location",
                  "Decorations",
                ],
                hint: "Select Topics",
              ),
              SizedBox(height: 20.h),
        
              const FieldLabel(text: "Changes Reason (required)"),
              CommonInputField(
                hint:
                    "I want to change my budget from \$120K to \$130K to accommodate the extra floral arrangements",
                max: 5,
              ),
        
              SizedBox(height: 20.h),
        
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F7F9),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: Colors.blueAccent,
                      size: 20.sp,
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Text(
                        "Your feedback will be sent directly to the planner for review. They may contact you to clarify details.",
                        style: TextStyle(fontSize: 12.sp, color: Colors.black54),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 222),
        
              PrimaryButton(title: "Send to Planner", onTap: () {
                Navigator.pushNamed(
                  context,
                  RouteName.changeRequestReviewScreen
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
