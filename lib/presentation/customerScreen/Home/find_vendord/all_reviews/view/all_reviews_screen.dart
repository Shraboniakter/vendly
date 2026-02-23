import 'package:david_nlm_orderid/core/constansts/icon_manager.dart';
import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../../core/constansts/color_manger.dart';
import '../../../../../../core/resource/style_manager.dart';
import '../../../../../widgets/custom_back_button.dart';
import '../../../../../widgets/custom_text_field2.dart';

class AllReviewsScreen extends StatefulWidget {
  const AllReviewsScreen({super.key});

  @override
  State<AllReviewsScreen> createState() => _AllReviewsScreenState();
}

class _AllReviewsScreenState extends State<AllReviewsScreen> {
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
          "All Reviews",
          style: getSemiBold600Style18(color: ColorManager.black700),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: ColorManager.gray,
              ),
              child: Padding(
                padding: EdgeInsets.all(24.w),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "4.6",
                          style: getSemiBold600Style32(
                            color: ColorManager.black700,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Row(
                          children: List.generate(
                            5,
                            (index) => Padding(
                              padding: EdgeInsets.only(right: 4.w),
                              child: SvgPicture.asset(
                                IconManager.star,
                                height: 18.h,
                                width: 18.w,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          "Based on 124 reviews",
                          style: getRegular400Style12(
                            color: ColorManager.black300,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 24.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: List.generate(5, (index) {
                          int rating = 5 - index;
                          List<double> percentages = [0.8, 0.6, 0.3, 0.1, 0.05];
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 2.h),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 20.w,
                                  child: Text(
                                    rating.toString(),
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: ColorManager.black700,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8.r),
                                    child: LinearProgressIndicator(
                                      value: percentages[index],
                                      minHeight: 6.h,
                                      backgroundColor: Colors.grey.shade300,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        ColorManager.purpleShade,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 32.h),
            CustomFromField2(
              hintText: "Write your review...",
              suffixIconConstraints: BoxConstraints(
                minHeight: 48.h,
                minWidth: 48.w,
              ),
              suffixIcon: Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: Container(
                  height: 40.h,
                  width: 40.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: ColorManager.purpleShade,
                  ),
                  child: Center(
                    child: Image.asset(
                      IconManager.send,
                      height:20.h,
                      width:20.w,
                      color: ColorManager.white,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 32.h),
            ListView.builder(
              shrinkWrap:true,
              physics:NeverScrollableScrollPhysics(),
              itemCount:8,
                itemBuilder:(context,index){
              return  Container(
                decoration:BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: ColorManager.gray,
                      width: 1,
                    ),
                    bottom: BorderSide(
                      color: ColorManager.gray,
                      width: 1,
                    ),
                  ),
                ),
                child:Padding(
                  padding:EdgeInsets.symmetric(vertical:16.w),
                  child: Column(
                    crossAxisAlignment:CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "4.0",
                            style: getRegular400Style14(
                              color: ColorManager.black300,
                            ),
                          ),
                          SizedBox(width:4.w),
                          Row(
                            children: List.generate(5, (index) => Padding(
                              padding: EdgeInsets.only(right: 4.w),
                              child: SvgPicture.asset(
                                IconManager.star,
                                height:12.h,
                                width:12.w,
                              ),
                            ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height:8.h),
                      Row(
                        children: [
                          SvgPicture.asset(IconManager.calendar,height:14.h,width:14.w,),
                          SizedBox(width:5.w),
                          Text(
                            "27 Nov, 2025",
                            style: getRegular400Style14(
                              color: ColorManager.black300,
                            ),
                          ),
                          SizedBox(width:15.w),
                          SvgPicture.asset(IconManager.location1,height:14.h,width:14.w,),
                          SizedBox(width:5.w),
                          Text(
                            "USA",
                            style: getRegular400Style14(
                              color: ColorManager.black300,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height:16.h),
                      Text(
                        textAlign:TextAlign.start,
                        "Professional, punctual, and extremely talented. My bridal makeup was exactly how I imagined it. The makeup was subtle yet glamorous. Everyone kept asking who did my makeup!",
                        style: getRegular400Style14(
                          color: ColorManager.black300,
                        ),
                      ),
                      SizedBox(height:16.h),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading:Container(
                          height:44.h,
                          width:44.w,
                          decoration:BoxDecoration(
                              shape:BoxShape.circle,
                              image:DecorationImage(image:AssetImage(ImageManager.image),fit:BoxFit.fill)
                          ),
                        ),
                        title:Text(
                          textAlign:TextAlign.start,
                          "Theresa Lisa",
                          style: getSemiBold600Style14(
                            color: ColorManager.black700,
                          ),
                        ),
                        subtitle:Text(
                          textAlign:TextAlign.start,
                          "@savannah",
                          style: getRegular400Style14(
                            color: ColorManager.black300,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              );
            }),
            SizedBox(height:20.h),
            GestureDetector(
                onTap:(){},
                child: Row(
                  mainAxisAlignment:MainAxisAlignment.center,
                  children: [
                    Text(
                      "All Reviews (121)",
                      style: getSemiBold600Style18(color: ColorManager.black700),
                    ),
                    SizedBox(width:5.w),
                    Icon(Icons.keyboard_arrow_down_rounded,size:20.sp,)
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
