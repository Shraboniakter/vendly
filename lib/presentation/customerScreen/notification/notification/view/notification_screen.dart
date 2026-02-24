import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../widgets/custom_back_button.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        centerTitle: true,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
        title: Text(
          "Notifications",
          style: getSemiBold600Style18(color: ColorManager.black700),
        ),
      ),
      body:SingleChildScrollView(
        scrollDirection:Axis.vertical,
        padding:EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment:CrossAxisAlignment.start,
          children: [
            Text(
              "New",
              style: getSemiBold600Style16(color: ColorManager.black700),
            ),
            SizedBox(height:10.h),
            ListView.separated(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount:5,
              separatorBuilder: (context, index) =>Divider(
                color: ColorManager.black50,
                thickness: 1.h,
                height: 16.h,
              ),
          itemBuilder: (context, index) {
            return  ListTile(
              contentPadding: EdgeInsets.zero,
              leading:Container(
                height:44.h,
                width:44.w,
                decoration:BoxDecoration(
                    shape:BoxShape.circle,
                    image:DecorationImage(image:AssetImage(ImageManager.image),fit:BoxFit.fill)
                ),
              ),
              title: Text(
                "Theresa Webb",
                style: getSemiBold600Style14(color: ColorManager.black700),
              ),
              subtitle: Text(
                "Your makeup appointment is confirmed!",
                style: getRegular400Style12(color: ColorManager.black300),
              ),
              trailing:Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height:8.h,
                    width:8.w,
                    decoration:BoxDecoration(
                        shape:BoxShape.circle,
                        color:ColorManager.black300
                    ),
                  ),
                  SizedBox(width:5.w),
                  Text(
                    "6:30 pm",
                    style: getRegular400Style10(color: ColorManager.black300),
                  ),
                ],
              ),
            );
          },
        ),
            SizedBox(height:32.h),
            Text(
              "Earlier",
              style: getSemiBold600Style16(color: ColorManager.black700),
            ),
            SizedBox(height:10.h),
            ListView.separated(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount:5,
              separatorBuilder: (context, index) =>Divider(
                color: ColorManager.black50,
                thickness: 1.h,
                height: 16.h,
              ),
              itemBuilder: (context, index) {
                return  ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading:Container(
                    height:44.h,
                    width:44.w,
                    decoration:BoxDecoration(
                        shape:BoxShape.circle,
                        image:DecorationImage(image:AssetImage(ImageManager.image),fit:BoxFit.fill)
                    ),
                  ),
                  title: Text(
                    "Theresa Webb",
                    style: getSemiBold600Style14(color: ColorManager.black700),
                  ),
                  subtitle: Text(
                    "Your makeup appointment is confirmed!",
                    style: getRegular400Style12(color: ColorManager.black300),
                  ),
                  trailing:Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        height:8.h,
                        width:8.w,
                        decoration:BoxDecoration(
                            shape:BoxShape.circle,
                            color:ColorManager.black300
                        ),
                      ),
                      SizedBox(width:5.w),
                      Text(
                        "Yesterday",
                        style: getRegular400Style10(color: ColorManager.black300),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
