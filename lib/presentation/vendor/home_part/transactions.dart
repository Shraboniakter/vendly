import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Transactions extends StatefulWidget {
  const Transactions({super.key});

  @override
  State<Transactions> createState() => _TransactionsState();
}

class _TransactionsState extends State<Transactions> {
  String selectedFilter = "All";

  final List<String> filters = ["All", "Payment", "Pending", "Refund"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.grey[100],
                      child: IconButton(
                        icon:  Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          'Transactions',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 40.w),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    children: filters.map((filter) {
                      bool isSelected = selectedFilter == filter;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedFilter = filter;
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.only(right: 10.w),
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.w,
                            vertical: 8.h,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF7B61FF)
                                : Colors.grey[100],
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Text(
                            filter,
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),


              SizedBox(height: 20.h,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [

                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xffF6F8FA),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              SizedBox(height: 40.h),
                              Image.asset(
                                'assets/images/autoArrow.png',
                              ),
                              SizedBox(width: 3),
                              Text(
                                'Total Earning',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            '\$13,450',
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          SizedBox(height: 19.h),

                          Row(
                            children: [
                              Image.asset('assets/icons/arrow-up.png'),
                              Text(
                                'Last month',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Color(0xff116557),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16.h),
                        ],
                      ),
                    ),
                  ),

                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xffF6F8FA),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        children: [
                          Row(

                            children: [
                              SizedBox(height: 40.h),
                              Image.asset('assets/icons/moon.png'),
                              SizedBox(width: 3),
                              Text(
                                'Total Earning',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            '\$1,300',
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          SizedBox(height: 19.h),

                          Text(
                            '3 invoices due',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Color(0xff116557),
                            ),
                          ),

                          SizedBox(height: 16.h),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search Transaction",
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: const Icon(Icons.tune),
                    filled: true,
                    fillColor: Colors.grey[50],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.r),
                      borderSide: BorderSide(color: Colors.deepPurpleAccent),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.r),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.all(16.w),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Transaction History",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              TransactionItem(
                image: 'assets/icons/pro1.png',
                title: 'Paula Mora',
                subTitle: 'Today, 10:42 AM',
                thirdTitle: '+\$1,200',
                forthTitle: 'Payment',
                color: Color(0xff1A9882),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Divider(),
              ),
              TransactionItem(
                image: 'assets/icons/pro2.png',
                title: 'Paula Mora',
                subTitle: 'Today, 10:42 AM',
                thirdTitle: '+\$1,200',
                forthTitle: 'Payment',
                color: Color(0xff1A9882),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Divider(),
              ),
              TransactionItem(
                image: 'assets/icons/pro3.png',
                title: 'Paula Mora',
                subTitle: 'Today, 10:42 AM',
                thirdTitle: '+\$1,200',
                forthTitle: 'Payment',
                color: Color(0xff1A9882),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Divider(),
              ),
              TransactionItem(
                image: 'assets/icons/pro4.png',
                title: 'Paula Mora',
                subTitle: 'Today, 10:42 AM',
                thirdTitle: '+\$1,200',
                forthTitle: 'Payment',
                color: Color(0xff1A9882),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Divider(),
              ),
              TransactionItem(
                image: 'assets/icons/pro5.png',
                title: 'Paula Mora',
                subTitle: 'Today, 10:42 AM',
                thirdTitle: '+\$1,200',
                forthTitle: 'Payment',
                color: Color(0xff1A9882),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Divider(),
              ),
              TransactionItem(
                image: 'assets/icons/pro6.png',
                title: 'Paula Mora',
                subTitle: 'Today, 10:42 AM',
                thirdTitle: '+\$1,200',
                forthTitle: 'Payment',
                color: Color(0xff1A9882),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Divider(),
              ),
              TransactionItem(
                image: 'assets/icons/pro7.png',
                title: 'Paula Mora',
                subTitle: 'Today, 10:42 AM',
                thirdTitle: '+\$1,200',
                forthTitle: 'Payment',
                color: Color(0xff1A9882),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Divider(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TransactionItem extends StatelessWidget {
  const TransactionItem({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
    required this.thirdTitle,
    required this.forthTitle,
    required this.color,
  });
  final String image;
  final String title;
  final String subTitle;
  final String thirdTitle;
  final String forthTitle;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 52.h,
        child: Row(
          children: [
            Row(
              children: [
                Image.asset(image),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      subTitle,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Color(0xff777980),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 80.w),
                Column(
                  children: [
                    Text(
                      thirdTitle,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      forthTitle,
                      style: TextStyle(fontSize: 14.sp, color: color),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
