import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/constansts/icon_manager.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../../core/widgets/custom_back_button.dart';
import '../../../../../core/widgets/custom_text_field.dart';

class MessageChat extends StatefulWidget {
  const MessageChat({super.key});

  @override
  State<MessageChat> createState() => _MessageChatState();
}

class _MessageChatState extends State<MessageChat> {
  final TextEditingController chatController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:ColorManager.white,
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        centerTitle: true,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
        title: Text(
          "Wade Warren",
          style: getSemiBold600Style18(color: ColorManager.black700),
        ),
        actions: [
          PopupMenuButton<int>(
            itemBuilder: (context) => [
              PopupMenuItem<int>(
                value: 1,
                child: Row(
                  children: [
                    SvgPicture.asset(
                      IconManager.block,
                      height: 18.h,
                      width: 18.w,
                      colorFilter: const ColorFilter.mode(
                        ColorManager.purpleShade,
                        BlendMode.srcIn,
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      "Block",
                      style: getMedium500Style14(
                        color: ColorManager.purpleShade,
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuItem<int>(
                value: 2,
                child: Row(
                  children: [
                    SvgPicture.asset(
                      IconManager.alert,
                      height: 18.h,
                      width: 18.w,
                      colorFilter: const ColorFilter.mode(
                        Colors.black,
                        BlendMode.srcIn,
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      "Report",
                      style: getMedium500Style14(
                        color: ColorManager.black700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12.h),
        child: Column(
          children: [
            Center(
              child: Text(
                "Today",
                style: TextStyle(fontSize: 12.sp, color: Colors.grey),
              ),
            ),
            SizedBox(height: 15.h),
            // self msg
            selfMessageCard(
              msg:
              "Hello, I need an ambulance urgently! There's been an accident.",
              time: "10:58 AM",
            ),
            SizedBox(height: 20.h),
            // volunteer msg
            volunteerMsgCard(
              msg: "Can you tell me the location of the accident?",
              time: '"10:58 AM"',
            ),
            SizedBox(height: 20.h),

            // self msg
            selfMessageCard(
              msg:
              "It's on 5th Avenue near Balboa Park in San Diago, Califonia. Please come quickly!",
              time: '"11:40 AM"',
            ),
            SizedBox(height: 20.h),
            // volunteer msg
            volunteerMsgCard(
              msg:
              "UnderStood. We're dispatching an ambulance now. Can you stay on the line?",
              time: '"11:58 AM"',
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          top: 10.h,
          left: 20.w,
          right: 20.w,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20.h,
        ),
        child: customMessageInputField(),
      ),
    );
  }
  // custom message input field
  Widget customMessageInputField() {
    return SizedBox(
      height: 55.h,
      child: CustomFromField(
        controller: chatController,
        hintText: "Message",
        suffixIcon: Padding(
          padding: EdgeInsets.all(6.r),
          child: Container(
            decoration: const BoxDecoration(
              color:ColorManager.purpleShade,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () {},
              icon: Image.asset(
                IconManager.send,
                color: Colors.white,
                height: 16.h,
                width: 16.w,
              ),
            ),
          ),
        ),
        prefixIcon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.all(5.r),
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: Image.asset(
                    IconManager.attach,
                    color: ColorManager.purpleShade,
                    height: 20.h,
                    width: 20.w,
                  ),
                ),
              ),
            ),
            VerticalDivider(
              color: Colors.grey.shade300,
              thickness: 1,
              indent: 12,
              endIndent: 12,
            ),
          ],
        ),
      ),
    );
  }

  //  self message card

  Widget selfMessageCard({required String msg, required String time}) {
    return Align(
      alignment: Alignment.centerRight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width:186.w,
            decoration: BoxDecoration(
              color:ColorManager.purpleShade,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24.r),
                topRight: Radius.circular(24.r),
                bottomLeft: Radius.circular(24.r),
                bottomRight: Radius.circular(0),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(12.r),
              child: Text(msg, style: TextStyle(color: Colors.white)),
            ),
          ),
          SizedBox(height: 4.h),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(width: 4.w),
              Text(
                "10:58 AM",
                style: TextStyle(fontSize: 12.sp, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
  //  volunteer message card
  Widget volunteerMsgCard({required String msg, required String time}) {
    return Align(
      alignment: AlignmentGeometry.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            width:203,
            decoration: BoxDecoration(
              color: Color(0xFFF6F8FE),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24.r),
                topRight: Radius.circular(24.r),
                bottomLeft: Radius.circular(0),
                bottomRight: Radius.circular(24.r),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(msg, style: TextStyle(color: Colors.black)),
            ),
          ),
          SizedBox(height: 4.h),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(width: 4.w),
              Text(
                time,
                style: TextStyle(fontSize: 12.sp, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }

}
