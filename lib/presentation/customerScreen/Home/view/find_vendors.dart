import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constansts/color_manger.dart';
import '../../../../core/constansts/image_manager.dart';
import '../../../../core/resource/style_manager.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

class FindVendors extends StatefulWidget {
  const FindVendors({super.key});

  @override
  State<FindVendors> createState() => _FindVendorsState();
}

class _FindVendorsState extends State<FindVendors> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        centerTitle:true,
        leading:  SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
        title:Text(
          "Find Vendors",
          style: getSemiBold600Style18(
            color: ColorManager.black700,
          ),
        ),
      ),
      body:SingleChildScrollView(
        scrollDirection:Axis.vertical,
        padding:EdgeInsets.symmetric(vertical:20.w,horizontal:20.w),
        child: Column(
          children: [
            CustomFromField(
              hintText: 'Search service & locations',
              prefixIcon: Icon(
                Icons.search,
                size: 20.sp,
                color: ColorManager.black300,
              ),
              suffixIcon: Padding(
                padding: EdgeInsets.only(right:12.w),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap:(){},
                      child: Image(
                        image: AssetImage(ImageManager.preference),
                        height: 20.h,
                        width: 20.w,
                      ),
                    ),
                    SizedBox(width:12.w),
                    GestureDetector(
                      onTap:(){},
                      child: Image(
                        image: AssetImage(ImageManager.album),
                        height: 20.h,
                        width: 20.w,
                      ),
                    ),
                  ],
                ),
              ),
              suffixIconConstraints: BoxConstraints(
                minWidth:65.w,
              ),
            ),
            SizedBox(
              height:650.h,
              child: GridView.builder(
               shrinkWrap: true,
                physics:NeverScrollableScrollPhysics(),
                itemCount:10,
                gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount:2,
                  crossAxisSpacing:10.w,
                  mainAxisSpacing:10.h,
                  childAspectRatio:2,
                ),
                itemBuilder: (context, index) {
                  return Container(
                    decoration:BoxDecoration(
                      color:Colors.amberAccent
                    ),
                    child:Padding(
                      padding:EdgeInsets.symmetric(horizontal:20.w,vertical:12.w),
                      child: Row(
                        children: [
                          Image(image:AssetImage(ImageManager.img1),height:18.h,width:18.w,),
                          SizedBox(width:6.w),
                          Text(
                            "Photographer",
                            style: getMedium500Style12(
                              color: ColorManager.black700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

          ],
        ),
      ),
    );
  }
}
