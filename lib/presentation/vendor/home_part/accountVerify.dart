import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../../widgets/primary_button.dart';

class AccountVerify extends StatelessWidget {
  const AccountVerify({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                SizedBox(height: 20.h),
                Row(
                  children: [
                    Container(
                      height: 48.h,
                      width: 48.w,
                      decoration: BoxDecoration(
                        color: Color(0xffF6F8FA),
                        borderRadius: BorderRadius.circular(120),
                      ),
                      child: Image.asset('assets/icons/arrow.png'),
                    ),
                    SizedBox(width: 55.w),
                    Text(
                      'Account Verify',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Text(
                  'Vendor Legal & Acknowledgement Content',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  'We collect information necessary to operate the Platform effectively. We implement reasonable administrative, technical, and organizational measures to protect data from unauthorized access, loss, or misuse. However, no digital platform can guarantee 100% security.',
                  style: TextStyle(fontSize: 14.sp, color: Color(0xff4A4C56)),
                ),
                SizedBox(height: 12.h),
                RichText(
                  text: TextSpan(
                    style: TextStyle(fontSize: 14.sp, color: Colors.black54),
                    children: [
                      TextSpan(
                        text: "Business Information: ",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                          fontSize: 16.sp,
                        ),
                      ),
                      TextSpan(
                        text:
                            "Business name, service category, portfolio content, pricing, availability, licenses (if applicable), and payment preferences.",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Color(0xff4A4C56),
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12.h),
                RichText(
                  text: TextSpan(
                    style: TextStyle(fontSize: 14.sp, color: Colors.black54),
                    children: [
                      TextSpan(
                        text: "Transaction Data: ",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                          fontSize: 16.sp,
                        ),
                      ),
                      TextSpan(
                        text:
                            " Booking details, invoices, payments, refunds, and service history",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Color(0xff4A4C56),
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12.h),
                RichText(
                  text: TextSpan(
                    style: TextStyle(fontSize: 14.sp, color: Colors.black54),
                    children: [
                      TextSpan(
                        text: "Verification Data: ",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                          fontSize: 16.sp,
                        ),
                      ),
                      TextSpan(
                        text:
                            "Government-issued ID or documents (where required) for trust, safety, and fraud prevention.",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Color(0xff4A4C56),
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 24.h),

                Text(
                  'Terms of Agreement',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(height: 12.h),
                Text(
                  'By accessing or using this Platform, you agree to the following terms.',
                  style: TextStyle(fontSize: 14.sp, color: Color(0xff4A4C56)),
                ),

                SizedBox(height: 12.h),
                RichText(
                  text: TextSpan(
                    style: TextStyle(fontSize: 14.sp, color: Colors.black54),
                    children: [
                      TextSpan(
                        text: "1. Platform Role: ",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                          fontSize: 16.sp,
                        ),
                      ),
                      TextSpan(
                        text:
                            " The Platform acts as a marketplace connecting independent vendors and clients. We are not a party to service agreements between vendors and clients and do not guarantee service quality, outcomes, or availability.",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Color(0xff4A4C56),
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 12.h),
                RichText(
                  text: TextSpan(
                    style: TextStyle(fontSize: 14.sp, color: Colors.black54),
                    children: [
                      TextSpan(
                        text: "2. User Accounts: ",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                          fontSize: 16.sp,
                        ),
                      ),
                      TextSpan(
                        text:
                            "Users are responsible for maintaining accurate information and safeguarding account credentials. Any activity under an account is the user’s responsibility.",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Color(0xff4A4C56),
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 12.h),
                    Text(
                      "3. Vendor Responsibilities",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text("• Provide accurate business information and pricing"),
                    Text("• Deliver services professionally and lawfully"),
                    Text("• Honor confirmed bookings and contracts"),
                    Text(
                      "• Comply with applicable local laws, licenses, and tax obligations",
                    ),

                    SizedBox(height: 20),

                    Text(
                      "4. Client Responsibilities",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text("• Provide accurate booking details"),
                    Text("• Make timely payments"),
                    Text("• Respect vendor policies, schedules, and contracts"),

                    SizedBox(height: 20),

                    RichText(
                      text: TextSpan(
                        style: TextStyle(color: Colors.black, fontSize: 14),
                        children: [
                          TextSpan(
                            text: "5. Payments & Fees: ",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          TextSpan(
                            text:
                                "Payments are processed through third-party providers. Platform service fees, commissions, and refund policies will be clearly disclosed within the app.",
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
                Text(
                  'User Acknowledgment & Consent',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(height: 12.h),
                Text(
                  'By creating an account or continuing to use this Platform, you acknowledge that you have read, understood, and agreed to the Privacy Policy and Terms of Agreement. You understand that the Platform functions as a neutral marketplace facilitating connections between independent vendors and clients, and that all services are provided at the discretion and responsibility of the vendors themselves. You acknowledge that data you provide may be used to improve trust, safety, personalization, and overall user experience, including identity verification, analytics, and service optimization. You consent to receiving essential service-related communications, notifications, and updates necessary for the operation of your account. You further acknowledge that while the Platform strives to create a secure, reliable, and transparent environment, ultimate responsibility for bookings, services, payments, and agreements rests with the participating users. Continued use of the Platform signifies your informed consent and acceptance of all applicable policies and terms.',
                  style: TextStyle(fontSize: 14.sp, color: Color(0xff4A4C56)),
                ),

                SizedBox(height: 24),
                Row(
                  children: [
                    Checkbox(
                      value: true,
                      activeColor: Colors.deepPurpleAccent,
                      onChanged: (bool? value) {},
                    ),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(color: Colors.black54, fontSize: 16),
                        children: [
                          TextSpan(text: 'I agree to the '),
                          TextSpan(
                            text: 'Terms of Agreement',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 24),
                PrimaryButton(title: 'Get verified', onTap: () {}),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
