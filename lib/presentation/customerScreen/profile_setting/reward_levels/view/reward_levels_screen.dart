import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../widgets/custom_back_button.dart';

class RewardLevelsScreen extends StatefulWidget {
  const RewardLevelsScreen({super.key});

  @override
  State<RewardLevelsScreen> createState() => _RewardLevelsScreenState();
}

class _RewardLevelsScreenState extends State<RewardLevelsScreen> {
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
          "Reward Levels",
          style: getSemiBold600Style18(color: ColorManager.black700),
        ),
      ),
      body:SingleChildScrollView(
        scrollDirection:Axis.vertical,
        padding:EdgeInsets.all(20.w),
        child: Column(
          children: [
            Container(
              decoration:BoxDecoration(
                borderRadius:BorderRadius.circular(16.r)
              ),
            )
          ],
        ),
      ),
    );
  }
}
