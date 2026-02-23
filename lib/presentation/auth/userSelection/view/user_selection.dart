// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
//
// import '../../../../core/constansts/color_manger.dart';
// import '../../../../core/constansts/icon_manager.dart';
// import '../../../../core/resource/style_manager.dart';
// import '../../../../core/route/route_name.dart';
// import '../../../userSelection/viewmodel/user_selection_viewmodel.dart';
// import '../../../widgets/primary_button.dart';
//
// class UserSelection extends ConsumerStatefulWidget {
//   const UserSelection({super.key});
//
//   @override
//   ConsumerState<UserSelection> createState() => _UserSelectionState();
// }
//
// class _UserSelectionState extends ConsumerState<UserSelection> {
//   List<String> selectionName = ["Customer", "Vendor", "Event Planner"];
//   @override
//   Widget build(BuildContext context) {
//     final selectedIndex = ref.watch(userSelection);
//
//     return Scaffold(
//       backgroundColor: ColorManager.white,
//       body: SingleChildScrollView(
//         scrollDirection: Axis.vertical,
//         child: SafeArea(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 28.w),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   "To Get Started, Please Select Your Role",
//                   textAlign: TextAlign.center,
//                   style: getSemiBold600Style28(color: ColorManager.black700),
//                 ),
//                 SizedBox(height: 28.h),
//                 Text(
//                   "I am a",
//                   style: getMedium500Style16(color: ColorManager.black700),
//                 ),
//                 SizedBox(height: 6.h),
//                 ListView.builder(
//                   padding: EdgeInsets.zero,
//                   shrinkWrap: true,
//                   physics: NeverScrollableScrollPhysics(),
//                   itemCount: selectionName.length,
//                   itemBuilder: (context, index) {
//                     final selection = selectedIndex == index;
//                     return GestureDetector(
//                       onTap: () {
//                         ref.read(userSelection.notifier).state = index;
//                       },
//                       child: Padding(
//                         padding: EdgeInsets.symmetric(vertical: 6.w),
//                         child: Container(
//                          // height: 46.h,
//                           width: double.maxFinite,
//                           decoration: BoxDecoration(
//                             color: ColorManager.normal25,
//                             borderRadius: BorderRadius.circular(24.r),
//                             border: Border.all(
//                               color: selection
//                                   ? ColorManager.purpleShade
//                                   : Colors.transparent,
//                               width: 1.w,
//                             ),
//                           ),
//                           child: Padding(
//                             padding: EdgeInsets.symmetric(
//                               horizontal: 16.w,
//                               vertical: 10.w,
//                             ),
//                             child: Row(
//                               children: [
//                                 selection?
//                               Container(
//                                 height:24.h,
//                                 width:24.w,
//                                 decoration:BoxDecoration(
//                                   shape:BoxShape.circle,
//                                   color:ColorManager.purpleShade
//                                 ),
//                                 child:Padding(
//                                   padding:EdgeInsets.all(5.w),
//                                   child: Center(
//                                     child: SvgPicture.asset(
//                                       IconManager.check,
//                                       height:14,
//                                       width:14,
//                                       colorFilter: ColorFilter.mode(
//                                         ColorManager.white,
//                                         BlendMode.srcIn,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ):Container(
//                                   height:24.h,
//                                   width:24.w,
//                                   decoration:BoxDecoration(
//                                       shape:BoxShape.circle,
//                                       color:Colors.transparent,
//                                     border:Border.all(width:1.w,color:ColorManager.black300)
//                                   ),
//                                 ),
//                                 SizedBox(width: 10.w),
//                                 Text(
//                                   selectionName[index],
//                                   style: getMedium500Style16(
//                                     color: selection
//                                         ? ColorManager.black700
//                                         : ColorManager.black300,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//                 Padding(
//                   padding: EdgeInsets.only(top: 134.w),
//                   child: PrimaryButton(
//                     onTap: () {
//                       Navigator.pushNamed(
//                         context,
//                         RouteName.chooseLocationScreen,
//                       );
//                     },
//                     title: "Continue",
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
