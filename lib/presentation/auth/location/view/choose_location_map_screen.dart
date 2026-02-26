// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constansts/color_manger.dart';
import '../../../../core/constansts/icon_manager.dart';
import '../../../../core/constansts/image_manager.dart';
import '../../../widgets/custom_back_button.dart';
import '../../../widgets/custom_text_field.dart';

class ChooseLocationMapScreen extends StatefulWidget {
  const ChooseLocationMapScreen({super.key});

  @override
  State<ChooseLocationMapScreen> createState() =>
      _ChooseLocationMapScreenState();
}

class _ChooseLocationMapScreenState extends State<ChooseLocationMapScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: CustomBackButton(context),
        title: Text("Choose Location", style: theme.textTheme.titleLarge),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert, color: theme.iconTheme.color),
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(ImageManager.map, fit: BoxFit.cover),
          ),
          Positioned(
            right: 20.w,
            bottom: MediaQuery.of(context).size.height * 0.42,
            child: GestureDetector(
              onTap: () {},
              child: Container(
                alignment: Alignment.center,
                height: 48.h,
                width: 48.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14.r),
                  color: theme.colorScheme.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Image(
                  image: AssetImage(ImageManager.currentLocation),
                  color: theme.colorScheme.secondary,
                  height: 24.h,
                  width: 24.w,
                ),
              ),
            ),
          ),
          _buildDraggableLocationSheet(theme),
        ],
      ),
    );
  }

  Widget _buildDraggableLocationSheet(ThemeData theme) {
    return DraggableScrollableSheet(
      initialChildSize: 0.4,
      minChildSize: 0.4,
      maxChildSize: 0.6,
      builder: (BuildContext context, ScrollController scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32.r)),
            boxShadow: [
              BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2),
            ],
          ),
          child: Column(
            children: [
              SizedBox(height: 12.h),
              Center(
                child: Container(
                  width: 40.w,
                  height: 5.h,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 20.h,
                  ),
                  children: [
                    CustomFromField(
                      filled: true,
                      hintText: "Search location..",
                      prefixIcon: Icon(
                        Icons.search,
                        size: 24.sp,
                        color: theme.colorScheme.secondary,
                      ),
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            height: 18.h,
                            width: 1.w,
                            color: theme.colorScheme.secondary,
                          ),
                          SizedBox(width: 8.w),
                          SvgPicture.asset(
                            IconManager.filter,
                            height: 18,
                            width: 18,
                            colorFilter: ColorFilter.mode(
                              theme.colorScheme.secondary,
                              BlendMode.srcIn,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Text("Popular Location", style: theme.textTheme.titleLarge),
                    SizedBox(height: 20.h),
                    ListView.separated(
                      itemCount: 12,
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      separatorBuilder: (context, index) => Padding(
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        child: Divider(
                          thickness: 1,
                          color: ColorManager.black50,
                        ),
                      ),
                      itemBuilder: (context, index) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                SvgPicture.asset(
                                  IconManager.location,
                                  height: 24,
                                  width: 24,
                                  colorFilter: ColorFilter.mode(
                                    theme.colorScheme.secondary,
                                    BlendMode.srcIn,
                                  ),
                                ),
                                SizedBox(width: 14.w),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Los Angeles",
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                    Text(
                                      "Popular Location",
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Text("3.21 KM", style: theme.textTheme.bodyMedium),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
