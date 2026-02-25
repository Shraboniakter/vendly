import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../widgets/custom_back_button.dart';

class HelpSupport extends StatefulWidget {
  const HelpSupport({super.key});

  @override
  State<HelpSupport> createState() => _HelpSupportState();
}

class _HelpSupportState extends State<HelpSupport> {
  List<String>title=[
    "How do I book a service with your business?",
    "Do you offer customized packages?",
    "Can I see your previous work?",
    "What products or equipment do you use?",
    "What happens if I need to reschedule?",
    "Do you provide on-location services?"
  ];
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
          "Help & Support",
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
              itemCount: title.length,
              separatorBuilder: (context, index) => Divider(
                color: ColorManager.black50,
                thickness: 1.h,
                height: 16.h,
              ),
              itemBuilder: (context, index) {
                return Theme(
                  data: Theme.of(context).copyWith(
                    dividerColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                  ),
                  child: ExpansionTile(
                      backgroundColor: Colors.transparent,
                      collapsedBackgroundColor: Colors.transparent,
                    tilePadding: EdgeInsets.symmetric(horizontal: 0),
                    title: Text(
                      title[index],
                      style: getSemiBold600Style14(color: ColorManager.black700),
                    ),
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        child: Text(
                          textAlign:TextAlign.start,
                          "Of course. Our portfolio showcases real projects and client experiences. You can explore our work directly on our profile to get a clear idea of our style, quality, and expertise.",
                          style: getRegular400Style14(color: ColorManager.black300),
                        ),
                      )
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
