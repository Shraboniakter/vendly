import 'package:david_nlm_orderid/core/constansts/icon_manager.dart';
import 'package:david_nlm_orderid/core/widgets/custom_dropdown_button.dart';
import 'package:david_nlm_orderid/core/widgets/custom_text_field2.dart';
import 'package:david_nlm_orderid/core/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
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
  List<String>icon=[
   IconManager.photo,
   IconManager.food2,
   IconManager.hair,
   IconManager.nail,
   IconManager.makeup,
   IconManager.lash,
   IconManager.skin,
   IconManager.graphis,
   IconManager.permanent,
   IconManager.dj,
   IconManager.video,
   IconManager.content,
   IconManager.audio,
   IconManager.event1,
   IconManager.decorator,
   IconManager.catering,
   IconManager.live,
   IconManager.bar,
   IconManager.equipment,
   IconManager.event3,
   IconManager.beautyRentals,
   IconManager.luxury,
   IconManager.fashion,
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
              CustomFromField2(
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
                        child:  SvgPicture.asset(
                          IconManager.preference,
                          height:20,
                          width:20,
                          colorFilter: ColorFilter.mode(
                            ColorManager.black200,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      GestureDetector(
                        onTap: () {},
                        child: SvgPicture.asset(
                          IconManager.album,
                          height:20,
                          width:20,
                          colorFilter: ColorFilter.mode(
                            ColorManager.black200,
                            BlendMode.srcIn,
                          ),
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
                itemCount:icon.length,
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
                     index==1? Navigator.pushNamed(context, RouteName.foodScreen):
                     index==4? Navigator.pushNamed(context, RouteName.makeupArtistScreen):
                     index==7? Navigator.pushNamed(context, RouteName.graphicDesignerScreen):
                     index==9? Navigator.pushNamed(context, RouteName.djScreen):
                     index==13? Navigator.pushNamed(context, RouteName.eventPlannerScreen):
                     index==18? Navigator.pushNamed(context, RouteName.equipmentRentalsScreen):
                     index==19? Navigator.pushNamed(context, RouteName.eventRentalsScreen):
                     index==21? Navigator.pushNamed(context, RouteName.luxuryScreen):
                     index==22? Navigator.pushNamed(context, RouteName.fashionRentalsScreen):SizedBox.shrink();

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
                            SvgPicture.asset(
                              icon[index],
                              height: 16,
                              width: 16,
                              colorFilter: ColorFilter.mode(
                                selection ? ColorManager.white : ColorManager.black700,
                                BlendMode.srcIn,
                              ),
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
                  child:SvgPicture.asset(
                    IconManager.location,
                    height: 12,
                    width: 14,
                    colorFilter: ColorFilter.mode(
                       ColorManager.black200,
                      BlendMode.srcIn,
                    ),
                  ),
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
                  child:
                  SvgPicture.asset(
                    IconManager.calendar,
                    height:24,
                    width:24,
                    colorFilter: ColorFilter.mode(
                       ColorManager.black200,
                      BlendMode.srcIn,
                    ),
                  ),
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
              PrimaryButton(
                padding:EdgeInsets.symmetric(vertical:16.w),
                  title:"Find Vendors", onTap:(){}),
            ],
          ),
        ),
      ),
    );
  }
}
