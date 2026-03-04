<<<<<<< HEAD

=======
// ignore_for_file: deprecated_member_use

import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
>>>>>>> main
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/route/route_name.dart';
import '../../../../../widgets/primary_button.dart';

class CreateGroupScreen extends StatefulWidget {
  const CreateGroupScreen({super.key});

  @override
  State<CreateGroupScreen> createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends State<CreateGroupScreen> {
  final List<String> selectedVendors = [
    "Gourmet Bites Catering",
    "Corporate Gala",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,

        leading: Padding(
          padding: EdgeInsets.all(8.0.r),
          child: CircleAvatar(
            backgroundColor: const Color(0xFFF6F7F9),
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Text(
          "Create Group",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: 18.sp,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: EdgeInsets.all(8.0.r),
            child: CircleAvatar(
              backgroundColor: const Color(0xFFF6F7F9),
              child: IconButton(
                icon: const Icon(Icons.more_vert, color: Colors.black),
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20.h),

                  Row(
                    children: [
                      _buildImagePicker(),
                      SizedBox(width: 15.w),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "Group Name (Required)",
                            hintStyle: TextStyle(
                              color: Colors.grey,
                              fontSize: 16.sp,
                            ),
                            border: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.grey.shade300,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 30.h),

                  _buildSearchBar(),

                  SizedBox(height: 20.h),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: selectedVendors
                          .map((vendor) => _buildVendorChip(vendor))
                          .toList(),
                    ),
                  ),

                  SizedBox(height: 25.h),
                  Text(
                    "Vendors",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 15.h),

                  InkWell(
                    onTap: (){
                      Navigator.pushNamed(
                        context,
                        RouteName.groupScreen
                      );
                    },
                    child: _vendorListItem(
                      "Wedding Event",
                      "This is ayesha & rafi wedding",
                      true,
                    ),
                  ),
                  _vendorListItem("Corporate Event", "It’s annual conference", true),
                  _vendorListItem("Birthday Party", "Rayan’s 5th birthday party", true),
                  _vendorListItem(
                    "Cultural Event",
                    "Hey, It’s winter music night",
                    false,
                  ),
                  _vendorListItem("Sound Max", "DJ Services", false),
                ],
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.all(20.r),
            child: PrimaryButton(title: "Create Group", onTap: () {}),
          ),
        ],
      ),
    );
  }

  Widget _buildImagePicker() {
    return Container(
      width: 60.w,
      height: 60.w,
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7F9),
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFF7B61FF).withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Icon(
        Icons.add_photo_alternate_outlined,
        color: Colors.black54,
        size: 25.sp,
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7F9),
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: TextField(
        decoration: InputDecoration(
          icon: const Icon(Icons.search, color: Colors.grey),
          hintText: "Search Vendors",
          border: InputBorder.none,
          suffixIcon: Icon(Icons.tune, color: Colors.grey, size: 20.sp),
        ),
      ),
    );
  }

  Widget _buildVendorChip(String label) {
    return Container(
      margin: EdgeInsets.only(right: 10.w),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: const Color(0xFF7B61FF),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(color: Colors.white, fontSize: 12.sp),
          ),
          SizedBox(width: 5.w),
          Icon(Icons.close, color: Colors.white, size: 14.sp),
        ],
      ),
    );
  }

  Widget _vendorListItem(String name, String type, bool isSelected) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15.h),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 30.r,
                backgroundImage: AssetImage("assets/images/Ellipse 1.png"),
              ),
              SizedBox(width: 15.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      type,
                      style: TextStyle(fontSize: 13.sp, color: Colors.grey),
                    ),
                  ],
                ),
              ),

              Container(
                width: 24.w,
                height: 24.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? const Color(0xFF7B61FF)
                      : Colors.transparent,
                  border: Border.all(
                    color: isSelected
                        ? Colors.transparent
                        : Colors.grey.shade400,
                  ),
                ),
                child: isSelected
                    ? Icon(Icons.check, color: Colors.white, size: 16.sp)
                    : null,
              ),
            ],
          ),
          SizedBox(height: 10.h),
          const Divider(height: 1, color: Color(0xFFF6F7F9)),
        ],
      ),
    );
  }
}
