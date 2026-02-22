// import 'package:fernandaferrell_f071b2a927381_community_support_mobile_app/core/constansts/image_manager.dart';
// import 'package:fernandaferrell_f071b2a927381_community_support_mobile_app/core/widgets/custom_button.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../constansts/color_manger.dart';
// import '../resource/style_manager.dart';
// import '../route/route_name.dart';
//
// class NewPasswordCustomDialog extends StatelessWidget {
//   const NewPasswordCustomDialog({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 319.h,
//       width: 335.w,
//       decoration: BoxDecoration(
//         color: ColorManager.backgroundButton,
//         borderRadius: BorderRadius.circular(24.r),
//         border: Border.all(width: 1.w, color: ColorManager.redLight),
//       ),
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 32.w),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Image(
//               image: AssetImage(ImageManager.check),
//               height:80.h,
//               width:80.w,
//             ),
//             SizedBox(height: 24.h),
//             Text(
//               "Password Changed!",
//               style: getSemiBold600Style24(color: ColorManager.black500),
//             ),
//             SizedBox(height: 8.h),
//             Text(
//               textAlign: TextAlign.center,
//               "Your password has been successfully updated. You can now log in with your new password.",
//               style: getRegular400Style14(color: ColorManager.textColor),
//             ),
//             SizedBox(height: 24.h),
//             CustomButton(onTap: () {
//               Navigator.pushNamed(context, RouteName.signInScreen);
//             }, text: "Login Now"),
//           ],
//         ),
//       ),
//     );
//   }
// }
