import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constansts/color_manger.dart';
import '../../../../widgets/common_input_field.dart';
import '../../../../widgets/custom_back_button.dart';
import '../../../../widgets/custom_dropdown_button.dart';
import '../../../../widgets/field_label.dart';
import '../../../../widgets/primary_button.dart';
import '../../../bottom_nav/viewModel/event_bottom_nav_viewModel.dart';

class CreateServiceScreen extends ConsumerWidget {
  CreateServiceScreen({super.key});

  final List<String> categoryList = [
    "Wedding Ceremony",
    "Decoration",
    "Catering",
    "Photography",
    "Music & DJ",
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
          child: CustomBackButton(
            context,
            onPressed: () {
              ref.read(eventNavBarProvider.notifier).onTabIndex(0);
            },
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(height: 4, color: const Color(0xFF8B66FF)),
                ),
                Expanded(child: Container(height: 4, color: Colors.grey[200])),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Service Details',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            FieldLabel(
              text: "Service Name",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),

            CommonInputField(hint: "Enter your service name"),

            const SizedBox(height: 15),
            FieldLabel(
              text: "Event Type",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            CustomMultiSelectDropdown(
              items: categoryList,
              hint: "Choose services...",
            ),

            const SizedBox(height: 15),
            CustomMultiSelectDropdown(
              items: categoryList,
              hint: "Choose services...",
            ),

            const SizedBox(height: 15),
            FieldLabel(
              text: "Budget Range",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            Row(
              children: [
                Expanded(child: CommonInputField(hint: '\$')),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text('-'),
                ),
                Expanded(child: CommonInputField(hint: '\$')),
              ],
            ),

            const SizedBox(height: 30),

            PrimaryButton(
              title: "Save",
              onTap: () {
                ref.read(eventNavBarProvider.notifier).onTabIndex(5);
              },
            ),
          ],
        ),
      ),
    );
  }
}
