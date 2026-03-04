import 'package:david_nlm_orderid/core/constansts/icon_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../widgets/custom_back_button.dart';
import '../../../../widgets/custom_text_field.dart';
import '../widgets/change_picture.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  //============== Gender selected ============
  int? selectedIndex;
  //============== gender title ===============
  List<String> genderTitle = ["Female", "Male"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context,onPressed: () {
            Navigator.pop(context);
          },),
        ),
        title: Text("Profile"),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.center,
              child: Stack(
                children: [
                  Container(
                    height: 118.h,
                    width: 118.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://i.pravatar.cc/150?u=a042581f4e29026704d',
                        ),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom:5.w,
                    right:4.w,
                    child: GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          backgroundColor: Colors.transparent,
                          isScrollControlled: true,
                          builder: (context) {
                            return Center(
                              child: ChangePicture(),
                            );
                          },
                        );
                      },
                      child: Container(
                        // height: 31.h,
                        // width: 31.w,
                        decoration: BoxDecoration(
                          color: ColorManager.purpleShade,
                          border: Border.all(
                            width: 3.w,
                            color: ColorManager.white,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: Padding(
                          padding:EdgeInsets.all(8.0),
                          child: SvgPicture.asset(
                            IconManager.add,
                            height: 14.h,
                            width: 14.w,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 18.h),
            Text(
              "First Name",
              style: getMedium500Style16(color: ColorManager.black700),
            ),
            SizedBox(height: 8.h),
            CustomFromField(filled: true, hintText: "Enter your first name"),
            SizedBox(height: 16.h),
            Text(
              "Last Name",
              style: getMedium500Style16(color: ColorManager.black700),
            ),
            SizedBox(height: 8.h),
            CustomFromField(filled: true, hintText: "Enter your last name"),
            SizedBox(height: 16.h),
            Text(
              "Email",
              style: getMedium500Style16(color: ColorManager.black700),
            ),
            SizedBox(height: 8.h),
            CustomFromField(filled: true, hintText: "Enter your email address"),
            SizedBox(height: 16.h),
            Text(
              "Phone",
              style: getMedium500Style16(color: ColorManager.black700),
            ),
            SizedBox(height: 8.h),
            CustomFromField(filled: true, hintText: "Enter your phone number"),
            SizedBox(height: 16.h),
            Text(
              "Date of Birth",
              style: getMedium500Style16(color: ColorManager.black700),
            ),
            SizedBox(height: 8.h),
            CustomFromField(
              filled: true,
              hintText: "Date of Birth",
              prefixIcon: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.w),
                child: SvgPicture.asset(
                  IconManager.calendar,
                  height: 24.h,
                  width: 24.w,
                  colorFilter: ColorFilter.mode(
                    ColorManager.black300,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              "Location",
              style: getMedium500Style16(color: ColorManager.black700),
            ),
            SizedBox(height: 8.h),
            CustomFromField(
              filled: true,
              hintText: "Location",
              prefixIcon: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.w),
                child: SvgPicture.asset(
                  IconManager.location,
                  height: 24.h,
                  width: 24.w,
                  colorFilter: ColorFilter.mode(
                    ColorManager.black300,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              "Gender",
              style: getMedium500Style16(color: ColorManager.black700),
            ),
            SizedBox(height: 8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(2, (index) {
                bool isSelected = selectedIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: Container(
                    height: 48.h,
                    width: 150.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24.r),
                      border: Border.all(
                        width: 1.w,
                        color: isSelected
                            ? ColorManager.purpleShade
                            : ColorManager.black300,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 12.w,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 24.h,
                            width: 24.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                width: 1.w,
                                color: isSelected
                                    ? ColorManager.purpleShade
                                    : ColorManager.black300,
                              ),
                              color: isSelected
                                  ? ColorManager.purpleShade
                                  : Colors.transparent,
                            ),
                            child: isSelected
                                ? Padding(
                                    padding: EdgeInsets.all(5.w),
                                    child: Icon(
                                      Icons.check,
                                      size: 14.sp,
                                      color: ColorManager.white,
                                    ),
                                  )
                                : SizedBox.shrink(),
                          ),
                          SizedBox(width: 16.w),
                          Text(
                            genderTitle[index],
                            style: getMedium500Style16(
                              color: isSelected
                                  ? ColorManager.black700
                                  : ColorManager.black200,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
