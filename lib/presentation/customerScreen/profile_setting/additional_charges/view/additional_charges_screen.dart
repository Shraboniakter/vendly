import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/constansts/icon_manager.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../../core/route/route_name.dart';
import '../../../../widgets/custom_back_button.dart';

class AdditionalChargesScreen extends StatefulWidget {
  const AdditionalChargesScreen({super.key});

  @override
  State<AdditionalChargesScreen> createState() => _AdditionalChargesScreenState();
}

class _AdditionalChargesScreenState extends State<AdditionalChargesScreen> {
  List<String>title=["Assistant Fee","Additional Hour","Rush Service","Decor Setup"];
  List<String>subtitle=["Added assistant for service","2 extra hour for appointment","Venue fee for extra time","20 wedding centerpieces"];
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
          "Additional Charges",
          style: getSemiBold600Style18(color: ColorManager.black700),
        ),
      ),
      body:SingleChildScrollView(
        scrollDirection:Axis.vertical,
        padding:EdgeInsets.all(20.w),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(width: 1.w, color: ColorManager.black50),
                color: ColorManager.white,
              ),
              child: Padding(
                padding: EdgeInsets.all(8.w),
                child: Row(
                  children: [
                    Container(
                      height: 100.h,
                      width: 100.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        image: DecorationImage(
                          image: NetworkImage(
                            "https://i.pravatar.cc/150?u=a042581f4e29026704d",
                          ),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Elegant Event Spaces",
                          style: getBold700Style16(
                            color: ColorManager.black700,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          "Engagement Party",
                          style: getMedium500Style12(
                            color: ColorManager.black700,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Row(
                          children: [
                            SvgPicture.asset(
                              IconManager.star,
                              height: 20.h,
                              width: 20.w,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              "4.5",
                              style: getMedium500Style12(
                                color: ColorManager.black300,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Container(
                              height: 14.h,
                              width: 1.w,
                              color: ColorManager.black100,
                            ),
                            SizedBox(width: 8.w),
                            GestureDetector(
                              onTap:(){
                                Navigator.pushNamed(context, RouteName.allReviewsScreen);
                              },
                              child: Text(
                                "(124 Reviews)",
                                style: getRegular400Style12(color: ColorManager.black300),
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height:20.h),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(width: 1.w, color: ColorManager.black50),
                color: ColorManager.white,
              ),
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child:Column(
                  crossAxisAlignment:CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Additional Charges",
                      style: getSemiBold600Style18(color: ColorManager.black700),
                    ),
                    SizedBox(height:12.h),
                    Container(height:1.h,width:double.maxFinite,color:ColorManager.black50,),
                    SizedBox(height:12.h),
                    ListView.separated(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount:title.length,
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
                            style: getRegular400Style14(color: ColorManager.black300),
                          ),
                          trailing: Text(
                           "\$100",
                            style: getSemiBold600Style16(color: ColorManager.black700),
                          ),
                        );
                      },
                    ),
                    SizedBox(height:12.h),
                    Container(height:1.h,width:double.maxFinite,color:ColorManager.black50,),
                    SizedBox(height:12.h),
                    Row(
                      mainAxisAlignment:MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Total Charge",
                          style: getSemiBold600Style16(color: ColorManager.black700),
                        ),
                        Text(
                          "\$370",
                          style: getSemiBold600Style20(color: ColorManager.black700),
                        ),
                      ],
                    ),
                  ],
                )
              ),
            ),
            SizedBox(height:32.h),
            PrimaryButton(
              padding:EdgeInsets.symmetric(vertical:16.w),
                title:"Confirm & Pay", onTap:(){}),
            SizedBox(height:10.h),
            Container(
              alignment:Alignment.center,
              height:56.h,
              width:double.maxFinite,
              decoration:BoxDecoration(
                borderRadius:BorderRadius.circular(99.r),
                border:Border.all(color:ColorManager.purpleShade)
              ),
              child:Text(
                "Cancel Request",
                style: getMedium500Style16(color: ColorManager.purpleShade),
              ),
            ),
            SizedBox(height:20.h),
          ],
        ),
      ),
    );
  }
}
