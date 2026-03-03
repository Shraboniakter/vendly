import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:david_nlm_orderid/presentation/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/constansts/icon_manager.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../../core/route/route_name.dart';
import '../../../../widgets/custom_back_button.dart';
import '../../../../widgets/primary_button.dart';

class ComplaintFile extends StatefulWidget {
  const ComplaintFile({super.key});

  @override
  State<ComplaintFile> createState() => _ComplaintFileState();
}

class _ComplaintFileState extends State<ComplaintFile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
        title: Text("Complaint a File"),
      ),
      body:SafeArea(
        child: SingleChildScrollView(
          scrollDirection:Axis.vertical,
          padding:EdgeInsets.symmetric(horizontal:20.w,vertical:28.w),
          child: Column(
            crossAxisAlignment:CrossAxisAlignment.start,
            children: [
              Text(
                "File a Complaint",
                style: getSemiBold600Style20(
                  color: ColorManager.black700,
                ),
              ),
              SizedBox(height:8.h),
              Text(
                textAlign:TextAlign.start,
                "Please provide details about the issue with the service provided. Our team will review your case to ensure fair resolution through Vendly escrow.",
                style: getRegular400Style14(
                  color: ColorManager.black400,
                ),
              ),
              SizedBox(height:24.h),
              Text(
                "Issue Category",
                style: getMedium500Style14(
                  color: Color(0xff0F172A),
                ),
              ),
              SizedBox(height:8.h),
              CustomFromField(
                filled:true,
                hintText:"Select an issue category",
                suffixIcon:Icon(Icons.keyboard_arrow_down,size:20.sp,color:ColorManager.black300,),
              ),
              SizedBox(height:24.h),
              Text(
                "Description",
                style: getMedium500Style14(
                  color: Color(0xff0F172A),
                ),
              ),
              SizedBox(height:8.h),
              TextFormField(
            maxLines: 5,
            decoration: InputDecoration(
              hintText: "Describe what happened in detail...",
              hintStyle: getRegular400Style16(color: ColorManager.black300),
              filled: true,
              fillColor: ColorManager.gray,
              contentPadding: EdgeInsets.all(16.w),
        
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: BorderSide(
                  color: ColorManager.black50,
                  width: 1.w,
                ),
              ),
        
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: BorderSide(
                  color: ColorManager.black50,
                  width: 1.w,
                ),
              ),
            ),
          ),
              SizedBox(height:24.h),
              Text(
                "Upload Evidence Images",
                style: getMedium500Style14(
                  color: Color(0xff0F172A),
                ),
              ),
              SizedBox(height:8.h),
              Container(
                height:207.h,
                width:double.maxFinite,
                decoration:BoxDecoration(
                    borderRadius:BorderRadius.circular(16.r),
                    border:Border.all(color:ColorManager.black100),
                    color:ColorManager.white
                ),
                child:Padding(
                  padding:EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment:CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(IconManager.imageUpload,height:50.h,width:50.w,),
                      SizedBox(height:8.h),
                      Text(
                        "Drop your images here",
                        style: getMedium500Style14(color: ColorManager.black500),
                      ),
                      SizedBox(height:6.h),
                      Text(
                        "jpg, jpeg, png (max 10 images)",
                        style: getRegular400Style12(color: ColorManager.black300),
                      ),
                      SizedBox(height:20.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal:82.w),
                        child: PrimaryButton(
                            title:"Browse", onTap:(){}),
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(height:24.h),
              Text(
                "Requested Resolution",
                style: getMedium500Style14(
                  color: Color(0xff0F172A),
                ),
              ),
              SizedBox(height:8.h),
              Container(
                height:66.h,
                width:double.maxFinite,
                decoration:BoxDecoration(
                  borderRadius:BorderRadius.circular(12.r),
                  color:ColorManager.gray
                ),
                child:Padding(
                  padding:EdgeInsets.symmetric(horizontal:12.w),
                  child: ListTile(
                    contentPadding:EdgeInsets.zero,
                    leading:Image(image:AssetImage(ImageManager.complaint1),height:20.h,width:20.w,),
                    title:  Text(
                      "Full Refund",
                      style: getMedium500Style14(
                        color: Color(0xff0F172A),
                      ),
                    ),
                    subtitle:Text(
                      "Request the total amount back",
                      style: getRegular400Style12(
                        color: Color(0xff64748B),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height:12.h),
              Container(
                height:66.h,
                width:double.maxFinite,
                decoration:BoxDecoration(
                  borderRadius:BorderRadius.circular(12.r),
                  color:ColorManager.gray
                ),
                child:Padding(
                  padding:EdgeInsets.symmetric(horizontal:12.w),
                  child: ListTile(
                    contentPadding:EdgeInsets.zero,
                    leading:Image(image:AssetImage(ImageManager.complaint1),height:20.h,width:20.w,color:ColorManager.black300,),
                    title:  Text(
                      "Partial Refund",
                      style: getMedium500Style14(
                        color: Color(0xff0F172A),
                      ),
                    ),
                    subtitle:Text(
                      "Request a percentage of the amount back",
                      style: getRegular400Style12(
                        color: Color(0xff64748B),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height:32.h),
              PrimaryButton(title: "Submit", onTap:(){
                Navigator.pop(context);
              })
            ],
          ),
        ),
      ),
    );
  }
}
