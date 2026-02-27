import 'package:david_nlm_orderid/core/constansts/icon_manager.dart';
import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:david_nlm_orderid/presentation/customerScreen/bottom_nav/viewmodel/bottom_nav_bar_viewmodel.dart'
    show customerNavBarProvider;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../../core/route/route_name.dart';
import '../../../../widgets/custom_back_button.dart';
import 'logout.dart';

class ProfileSettingScreen extends ConsumerStatefulWidget {
  const ProfileSettingScreen({super.key});

  @override
  ConsumerState<ProfileSettingScreen> createState() =>
      _ProfileSettingScreenState();
}

class _ProfileSettingScreenState extends ConsumerState<ProfileSettingScreen> {
  //===DarkMode
  bool isDarkMode = true;

  //=====Personal Info
  List<String> personalInfoTitle = [
    "Profile",
    "Payments & Payouts",
    "Refer and earn",
    "FAQs",
  ];
  List<String> personalInfoImage = [
    IconManager.user,
    IconManager.wallet,
    IconManager.refer,
    IconManager.userQuestion,
  ];
  //====Manage Requests
  List<String> manageRequestsTitle = ["Notifications", "Add-Ons"];
  List<String> manageRequestsImage = [
    IconManager.notification,
    IconManager.addOns,
  ];
  //======Security
  List<String> securityTitle = [
    "Change Password",
    "Forgot Password",
    "Security",
  ];
  List<String> securityImage = [
    IconManager.lock,
    IconManager.unlock,
    IconManager.security,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(
            context,
            onPressed: () {
              ref.read(customerNavBarProvider.notifier).onTabIndex(0);
            },
          ),
        ),
        title: Text("Settings"),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 23.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Container(
                height: 56.h,
                width: 56.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage(ImageManager.image),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              title: Text(
                "Hello Nazanin!",
                style: getSemiBold600Style20(color: ColorManager.black700),
              ),
              subtitle: Row(
                children: [
                  SvgPicture.asset(
                    IconManager.location,
                    height: 20.h,
                    width: 20.w,
                    colorFilter: ColorFilter.mode(
                      ColorManager.black300,
                      BlendMode.srcIn,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    "New York, NY",
                    style: getRegular400Style14(color: ColorManager.black300),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32.h),
            //======Personal Info
            Text(
              "Personal Info",
              style: getBold700Style12(color: ColorManager.black300),
            ),
            SizedBox(height: 16.h),
            ListView.builder(
              itemCount: personalInfoImage.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    index == 0
                        ? Navigator.pushNamed(context, RouteName.profileScreen)
                        : index == 1
                        ? Navigator.pushNamed(
                            context,
                            RouteName.paymentsPayoutScreen,
                          )
                        : index == 2
                        ? Navigator.pushNamed(
                            context,
                            RouteName.additionalChargesScreen,
                          )
                        : SizedBox.shrink();
                    index == 3
                        ? Navigator.pushNamed(context, RouteName.helpSupport)
                        : SizedBox.shrink();
                  },
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: SvgPicture.asset(
                      personalInfoImage[index],
                      height: 24.h,
                      width: 24.w,
                    ),
                    title: Text(
                      personalInfoTitle[index],
                      style: getMedium500Style16(color: ColorManager.black400),
                    ),
                    trailing: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 20.sp,
                        color: ColorManager.black300,
                      ),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 32.h),
            //====Manage Requests
            Text(
              "Manage Requests",
              style: getBold700Style12(color: ColorManager.black300),
            ),
            SizedBox(height: 16.h),
            ListView.builder(
              itemCount: manageRequestsImage.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    index == 0
                        ? Navigator.pushNamed(
                            context,
                            RouteName.profileNotification,
                          )
                        : SizedBox.shrink();
                    index == 1
                        ? Navigator.pushNamed(
                            context,
                            RouteName.rewardLevelsScreen,
                          )
                        : SizedBox.shrink();
                  },
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: SvgPicture.asset(
                      manageRequestsImage[index],
                      height: 24.h,
                      width: 24.w,
                    ),
                    title: Text(
                      manageRequestsTitle[index],
                      style: getMedium500Style16(color: ColorManager.black400),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 20.sp,
                      color: ColorManager.black300,
                    ),
                  ),
                );
              },
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: SvgPicture.asset(
                IconManager.darkMode,
                height: 24.h,
                width: 24.w,
              ),
              title: Text(
                "Dark Mode",
                style: getMedium500Style16(color: ColorManager.black400),
              ),
              trailing: Transform.scale(
                scale: 0.8,
                child: Switch(
                  value: isDarkMode,
                  onChanged: (value) {
                    setState(() {
                      isDarkMode = value;
                    });
                  },
                  activeThumbColor: ColorManager.white,
                  activeTrackColor: ColorManager.purpleShade,
                  inactiveThumbColor: ColorManager.black300,
                  inactiveTrackColor: ColorManager.black100,
                ),
              ),
            ),
            SizedBox(height: 32.h),
            //====Security
            Text(
              "Security",
              style: getBold700Style12(color: ColorManager.black300),
            ),
            SizedBox(height: 16.h),
            ListView.builder(
              itemCount: securityImage.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    index == 0
                        ? Navigator.pushNamed(
                            context,
                            RouteName.changePasswordScreen,
                          )
                        : index == 1
                        ? Navigator.pushNamed(
                            context,
                            RouteName.profileForgotPasswordScreen,
                          )
                        : SizedBox.shrink();
                  },
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: SvgPicture.asset(
                      securityImage[index],
                      height: 24.h,
                      width: 24.w,
                    ),
                    title: Text(
                      securityTitle[index],
                      style: getMedium500Style16(color: ColorManager.black400),
                    ),
                    trailing: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 20.sp,
                        color: ColorManager.black300,
                      ),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 32.h),
            //=== logout
            Text(
              "About",
              style: getBold700Style12(color: ColorManager.black300),
            ),
            SizedBox(height: 16.h),
            GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  backgroundColor: Colors.transparent,
                  isScrollControlled: true,
                  builder: (context) {
                    return const Logout();
                  },
                );
              },
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: SvgPicture.asset(
                  IconManager.logout,
                  height: 24.h,
                  width: 24.w,
                ),
                title: Text(
                  "Logout",
                  style: getMedium500Style16(color: ColorManager.black400),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
