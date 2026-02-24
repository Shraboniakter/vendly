import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../widgets/custom_back_button.dart';

class ProfileNotification extends StatefulWidget {
  const ProfileNotification({super.key});

  @override
  State<ProfileNotification> createState() => _ProfileNotificationState();
}

class _ProfileNotificationState extends State<ProfileNotification> {
  List<bool> switchValue = [true, false, true, false, true, false];
  List<String>title=["Activate In-App sound?","Keep device screen on","Receive request when using other Apps?",
  "Invoice and Payment","Email","SMS"];
  List<String>subtitle=["You will hear in app notifications sound","Your device will not go into sleep mode while using this app","You wil receive requests when using other apps",
  "Information about your payment","Alerts for the most important stories","Get info newest promotion"];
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
                  title: Text(
                    title[index],
                    textAlign:TextAlign.start,
                    style: getSemiBold600Style16(color: ColorManager.black700),
                  ),
                  subtitle: Text(
                    subtitle[index],
                    textAlign:TextAlign.start,
                    style: getRegular400Style12(color: ColorManager.black300),
                  ),
                  trailing:Transform.scale(
                    scale: 0.8,
                    child: Switch(
                      value: switchValue[index],
                      onChanged: (value) {
                        setState(() {
                          switchValue[index] = value;
                        });
                      },
                      activeColor: ColorManager.white,
                      activeTrackColor: ColorManager.purpleShade,
                      inactiveThumbColor: ColorManager.black300,
                      inactiveTrackColor: ColorManager.black100,
                    ),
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
