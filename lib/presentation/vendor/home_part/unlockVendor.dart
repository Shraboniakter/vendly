import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UnlockVendor extends StatefulWidget {
  const UnlockVendor({super.key});

  @override
  State<UnlockVendor> createState() => _UnlockVendorState();
}

class _UnlockVendorState extends State<UnlockVendor> {
  bool isMonthly = true;

  void _showPaymentDrawer() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.r),
            topRight: Radius.circular(30.r),
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                "Add Your Payment Information",
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20.h),

              _buildInputLabel("Select Card"),
              _buildDropDownField("Select saved card"),

              SizedBox(height: 16.h),
              _buildInputLabel("Card information"),
              _buildTextField("Card number", hasIcons: true),

              SizedBox(height: 12.h),
              Row(
                children: [
                  Expanded(child: _buildTextField("MM/YY")),
                  SizedBox(width: 12.w),
                  Expanded(child: _buildTextField("CVC")),
                ],
              ),

              SizedBox(height: 16.h),
              _buildInputLabel("Billing address"),
              _buildDropDownField("53 San Jacinto Street, Houston, TX, USA"),

              SizedBox(height: 10.h),
              Text(
                "By providing your card information, you allow Kenkeputa Inc to charge your card for future payments in accordance with their terms.",
                style: TextStyle(fontSize: 11.sp, color: Colors.grey),
              ),

              SizedBox(height: 30.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _showSuccessPopup();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF7C4DFF),
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    "Confirm & Pay",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  void _showSuccessPopup() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Icon(Icons.cancel, color: Colors.grey[400]),
                ),
              ),
              Container(
                padding: EdgeInsets.all(15.w),
                decoration: BoxDecoration(
                  color: Color(0xFFF0E6FF),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle,
                  color: Color(0xFF7C4DFF),
                  size: 60.r,
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                "Payment successful",
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10.h),
              Text(
                "Your monthly subscription plan is successful! You can now add your business details for admin approval.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 13.sp),
              ),
              SizedBox(height: 30.h),
              _buildPopupButton(
                "Add Your Business",
                Color(0xFF7C4DFF),
                Colors.white,
              ),
              SizedBox(height: 12.h),
              _buildPopupButton(
                "Go to Home",
                Colors.white,
                Color(0xFF7C4DFF),
                isOutlined: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              children: [
                SizedBox(height: 20.h),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    height: 40.h,
                    width: 40.w,
                    decoration: BoxDecoration(
                      color: Color(0xffF6F8FA),
                      borderRadius: BorderRadius.circular(120.r),
                    ),
                    child: Icon(Icons.arrow_back, size: 20),
                  ),
                ),
                SizedBox(height: 10.h),
                Center(
                  child: Icon(
                    Icons.diamond_outlined,
                    size: 60.r,
                    color: const Color(0xFF7C4DFF),
                  ),
                ),
                SizedBox(height: 20.h),
                Text(
                  'Unlock Vendor Account',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'To add your business and receive bookings, you must subscribe to a plan.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14.sp, color: Color(0xff777980)),
                ),
                SizedBox(height: 30.h),

                Container(
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: Color(0xffF6F8FA),
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildToggleButton("Monthly", isMonthly, () {
                        setState(() => isMonthly = true);
                      }),
                      _buildToggleButton("Yearly", !isMonthly, () {
                        setState(() => isMonthly = false);
                      }),
                    ],
                  ),
                ),
                SizedBox(height: 30.h),
                _buildPricingCard(),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPricingCard() {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Color(0xffF9FAFB),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: Color(0xffE6E8EC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isMonthly ? "Monthly Plan" : "Yearly Plan",
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              _buildBadge(isMonthly ? "Popular" : "(Save \$60)"),
            ],
          ),
          SizedBox(height: 8.h),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: isMonthly ? "\$30.00" : "\$300",
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF7C4DFF),
                  ),
                ),
                TextSpan(
                  text: isMonthly ? " / month" : " / Year",
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _showPaymentDrawer,
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF7C4DFF),
                padding: EdgeInsets.symmetric(vertical: 16.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                elevation: 0,
              ),
              child: Text(
                "Upgrade Plan",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          SizedBox(height: 24.h),
          _buildFeatureItem("Up to 10 business listings"),
          _buildFeatureItem("Unlimited services or rentals"),
          _buildFeatureItem("Fast approval support"),
          _buildFeatureItem("Top marketplace visibility"),
          _buildFeatureItem("Top marketplace visibility"),
        ],
      ),
    );
  }

  Widget _buildInputLabel(String label) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, {bool hasIcons = false}) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(fontSize: 14.sp, color: Colors.grey[400]),
        filled: true,
        fillColor: Color(0xffF6F8FA),
        suffixIcon: hasIcons ? Icon(Icons.credit_card, size: 20) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildDropDownField(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: Color(0xffF6F8FA),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(color: Colors.grey[500], fontSize: 14.sp),
          ),
          Icon(Icons.keyboard_arrow_down, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildPopupButton(
    String text,
    Color bg,
    Color txt, {
    bool isOutlined = false,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => Navigator.pop(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          side: isOutlined
              ? BorderSide(color: Color(0xFF7C4DFF))
              : BorderSide.none,
          padding: EdgeInsets.symmetric(vertical: 16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.r),
          ),
          elevation: 0,
        ),
        child: Text(
          text,
          style: TextStyle(color: txt, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildToggleButton(String text, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isActive ? Color(0xFF7C4DFF) : Colors.transparent,
          borderRadius: BorderRadius.circular(30.r),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.grey,
            fontWeight: FontWeight.w600,
            fontSize: 14.sp,
          ),
        ),
      ),
    );
  }

  Widget _buildBadge(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Color(0xffE6E8EC)),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: Color(0xFF7C4DFF),
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildFeatureItem(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (Rect bounds) => LinearGradient(
              colors: [Color(0xFF795FF4), Color(0xFF8F6CFD), Color(0xFF8E5EF3)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ).createShader(bounds),
            child: Icon(Icons.check, size: 18.w),
          ),
          SizedBox(width: 12.w),
          Text(
            text,
            style: TextStyle(color: Color(0xff4B5563), fontSize: 14.sp),
          ),
        ],
      ),
    );
  }
}
