// ignore_for_file: file_names, library_private_types_in_public_api

import 'package:david_nlm_orderid/presentation/widgets/common_input_field.dart';
import 'package:david_nlm_orderid/presentation/widgets/field_label.dart';
import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/route/route_name.dart';
import '../../../../../widgets/custom_outlined_button.dart';

class CreatePaymentScreen extends StatefulWidget {
  const CreatePaymentScreen({super.key});

  @override
  _CreatePaymentScreenState createState() => _CreatePaymentScreenState();
}

class _CreatePaymentScreenState extends State<CreatePaymentScreen> {
  List<int> breakdowns = [1, 2, 3];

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
          'Create Payment',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Event Budget",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 10),
            CommonInputField(hint: "Enter your total budget"),

            SizedBox(height: 25),
            Text(
              "Payment Breakdown",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 15),

            Column(
              children: breakdowns
                  .map((index) => _buildBreakdownCard())
                  .toList(),
            ),

            SizedBox(height: 10),
            CustomOutlinedButton(
              text: 'Add New Breakdown',
              onTap: () {
                setState(() {
                  breakdowns.add(breakdowns.length + 1);
                });

    
              },
            ),

            SizedBox(height: 20.h),
            PrimaryButton(
              borderRadius: 32.r,
              title: "Save & Continue",
              onTap: () {
                Navigator.pushNamed(context, RouteName.paymentBreakdownView);
              },
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildBreakdownCard() {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Color(0xFFF6F8FA),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FieldLabel(text: "Payment Type"),
          CommonInputField(hint: "Enter your payment type",color: Colors.white,),
          SizedBox(height: 15),
          FieldLabel(text: "Budget"),
          CommonInputField(hint: "Enter your budget",color: Colors.white,),

          SizedBox(height: 15),
          FieldLabel(text: "Due Date"),
          CommonInputField(hint: "Enter your due date",color: Colors.white,),
        ],
      ),
    );
  }
}
