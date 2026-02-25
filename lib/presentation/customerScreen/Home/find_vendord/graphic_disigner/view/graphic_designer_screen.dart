
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../../core/constansts/color_manger.dart';
import '../../../../../../core/constansts/icon_manager.dart';
import '../../../../../../core/resource/style_manager.dart';
import '../../../../../../core/route/route_name.dart';
import '../../../../../widgets/custom_back_button.dart';
import '../../../../../widgets/custom_text_field2.dart';


class GraphicDesignerScreen extends StatefulWidget {
  const GraphicDesignerScreen({super.key});

  @override
  State<GraphicDesignerScreen> createState() => _GraphicDesignerScreenState();
}

class _GraphicDesignerScreenState extends State<GraphicDesignerScreen> {
  int selectedIndex = 0;

  //========================= tabVar title =================
  List<String>tabVarTitle =["All","Brand Design","Print Design",];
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
        title: Text(
          "Graphic Designer",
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
              //================ if tebVar "all" select ===================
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
                              Navigator.pushNamed(context, RouteName.graphicDesignerDetailsScreen);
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
                                          Row(
                                            mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                "Axis Brand Lab",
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
                                                    IconManager.graphis,
                                                    height:16,
                                                    width:16,
                                                    colorFilter: ColorFilter.mode(
                                                      ColorManager.black300,
                                                      BlendMode.srcIn,
                                                    ),
                                                  ),
                                                  SizedBox(width:4.w),
                                                  Text(
                                                    "Media & Studio",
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
                                                  ),
                                                  SizedBox(width:4.w),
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
                ),],
          ),
        ),
      ),
    );
  }
}
