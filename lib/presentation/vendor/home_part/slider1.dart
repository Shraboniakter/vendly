// ignore_for_file: deprecated_member_use

import 'package:david_nlm_orderid/core/route/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/primary_button.dart';

class Slider1Screen extends StatefulWidget {
  const Slider1Screen({super.key});

  @override
  State<Slider1Screen> createState() => _Slider1ScreenState();
}

class _Slider1ScreenState extends State<Slider1Screen> {
  Map<String, bool> categories = {
    "Beauty": false,
    "Creative & Media Services": false,
    "Event Services": false,
    "Rentals": false,
    "Food & Bev": false,
    "Venue": false,
    "Others": false,
  };

  Map<String, bool> beautySubCategories = {
    "Hair Stylist": true,
    "Nail Technician": false,
    "Makeup Artist": false,
    "Lash Technician": false,
    "Esthetician / Skin Care": false,
    "Permanent Cosmetics": false,
  };

  void _showSubCategoryDialog(String parentCategory) {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSubState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Subcategory Of $parentCategory",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                    const Divider(),
                    Flexible(
                      child: ListView(
                        shrinkWrap: true,
                        children: beautySubCategories.keys.map((String key) {
                          return CheckboxListTile(
                            title: Text(key, style: TextStyle(fontSize: 14.sp)),
                            value: beautySubCategories[key],
                            activeColor: Colors.deepPurpleAccent,
                            onChanged: (bool? value) {
                              setSubState(
                                () => beautySubCategories[key] = value!,
                              );
                              setState(() {});
                            },
                            controlAffinity: ListTileControlAffinity.leading,
                            contentPadding: EdgeInsets.zero,
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showCategoryDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Category",
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                    const Divider(),
                    Flexible(
                      child: ListView(
                        shrinkWrap: true,
                        children: categories.keys.map((String key) {
                          return CheckboxListTile(
                            title: Row(
                              children: [
                                Text(key, style: TextStyle(fontSize: 14.sp)),
                                SizedBox(width: 5.w),

                                GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);
                                    _showSubCategoryDialog(key);
                                  },
                                  child: Icon(
                                    Icons.info_outline,
                                    size: 16.sp,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            value: categories[key],
                            activeColor: Colors.deepPurpleAccent,
                            onChanged: (bool? value) {
                              setDialogState(() => categories[key] = value!);
                              setState(() {});
                            },
                            controlAffinity: ListTileControlAffinity.leading,
                            contentPadding: EdgeInsets.zero,
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                minimumSize: Size(double.infinity, 50.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/gellery.png', height: 20.h),
                  SizedBox(width: 8.w),
                  const Text(
                    "Add Business Cover Image",
                    style: TextStyle(color: Colors.black87),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),

            _label("Business Name"),
            _textField("Enter your business name", Icons.storefront),

            _label("Descriptions"),
            _textField(
              "Enter text here...",
              null,
              isLong: true,
              iconPath: 'assets/icons/editBar.png',
            ),

            _label("Note"),
            _textField(
              "Enter text here...",
              null,
              isNote: true,
              iconPath: 'assets/icons/editBar.png',
            ),

            _label("Category"),
            GestureDetector(
              onTap: _showCategoryDialog,
              child: Container(
                margin: EdgeInsets.only(top: 8.h),
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 15.h),
                decoration: BoxDecoration(
                  color: Colors.blueGrey.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    Icon(Icons.grid_view, size: 20.sp, color: Colors.grey),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Text(
                        categories.values.contains(true)
                            ? categories.entries
                                  .where((e) => e.value)
                                  .map((e) => e.key)
                                  .join(", ")
                            : "Select Category",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.black87),
                      ),
                    ),
                    const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                  ],
                ),
              ),
            ),
            _label("Subcategory"),
            GestureDetector(
              onTap: _showCategoryDialog,
              child: Container(
                margin: EdgeInsets.only(top: 8.h),
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 15.h),
                decoration: BoxDecoration(
                  color: Colors.blueGrey.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    Icon(Icons.grid_view, size: 20.sp, color: Colors.grey),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Text(
                        categories.values.contains(true)
                            ? categories.entries
                                  .where((e) => e.value)
                                  .map((e) => e.key)
                                  .join(", ")
                            : "Select",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.black87),
                      ),
                    ),
                    const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                  ],
                ),
              ),
            ),
            _label("Operated Services "),
            GestureDetector(
              onTap: _showCategoryDialog,
              child: Container(
                margin: EdgeInsets.only(top: 8.h),
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 15.h),
                decoration: BoxDecoration(
                  color: Colors.blueGrey.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    Icon(Icons.grid_view, size: 20.sp, color: Colors.grey),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Text(
                        categories.values.contains(true)
                            ? categories.entries
                                  .where((e) => e.value)
                                  .map((e) => e.key)
                                  .join(", ")
                            : "Home, Location, Mobile",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.black87),
                      ),
                    ),
                    const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                  ],
                ),
              ),
            ),
            _label("Specialties"),
            GestureDetector(
              onTap: _showCategoryDialog,
              child: Container(
                margin: EdgeInsets.only(top: 8.h),
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 15.h),
                decoration: BoxDecoration(
                  color: Colors.blueGrey.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    Icon(Icons.grid_view, size: 20.sp, color: Colors.grey),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Text(
                        categories.values.contains(true)
                            ? categories.entries
                                  .where((e) => e.value)
                                  .map((e) => e.key)
                                  .join(", ")
                            : "Select Specialist",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.black87),
                      ),
                    ),
                    const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                  ],
                ),
              ),
            ),
            _label("Service Area"),
            _textField("Enter your address", Icons.location_on_outlined),

            _label("Portfolio"),
            Container(
              margin: EdgeInsets.only(top: 8.h),
              width: double.infinity,
              height: 120.h,
              decoration: BoxDecoration(
                color: Colors.blueGrey.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.add_photo_alternate_outlined,
                    size: 35,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 8.h),
                  const Text(
                    "Upload your portfolio image/video",
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),

            PrimaryButton(
              title: 'Next',
              onTap: () {
                Navigator.pushNamed(context, RouteName.slider2Screen);
              },
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: EdgeInsets.only(top: 16.h, bottom: 8.h),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }

  Widget _textField(
    String hint,
    IconData? icon, {
    bool isLong = false,
    bool isNote = false,
    String? iconPath,
  }) {
    return TextFormField(
      maxLines: isLong ? 4 : (isNote ? 3 : 1),
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: iconPath != null
            ? Padding(
                padding: EdgeInsets.only(bottom: isLong ? 60.h : 40.h),
                child: Image.asset(iconPath, height: 20.h),
              )
            : Icon(icon, size: 20.sp),
        filled: true,
        fillColor: Colors.blueGrey.withOpacity(0.05),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
