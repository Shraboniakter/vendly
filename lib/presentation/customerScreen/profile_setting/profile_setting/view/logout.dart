import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../../core/route/route_name.dart';

class Logout extends StatefulWidget {
  const Logout({super.key});

  @override
  State<Logout> createState() => _LogoutState();
}

class _LogoutState extends State<Logout> {
  //============== button selected ============
  int selectedIndex = 1;
  //============== button title ===============
  List<String> genderTitle = ["Cancel", "Yes, Log Out"];
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 264.h,
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(top: 5.w, left: 40.w, right: 40.w, bottom: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.clear, size: 20.sp),
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: Text(
                maxLines: 2,
                textAlign: TextAlign.center,
                "Are you sure you want to Logout?",
                style: getSemiBold600Style18(color: ColorManager.black700),
              ),
            ),
            SizedBox(height: 8.w),
            Text(
              "Thank you and see you again",
              style: getRegular400Style14(color: ColorManager.black300),
            ),
            SizedBox(height: 20.w),
            Row(
              children: List.generate(2, (index) {
                bool isSelected = selectedIndex == index;

                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                      if (index == 1) {
                        Navigator.pushNamed(context, RouteName.userSelection);
                      } else {
                        Navigator.pop(context);
                      }
                    },
                    child: Container(
                      alignment: Alignment.center,
                      margin: EdgeInsets.symmetric(horizontal: 6.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(99.r),
                        color: isSelected
                            ? ColorManager.purpleShade
                            : Colors.transparent,
                        border: Border.all(
                          width: 1.w,
                          color: ColorManager.purpleShade,
                        ),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: 12.h,
                        horizontal: 6.w,
                      ),
                      child: Text(
                        genderTitle[index],
                        textAlign: TextAlign.center,
                        style: getMedium500Style16(
                          color: isSelected
                              ? ColorManager.white
                              : ColorManager.black700,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
