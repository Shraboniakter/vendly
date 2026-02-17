import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:david_nlm_orderid/core/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constansts/color_manger.dart';
import '../../../../core/resource/style_manager.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:ColorManager.white,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SafeArea(
          child: Padding(
            padding:EdgeInsets.symmetric(vertical:12.w),
            child: Column(
              children: [
                ListTile(
                  leading: Image(
                    image: AssetImage(ImageManager.img),
                    height: 56.h,
                    width: 56.w,
                  ),
                  title:Text(
                    "Hello Nazanin!",
                    style: getSemiBold600Style20(
                      color: ColorManager.black700,
                    ),
                  ),
                  subtitle:Row(
                    children: [
                      Image(image:AssetImage(ImageManager.location),height:20.h,width:20.w,color:ColorManager.black300,),
                      SizedBox(width:4.w),
                      Text(
                        "New York, NY",
                        style: getRegular400Style14(
                          color: ColorManager.black300,
                        ),
                      ),
                    ],
                  ),
                  trailing:Image(image:AssetImage(ImageManager.notification),height:44.h,width:44.w,),
                ),
                SizedBox(height:12.h),
                Padding(
                  padding:EdgeInsets.symmetric(horizontal:20.w),
                  child: Column(
                    crossAxisAlignment:CrossAxisAlignment.start,
                    children: [
                      CustomFromField(
                        hintText:'Search service & locations',
                        prefixIcon:Icon(Icons.search,size:20.sp,color:ColorManager.black300,),
                        suffixIcon:Row(
                          mainAxisSize:MainAxisSize.min,
                          children: [
                            Image(image:AssetImage(ImageManager.preference),height:20.h,width:20.w,),
                            SizedBox(width:8.w),
                            Image(image:AssetImage(ImageManager.album),height:20.h,width:20.w,)
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
