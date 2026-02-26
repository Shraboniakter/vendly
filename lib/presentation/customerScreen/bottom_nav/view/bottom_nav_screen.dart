// ignore_for_file: deprecated_member_use

import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../Home/home_screen/view/home_screen.dart';
import '../../booking/screen/view/booking_screen.dart';

import '../../message/message_scrreen/view/message_screen.dart';
import '../../profile_setting/profile_setting/view/profile_setting_screen.dart';
import '../viewmodel/bottom_nav_bar_viewmodel.dart';


class CustomerBottomNavScreen extends ConsumerStatefulWidget {
  const CustomerBottomNavScreen({super.key});

  @override
  ConsumerState<CustomerBottomNavScreen> createState() =>
      _CustomerBottomNavScreenState();
}

class _CustomerBottomNavScreenState
    extends ConsumerState<CustomerBottomNavScreen> {
  final List<Widget> _pageList = const [
    HomeScreen(),
    MessageScreen(),
    BookingScreen(),
    ProfileSettingScreen(),
  ];
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.read(customerNavBarProvider.notifier).onTabIndex(0);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = ref.watch(customerNavBarProvider);

    debugPrint("\n\n rebuilding \n\n");
    return Scaffold(
      body: _pageList[currentIndex],
      bottomNavigationBar: Container(
        // height:100.h,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal:20.w,vertical:12.w),
          child: SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: List.generate(_pageList.length, (index) {
                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      ref
                          .read(customerNavBarProvider.notifier)
                          .onTabIndex(index);
                    },
                    child: BottomNavItem(
                      title: _getTitle(index),
                      icon: _getIcon(index),
                      isSelected: currentIndex == index,
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }

  String _getTitle(int index) {
    switch (index) {
      case 0:
        return "Home";
      case 1:
        return "Message";
      case 2:
        return "Booking";
      case 3:
        return "More";
      default:
        return "";
    }
  }

  String _getIcon(int index) {
    switch (index) {
      case 0:
        return ImageManager.home;
      case 1:
        return ImageManager.message;
      case 2:
        return ImageManager.booking;
      case 3:
        return ImageManager.more;
      default:
        return "";
    }
  }
}

class BottomNavItem extends StatelessWidget {
  final String title;
  final String icon;
  final bool isSelected;

  const BottomNavItem({
    super.key,
    required this.title,
    required this.icon,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    //final selectedColor = const Color(0xff2490A9); // Active color
    final unselectedColor = const Color(0xff777980); // Inactive color
    final activeIconColor = const Color(0xffFFFFFF); // Inactive color
    final containerColor = const Color(0xff8E5EF3); // Inactive color
    final black = const Color(0xff000000); // Inactive color

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          // height:40.h,
          // width:40.w,
          decoration:BoxDecoration(
            shape:BoxShape.circle,
            color:isSelected?containerColor:Colors.transparent
          ),
          child: Padding(
            padding:EdgeInsets.all(8.w),
            child: SvgPicture.asset(
              icon,
              width:24.w,
              height:24.h,
              color: isSelected ? activeIconColor : unselectedColor,
            ),
          ),
        ),
        SizedBox(height:10.h),
        Text(
          title,
          style: TextStyle(
            fontSize: 12.sp,
            color: isSelected ? black : unselectedColor,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
