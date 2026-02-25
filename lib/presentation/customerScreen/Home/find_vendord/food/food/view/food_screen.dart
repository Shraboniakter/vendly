import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../../../core/constansts/color_manger.dart';
import '../../../../../../../core/constansts/icon_manager.dart';
import '../../../../../../../core/constansts/image_manager.dart';
import '../../../../../../../core/resource/style_manager.dart';
import '../../../../../../../core/route/route_name.dart';
import '../../../../../../widgets/custom_back_button.dart';
import '../../../../../../widgets/custom_text_field2.dart';


class FoodScreen extends StatefulWidget {
  const FoodScreen({super.key});

  @override
  State<FoodScreen> createState() => _FoodScreenState();
}

class _FoodScreenState extends State<FoodScreen> {
  int selectedIndex = 0;

  //========================= tabVar title =================
  List<String>tabVarTitle =["All","Catering","Beverage","Food Truck"];
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
        title: Text(
          "Food & Beverage",
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            children: [
              CustomFromField2(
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
                            ColorManager.black300,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      GestureDetector(
                        onTap: () {},
                        child:  SvgPicture.asset(
                          IconManager.album,
                          height:20,
                          width:20,
                          colorFilter: ColorFilter.mode(
                            ColorManager.black300,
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
              // ======================= tabVar ========================
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(tabVarTitle.length, (index) {
                    final isSelected = selectedIndex == index;
                    return Padding(
                      padding: EdgeInsets.only(right:8.w),
                      child: GestureDetector(
                        onTap:(){
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(99.r),
                            color:isSelected?ColorManager.purpleShade:ColorManager.gray,
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 10.h,
                          ),
                          child: Text(
                            tabVarTitle[index] ,
                            style: getMedium500Style16(
                              color:isSelected?ColorManager.white:ColorManager.black700,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              SizedBox(height:4.h),
              //=============== ===================
              if(selectedIndex==1)
                Expanded(
                  child: ListView.builder(
                      itemCount:5,
                      // shrinkWrap:true,
                      // physics:NeverScrollableScrollPhysics(),
                      itemBuilder:(context,index){
                        return Padding(
                          padding:EdgeInsets.only(top:12.w),
                          child: GestureDetector(
                            onTap:(){
                              Navigator.pushNamed(context, RouteName.cateringDetails);
                            },
                            child: Container(
                              decoration:BoxDecoration(
                                  borderRadius:BorderRadius.circular(12.r),
                                  border:Border.all(width:1.w,color:ColorManager.black50),
                                  color:ColorManager.white
                              ),
                              child:Padding(
                                padding:EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment:CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      alignment: Alignment.topRight,
                                      height:180.h,
                                      width:double.maxFinite,
                                      decoration:BoxDecoration(
                                          borderRadius:BorderRadius.circular(8.r),
                                          image:DecorationImage(image:AssetImage(ImageManager.image),fit:BoxFit.fill)
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(8.w),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: ColorManager.gray,
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.all(5.w),
                                            child:  SvgPicture.asset(
                                              IconManager.favourite,
                                              height:16,
                                              width:16,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height:8.h),
                                    Padding(
                                      padding:EdgeInsets.all(4.w),
                                      child: Column(
                                        crossAxisAlignment:CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                "The Hungry Catering",
                                                style: getSemiBold600Style16(color: ColorManager.black500),
                                              ),
                                              Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    IconManager.star,
                                                    height:16,
                                                    width:16,
                                                  ),
                                                  SizedBox(width:4.w),
                                                  Text(
                                                    "4.5",
                                                    style: getMedium500Style14(color: ColorManager.black300),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          SizedBox(height:4.h),
                                          Row(
                                            mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    IconManager.food2,
                                                    height:16,
                                                    width:16,
                                                    colorFilter: ColorFilter.mode(
                                                      ColorManager.black300,
                                                      BlendMode.srcIn,
                                                    ),
                                                  ),
                                                  SizedBox(width:4.w),
                                                  Text(
                                                    "Catering",
                                                    style: getRegular400Style14(color: ColorManager.black300),
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    IconManager.location1,
                                                    height:16,
                                                    width:16,
                                                    colorFilter: ColorFilter.mode(
                                                      ColorManager.black300,
                                                      BlendMode.srcIn,
                                                    ),
                                                  ),
                                                  SizedBox(width:4.w),
                                                  Text(
                                                    "New York, NY",
                                                    style: getRegular400Style14(color: ColorManager.black300),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ) ,
                                          SizedBox(height:12.h),
                                          Container(
                                            height:1.h,
                                            width:double.maxFinite,
                                            color:ColorManager.black50,
                                          ),
                                          SizedBox(height:12.h),
                                          Row(
                                            mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Text(
                                                    "Minimum Guests: ",
                                                    style: getRegular400Style14(color: ColorManager.black300),
                                                  ),
                                                  Text(
                                                    " 30 Guests",
                                                    style: getBold700Style14(color: ColorManager.black700),
                                                  ),
                                                ],
                                              ),
                                              SvgPicture.asset(IconManager.information,height:20.h,width:20.w, colorFilter: ColorFilter.mode(
                                                ColorManager.black200,
                                                BlendMode.srcIn,
                                              ),)
                                            ],
                                          ),
                                          SizedBox(height:10.h),
                                          Row(
                                            children: [
                                              Text(
                                                "Starting at:",
                                                style: getMedium500Style14(color: ColorManager.black300),
                                              ),
                                              Text(
                                                " \$20",
                                                style: getBold700Style14(color: ColorManager.black700),
                                              ),
                                              Text(
                                                " (Per guest)",
                                                style: getRegular400Style12(color: ColorManager.black700),
                                              ),
                                            ],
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
                      }),
                ),
              if(selectedIndex==3)
                Expanded(
                  child: ListView.builder(
                      itemCount:5,
                      // shrinkWrap:true,
                      // physics:NeverScrollableScrollPhysics(),
                      itemBuilder:(context,index){
                        return Padding(
                          padding:EdgeInsets.only(top:12.w),
                          child: GestureDetector(
                            onTap:(){
                              Navigator.pushNamed(context, RouteName.foodDetails);
                            },
                            child: Container(
                              decoration:BoxDecoration(
                                  borderRadius:BorderRadius.circular(12.r),
                                  border:Border.all(width:1.w,color:ColorManager.black50),
                                  color:ColorManager.white
                              ),
                              child:Padding(
                                padding:EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment:CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      height:180.h,
                                      width:double.maxFinite,
                                      decoration:BoxDecoration(
                                          borderRadius:BorderRadius.circular(8.r),
                                          image:DecorationImage(image:NetworkImage("https://i.pravatar.cc/150?u=a042581f4e29026704d"),fit:BoxFit.fill)
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(8.w),
                                        child: Row(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                BorderRadius.circular(12.r),
                                                color: ColorManager.gray,
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.all(6.w),
                                                child: Text(
                                                  "40% Off",
                                                  style: getMedium500Style10(
                                                    color:
                                                    ColorManager.black500,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: ColorManager.gray,
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.all(5.w),
                                                child:  SvgPicture.asset(
                                                  IconManager.favourite,
                                                  height:16,
                                                  width:16,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(height:8.h),
                                    Padding(
                                      padding:EdgeInsets.all(4.w),
                                      child: Column(
                                        crossAxisAlignment:CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Food Hub",
                                            style: getSemiBold600Style16(color: ColorManager.black500),
                                          ),
                                          SizedBox(height:4.h),
                                          Row(
                                            mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    IconManager.food2,
                                                    height:16,
                                                    width:16,
                                                    colorFilter: ColorFilter.mode(
                                                      ColorManager.black300,
                                                      BlendMode.srcIn,
                                                    ),
                                                  ),
                                                  SizedBox(width:4.w),
                                                  Text(
                                                    "Food & Bev",
                                                    style: getRegular400Style14(color: ColorManager.black300),
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    IconManager.location1,
                                                    height:16,
                                                    width:16,
                                                    colorFilter: ColorFilter.mode(
                                                      ColorManager.black300,
                                                      BlendMode.srcIn,
                                                    ),
                                                  ),
                                                  SizedBox(width:4.w),
                                                  Text(
                                                    "New York, NY",
                                                    style: getRegular400Style14(color: ColorManager.black300),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ) ,
                                          SizedBox(height:10.h),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    IconManager.box,
                                                    height:16,
                                                    width:16,
                                                    colorFilter: ColorFilter.mode(
                                                      ColorManager.black500,
                                                      BlendMode.srcIn,
                                                    ),
                                                  ),
                                                  SizedBox(width:4.w),
                                                  Text(
                                                    "1",
                                                    style: getSemiBold600Style16(color: ColorManager.black500),
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    IconManager.star,
                                                    height:16,
                                                    width:16,
                                                  ),                                                SizedBox(width:4.w),
                                                  Text(
                                                    "4.5",
                                                    style: getMedium500Style14(color: ColorManager.black300),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                ),

            ],
          ),
        ),
      ),
    );
  }
}
