import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/route/route_name.dart';

class GroupsScreen extends StatefulWidget {
  const GroupsScreen({super.key});

  @override
  State<GroupsScreen> createState() => _GroupsScreenState();
}

class _GroupsScreenState extends State<GroupsScreen> {
  final List<Map<String, dynamic>> groups = [
    {
      "name": "Wedding Event",
      "desc": "This is ayesha & rafi wedding",
      "time": "10:20",
      "unread": 2,
    },
    {
      "name": "Corporate Event",
      "desc": "It’s annual conference",
      "time": "10:18",
      "unread": 0,
    },
    {
      "name": "Birthday Party",
      "desc": "Rayan’s 5th birthday party",
      "time": "10:17",
      "unread": 2,
    },
    {
      "name": "Cultural Event",
      "desc": "Hey, It’s winter music night",
      "time": "10:10",
      "unread": 0,
    },
    {
      "name": "Institutional Event",
      "desc": "University convocation ceremony",
      "time": "10:01",
      "unread": 0,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: EdgeInsets.all(8.0.r),
          child: CircleAvatar(
            backgroundColor: const Color(0xFFF6F7F9),
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Text(
          "Groups",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: 18.sp,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: EdgeInsets.all(8.0.r),
            child: CircleAvatar(
              backgroundColor: const Color(0xFFF6F7F9),
              child: IconButton(
                icon: Icon(Icons.more_vert, color: Colors.black),
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(20.r),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              decoration: BoxDecoration(
                color: const Color(0xFFF6F7F9),
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: TextField(
                decoration: InputDecoration(
                  icon: const Icon(Icons.search, color: Colors.grey),
                  hintText: "Search Groups",
                  border: InputBorder.none,
                  suffixIcon: Icon(Icons.tune, color: Colors.grey, size: 20.sp),
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.separated(
              itemCount: groups.length,
              separatorBuilder: (context, index) => SizedBox(height: 5.h),
              itemBuilder: (context, index) {
                final group = groups[index];
                return InkWell(
                  onTap: () {
                    Navigator.pushNamed(
                        context,
                        RouteName.groupChatScreen
                    );
                  },
                  child: _buildDismissibleTile(group, index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDismissibleTile(Map<String, dynamic> group, int index) {
    return Dismissible(
      key: Key(group['name']),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 25.w),
        decoration: BoxDecoration(color: const Color(0xFFF1EFFF)),
        child: Container(
          padding: EdgeInsets.all(10.r),
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.delete_outline, color: Colors.red),
        ),
      ),
      onDismissed: (direction) {
        setState(() {
          groups.removeAt(index);
        });
      },
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
        leading: CircleAvatar(
          radius: 28.r,

          backgroundImage: AssetImage("assets/images/Imageee.png"),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              group['name'],
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
            ),
            Text(
              group['time'],
              style: TextStyle(color: Colors.grey, fontSize: 12.sp),
            ),
          ],
        ),
        subtitle: Padding(
          padding: EdgeInsets.only(top: 5.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                group['desc'],
                style: TextStyle(color: Colors.grey, fontSize: 13.sp),
              ),
              if (group['unread'] > 0)
                Container(
                  padding: EdgeInsets.all(6.r),
                  decoration: const BoxDecoration(
                    color: Color(0xFF7B61FF),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    group['unread'].toString(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
