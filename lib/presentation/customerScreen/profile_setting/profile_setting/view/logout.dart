import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/resource/style_manager.dart';

class Logout extends StatefulWidget {
  const Logout({super.key});

  @override
  State<Logout> createState() => _LogoutState();
}

class _LogoutState extends State<Logout> {
  //============== Gender selected ============
  int selectedIndex = 1;
  //============== gender title ===============
  List<String>genderTitle=["Cancel","Yes, Log Out"];
  @override
  Widget build(BuildContext context) {
    return Container(
      height:264.h,
      width:double.maxFinite,
      decoration:BoxDecoration(
          color:ColorManager.white,
          borderRadius:BorderRadius.only(topLeft:Radius.circular(16.r),topRight:Radius.circular(16.r))
      ),
      child:Padding(
        padding:EdgeInsets.symmetric(vertical:20.w,horizontal:40.w),
        child: Column(
          crossAxisAlignment:CrossAxisAlignment.center,
          children: [
            Align(
              alignment:Alignment.topRight,
              child: IconButton(onPressed:(){
                Navigator.pop(context);
              }, icon:Icon(Icons.clear,size:20.sp,)),
            ),
            Text(
              "Are you sure you want to Logout?",
              style: getSemiBold600Style18(color: ColorManager.black700),
            ),
            SizedBox(height:8.w),
            Text(
              "Thank you and see you again",
              style: getRegular400Style14(color: ColorManager.black300),
            ),
            SizedBox(height:40.w),
            Row(
                mainAxisAlignment:MainAxisAlignment.spaceBetween,
                children:List.generate(2,(index){
                  bool isSelected = selectedIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Container(
                      alignment:Alignment.center,
                      // height:43.h,
                      // width:140.w,
                      decoration:BoxDecoration(
                        borderRadius:BorderRadius.circular(99.r),
                        color:isSelected?ColorManager.purpleShade:Colors.transparent,
                        border:Border.all(width:1.w,color:ColorManager.purpleShade),
                      ),
                      child:Padding(
                        padding:EdgeInsets.symmetric(horizontal:16.w,vertical:12.w),
                        child: Text(
                          genderTitle[index],
                          style: getMedium500Style16(color:isSelected? ColorManager.white: ColorManager.black700),
                        ),
                      ),
                    ),
                  );
                })
            ),
          ],
        ),
      ),
    );
  }
}
