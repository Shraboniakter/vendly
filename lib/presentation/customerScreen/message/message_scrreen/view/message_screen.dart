import 'package:david_nlm_orderid/core/constansts/color_manger.dart';
import 'package:david_nlm_orderid/core/constansts/icon_manager.dart';
import 'package:david_nlm_orderid/core/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../../core/route/route_name.dart';
import '../../../../../core/widgets/custom_back_button.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        centerTitle: true,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
        title: Text(
          "Message",
          style: getSemiBold600Style18(color: ColorManager.black700),
        ),
        actions: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ColorManager.gray,
            ),
            child: Padding(
              padding: EdgeInsets.all(12.w),
              child: Icon(Icons.more_vert_sharp, size: 20.sp),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.symmetric(vertical: 28.w, horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomFromField(
              filled: true,
              prefixIcon: Icon(
                Icons.search,
                size: 20.sp,
                color: ColorManager.black200,
              ),
              suffixIcon: Padding(
                padding: EdgeInsets.all(16.w),
                child: SvgPicture.asset(
                  IconManager.preference,
                  height: 20.h,
                  width: 20.w,
                ),
              ),
              hintText: "Search...",
            ),
            SizedBox(height: 28.h),
            ListView.builder(
              itemCount: 6,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, RouteName.messageChat);
                  },
                  child: Padding(
                    padding:EdgeInsets.symmetric(vertical:10.w),
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Container(
                        height: 56.h,
                        width: 56.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: NetworkImage(
                              "https://i.pravatar.cc/150?u=a042581f4e29026704d",
                            ),
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      title: Text(
                        "Wade Warren",
                        style: getSemiBold600Style16(
                          color: ColorManager.black700,
                        ),
                      ),
                      subtitle: Text(
                        "Hello, what can I do for you to",
                        style: getRegular400Style14(
                          color: ColorManager.grayscale,
                        ),
                      ),
                      trailing: Column(
                        children: [
                          Text(
                            "10:20",
                            style: getMedium500Style12(
                              color: ColorManager.grayscale,
                            ),
                          ),
                          SizedBox(height: 13.h),
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: ColorManager.purpleShade,
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(4.w),
                              child: Text(
                                "2",
                                style: getMedium500Style10(
                                  color: ColorManager.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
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
