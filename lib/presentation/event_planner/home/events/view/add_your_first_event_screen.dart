import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constansts/color_manger.dart';
import '../../../../widgets/custom_back_button.dart';
import '../../../bottom_nav/viewModel/event_bottom_nav_viewModel.dart';

class AddYourFirstEvent extends ConsumerWidget {
  const AddYourFirstEvent({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(
        title: Text("Events"),
        backgroundColor: ColorManager.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Event",style: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.w500),),
            // Light gray background container
            SizedBox(height: 12.h,),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F5), // Light gray/blue tint
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Icon (Calendar with a slash)
                  const Icon(
                    Icons.event_busy_rounded,
                    size: 80,
                    color: Color(0xFF8B66FF), // Purple color
                  ),
                  const SizedBox(height: 16),
                  // Title Text
                  const Text(
                    'Events Not Found',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Outlined Button
                  OutlinedButton(
                    onPressed: () {
                      ref
                          .read(eventNavBarProvider.notifier)
                          .onTabIndex(4);
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF8B66FF), width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    child: const Text(
                      'Add your first event',
                      style: TextStyle(
                        color: Color(0xFF8B66FF),
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      // Floating Action Button (FAB)
      floatingActionButton: FloatingActionButton(
        onPressed: () {

        },
        backgroundColor: const Color(0xFF8B66FF),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
        ),
        child: const Icon(Icons.add, color: Colors.white, size: 35),
      ),
    );
  }
}
