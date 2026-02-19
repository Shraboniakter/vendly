import 'package:david_nlm_orderid/core/widgets/custom_dropdown_button.dart';
import 'package:david_nlm_orderid/core/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/constansts/color_manger.dart';
import '../../../../../../core/constansts/image_manager.dart';
import '../../../../../../core/resource/style_manager.dart';
import '../../../../../../core/route/route_name.dart';
import '../../../../../../core/widgets/custom_back_button.dart';
import '../../../../../../core/widgets/custom_text_field.dart';
import '../viewmodel/find_vendor_viewmodel.dart';


class FindVendors extends ConsumerStatefulWidget {
  const FindVendors({super.key});

  @override
  ConsumerState<FindVendors> createState() => _FindVendorsState();
}

class _FindVendorsState extends ConsumerState<FindVendors> {
  List<String> text =["Photographer","Food & Bev","Hair Stylist","Nail Technician","Makeup Artist",
  "Lash Technician","Skin Care","Graphic Designer","Permanent Cosmetics","Dj","Videographer","Content Creator",
    "Audio Services","Event Planner","Decorator / Stylist","Catering","Live Entertainment",
    "Bartending","Equipment Rentals","Event Rentals","Beauty Rentals","Luxury Rentals","Fashion Rentals"
  ];
  List<String>image=[
    ImageManager.photographer,
    ImageManager.food,
    ImageManager.hair,
    ImageManager.nail,
    ImageManager.makeup,
    ImageManager.lash,
    ImageManager.shin,
    ImageManager.graph,
    ImageManager.permanent,
    ImageManager.dj,
    ImageManager.video,
    ImageManager.content,
    ImageManager.audio,
    ImageManager.event,
    ImageManager.decorator,
   ImageManager.catering,
    ImageManager.live,
    ImageManager.bar,
    ImageManager.equipment,
    ImageManager.event2,
    ImageManager.beauty,
    ImageManager.luxury,
    ImageManager.fashion,
  ];
  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(findVendorsSelection);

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
          "Find Vendors",
          style: getSemiBold600Style18(color: ColorManager.black700),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          padding: EdgeInsets.symmetric(vertical: 20.w, horizontal: 20.w),
          child: Column(
            crossAxisAlignment:CrossAxisAlignment.start,
            children: [
              CustomFromField(
                hintText: 'Search service & locations',
                prefixIcon: Icon(
                  Icons.search,
                  size: 20.sp,
                  color: ColorManager.black300,
                ),
                suffixIcon: Padding(
                  padding: EdgeInsets.only(right: 12.w),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: () {},
                        child: Image(
                          image: AssetImage(ImageManager.preference),
                          height: 20.h,
                          width: 20.w,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      GestureDetector(
                        onTap: () {},
                        child: Image(
                          image: AssetImage(ImageManager.album),
                          height: 20.h,
                          width: 20.w,
                        ),
                      ),
                    ],
                  ),
                ),
                suffixIconConstraints: BoxConstraints(minWidth: 65.w),
              ),
              SizedBox(height: 20.h),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount:image.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10.w,
                  mainAxisSpacing: 10.h,
                  childAspectRatio:4,
                ),
                itemBuilder: (context, index) {
                  final selection = selectedIndex == index;
                  return GestureDetector(
                    onTap: () {
                      ref.read(findVendorsSelection.notifier).state = index;
                     index==0? Navigator.pushNamed(context, RouteName.photographerScreen):
                     index==4? Navigator.pushNamed(context, RouteName.makeupArtistScreen):SizedBox.shrink();

                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: selection
                            ? ColorManager.purpleShade
                            : ColorManager.gray,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 12.w,
                        ),
                        child: Row(
                          children: [
                            Image(
                              image: AssetImage(image[index]),
                              height: 18.h,
                              width: 18.w,
                              color: selection
                                  ? ColorManager.white
                                  : ColorManager.black700,
                            ),
                            SizedBox(width: 6.w),
                            Flexible(
                              child: Text(
                                text[index],
                                style: getMedium500Style12(
                                  color: selection
                                      ? ColorManager.white
                                      : ColorManager.black700,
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
              SizedBox(height:8.h),
              Text(
                "Location",
                style: getMedium500Style16(color: ColorManager.black700),
              ),
              SizedBox(height:8.h),
              CustomFromField(
                hintText:"Enter your location",
                prefixIcon:Padding(
                  padding:EdgeInsets.all(10.w),
                  child: Image(image:AssetImage(ImageManager.location1),height:20.h,width:14.w,color:ColorManager.black200,),
                ),
              ),
              SizedBox(height:16.h),
              Text(
                "Choose Date",
                style: getMedium500Style16(color: ColorManager.black700),
              ),
              SizedBox(height:8.h),
              CustomFromField(
                hintText:"12/28/2025",
                prefixIcon: Padding(
                  padding:EdgeInsets.all(10.w),
                  child: Image(image:AssetImage(ImageManager.calendar),height:24.h,width:24.w,color:ColorManager.black200,),
                ),
              ),
              SizedBox(height:16.h),
              Text(
                "Choose Time",
                style: getMedium500Style16(color: ColorManager.black700),
              ),
              SizedBox(height:8.h),
              Row(
                mainAxisSize:MainAxisSize.min,
                children: [
                  Expanded(
                    child: CustomFromField(
                      hintText:"Start Time",
                    ),
                  ),
                  SizedBox(width:8.w),
                  Container(height:1.h,width:8.w,color:ColorManager.black700,),
                  SizedBox(width:8.w),
                  Expanded(
                    child: CustomFromField(
                      hintText:"End Time",
                    ),
                  ),
                ],
              ),
              SizedBox(height:16.h),
              Text(
                "Operate Service",
                style: getMedium500Style16(color: ColorManager.black700),
              ),
              SizedBox(height:8.h),
              CustomMultiSelectDropdown(items:["Home","Dining","Events" ],hint:"Select a service",),
              SizedBox(height:52.h),
              PrimaryButton(title:"Find Vendors", onTap:(){}),
            ],
          ),
        ),
      ),
    );
  }
}
