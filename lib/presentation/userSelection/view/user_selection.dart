import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constansts/color_manger.dart';
import '../../../../core/route/route_name.dart';
import '../../../../core/resource/style_manager.dart';
import '../../widgets/primary_button.dart';
import '../viewmodel/user_selection_viewmodel.dart';

class UserSelection extends ConsumerStatefulWidget {
  const UserSelection({super.key});

  @override
  ConsumerState<UserSelection> createState() => _UserSelectionState();
}

class _UserSelectionState extends ConsumerState<UserSelection> {
  List<String> selectionName = ["Customer", "Vendor", "Event Planner"];

  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(userSelection);

    return Scaffold(
      backgroundColor: ColorManager.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 28.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "To Get Started, Please Select Your Role",
                style: getSemiBold600Style28(color: ColorManager.black700),
              ),
              SizedBox(height: 28.h),
              Text(
                "I am a",
                style: getMedium500Style16(color: ColorManager.black700),
              ),
              SizedBox(height: 6.h),

              Expanded(
                child: ListView.builder(
                  itemCount: selectionName.length,
                  itemBuilder: (context, index) {
                    final isSelected = selectedIndex == index;

                    return GestureDetector(
                      onTap: () {
                        ref.read(userSelection.notifier).state = index;
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 6.h),
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 12.h),
                        decoration: BoxDecoration(
                          color: ColorManager.normal25,
                          borderRadius: BorderRadius.circular(24.r),
                          border: Border.all(
                            color: isSelected
                                ? ColorManager.purpleShade
                                : Colors.transparent,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: 24.h,
                              width: 24.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isSelected
                                    ? ColorManager.purpleShade
                                    : Colors.transparent,
                                border: Border.all(
                                  color: ColorManager.black300,
                                ),
                              ),
                              child: isSelected
                                  ? const Icon(Icons.check,
                                  size: 16, color: Colors.white)
                                  : null,
                            ),
                            SizedBox(width: 10.w),
                            Text(
                              selectionName[index],
                              style: getMedium500Style16(
                                color: isSelected
                                    ? ColorManager.black700
                                    : ColorManager.black300,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              PrimaryButton(
                title: "Continue",
                onTap: () {
                  if (selectedIndex == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please select a role first"),
                      ),
                    );
                    return;
                  }

                  final routes = [
                    RouteName.chooseLocationScreen,
                    RouteName.chooseLocationScreen,
                   // RouteName.eventBottomNavScreen,
                  ];

                  Navigator.pushNamed(context, routes[selectedIndex]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}