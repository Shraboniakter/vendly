import 'package:david_nlm_orderid/presentation/widgets/common_input_field.dart';
import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/route/route_name.dart';
import '../../../../../widgets/custom_dropdown_button.dart';
import '../../../../../widgets/custom_outlined_button.dart';
import '../../../../../widgets/field_label.dart';

class CreateMilestoneScreen extends StatelessWidget {
  const CreateMilestoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> categoryList = [
      "Wedding Ceremony",
      "Decoration",
      "Catering",
      "Photography",
      "Music & DJ",
    ];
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

            FieldLabel(
              text: "Event Name",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            CommonInputField(hint: "Enter Your Service Name"),

            const SizedBox(height: 16),

            FieldLabel(
              text: "Event Budget",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            CommonInputField(hint: "Enter your address"),

            const SizedBox(height: 16),

            FieldLabel(
              text: "Event Location",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            CommonInputField(hint: "Enter your address"),

            const SizedBox(height: 16),
            FieldLabel(
              text: "Event Date",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            CustomMultiSelectDropdown(items: categoryList, hint: "Select"),

            const SizedBox(height: 16),

            FieldLabel(
              text: "Total Service",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),

            CustomMultiSelectDropdown(items: categoryList, hint: "3"),

            const SizedBox(height: 24),
            const Text(
              'Services',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF6F7F9),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FieldLabel(
                    text: "Service Type",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  CommonInputField(hint: "Catering", color: Colors.white),

                  const SizedBox(height: 16),
                  FieldLabel(
                    text: "Budget",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),

                  CommonInputField(hint: '\$4,800', color: Colors.white),

                  const SizedBox(height: 16),
                  FieldLabel(
                    text: "Guest Count",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  CommonInputField(hint: '150', color: Colors.white),

                  const SizedBox(height: 16),
                  FieldLabel(
                    text: "Food Menu",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  CommonInputField(
                    hint: 'Enter your food menu',
                    color: Colors.white,
                  ),

                  const SizedBox(height: 16),
                  FieldLabel(
                    text: "Service Duration",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: CustomMultiSelectDropdown(
                          color: Colors.white,
                          items: categoryList,
                          hint: "Select",
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text('-'),
                      ),
                      Expanded(
                        child: CustomMultiSelectDropdown(
                          color: Colors.white,
                          items: categoryList,
                          hint: "Select",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF6F7F9),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FieldLabel(
                    text: "Service Type",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  CustomMultiSelectDropdown(
                    color: Colors.white,
                    items: categoryList,
                    hint: "Catering",
                  ),

                  const SizedBox(height: 16),
                  FieldLabel(
                    text: "Budget",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),

                  CommonInputField(hint: '\$4,800', color: Colors.white),

                  const SizedBox(height: 16),
                  FieldLabel(
                    text: "Guest Count",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),

                  CommonInputField(hint: '150', color: Colors.white),

                  const SizedBox(height: 16),
                  FieldLabel(
                    text: "Decor Type",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  CustomMultiSelectDropdown(
                    items: categoryList,
                    hint: "Decor",
                    color: Colors.white,
                  ),

                  const SizedBox(height: 16),
                  FieldLabel(
                    text: "Decor Items",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),

                  CustomMultiSelectDropdown(
                    items: categoryList,
                    hint: "Decor",
                    color: Colors.white,
                  ),
                  const SizedBox(height: 16),
                  FieldLabel(
                    text: "Service Duration",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),

                  Row(
                    children: [
                      Expanded(
                        child: CustomMultiSelectDropdown(
                          items: categoryList,
                          hint: "Select",
                          color: Colors.white,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text('-'),
                      ),
                      Expanded(
                        child: CustomMultiSelectDropdown(
                          items: categoryList,
                          hint: "Select",
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF6F7F9),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FieldLabel(
                    text: "Service Type",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  CustomMultiSelectDropdown(
                    items: categoryList,
                    hint: "Catering",
                    color: Colors.white,
                  ),

                  const SizedBox(height: 16),
                  FieldLabel(
                    text: "Budget",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),

                  CommonInputField(hint: '\$4,800', color: Colors.white),

                  const SizedBox(height: 16),
                  FieldLabel(
                    text: "Number of Photographers",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),

                  CommonInputField(hint: '2', color: Colors.white),

                  const SizedBox(height: 16),
                  FieldLabel(
                    text: "Delivery Timeline",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  CustomMultiSelectDropdown(
                    items: categoryList,
                    hint: "Photography",
                    color: Colors.white,
                  ),

                  const SizedBox(height: 16),
                  FieldLabel(
                    text: "Service Duration",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),

                  Row(
                    children: [
                      Expanded(
                        child: CustomMultiSelectDropdown(
                          items: categoryList,
                          hint: "Select",
                          color: Colors.white,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text('-'),
                      ),
                      Expanded(
                        child: CustomMultiSelectDropdown(
                          items: categoryList,
                          hint: "Select",
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Action Buttons
            PrimaryButton(
              borderRadius: 32,
              title: "Save & Continue",
              onTap: () {
                Navigator.pushNamed(context, RouteName.createPaymentScreen);
              },
            ),

            const SizedBox(height: 12),

            CustomOutlinedButton(
              text: 'Add new categories',
              onTap: () {
                print("Category Added!");
              },
            ),
          ],
        ),
      ),
    );
  }
}
