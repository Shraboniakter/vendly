import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/route/route_name.dart';

class GroupChatScreen extends StatefulWidget {
  const GroupChatScreen({super.key});

  @override
  State<GroupChatScreen> createState() => _GroupChatScreenState();
}

class _GroupChatScreenState extends State<GroupChatScreen> {

  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [
    {
      "isMe": false,
      "name": "Gourmet Bites Catering",
      "message": "Hello, can you share your complete address?",
      "time": "15:42 PM",
      "image": "assets/images/Ellipse 1.png"
    },
    {
      "isMe": true,
      "message": "Yes, my address is Amie Underpass",
      "time": "15:42 PM",
      "image": "assets/images/Imageee.png"
    },
  ];


  void _sendMessage() {
    if (_messageController.text.trim().isNotEmpty) {
      setState(() {
        _messages.add({
          "isMe": true,
          "message": _messageController.text.trim(),
          "time": "${DateTime.now().hour}:${DateTime.now().minute} PM",
          "image": "assets/images/Imageee.png",
        });
      });
      _messageController.clear();
    }
  }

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
              icon: const Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Text(
          "Wedding Event",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500, fontSize: 18.sp),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: EdgeInsets.all(8.0.r),
            child: CircleAvatar(
              backgroundColor: const Color(0xFFF6F7F9),
              child: IconButton(icon: const Icon(Icons.more_vert, color: Colors.black), onPressed: () {
                Navigator.pushNamed(
                    context,
                    RouteName.eventSuccessScreen
                );
              }),
            ),
          ),
        ],
      ),
      body: Column(
        children: [

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final chat = _messages[index];
                if (chat['isMe']) {
                  return _buildMyMessage(
                    message: chat['message'],
                    time: chat['time'],
                    imagePath: chat['image'],
                  );
                } else {
                  return _buildVendorMessage(
                    vendorName: chat['name'],
                    message: chat['message'],
                    time: chat['time'],
                    imagePath: chat['image'],
                  );
                }
              },
            ),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }


  Widget _buildMessageInput() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
      decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.grey.shade100))),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              decoration: BoxDecoration(color: const Color(0xFFF6F7F9), borderRadius: BorderRadius.circular(30.r)),
              child: Row(
                children: [
                  const Icon(Icons.attach_file, color: Color(0xFF7B61FF), size: 20),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: "Message",
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),
                        border: InputBorder.none,
                      ),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: 10.w),
          GestureDetector(
            onTap: _sendMessage,
            child: CircleAvatar(
              radius: 22.r,
              backgroundColor: const Color(0xFF7B61FF),
              child: const Icon(Icons.send, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildVendorMessage({required String vendorName, required String message, required String time, required String imagePath}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(radius: 18.r, backgroundImage: AssetImage(imagePath)),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(vendorName, style: TextStyle(color: const Color(0xFF7B61FF), fontSize: 12.sp, fontWeight: FontWeight.w500)),
                SizedBox(height: 5.h),
                Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF6F7F9),
                    borderRadius: BorderRadius.only(topRight: Radius.circular(15.r), bottomLeft: Radius.circular(15.r), bottomRight: Radius.circular(15.r)),
                  ),
                  child: Text(message, style: TextStyle(fontSize: 14.sp, color: Colors.black87)),
                ),
                SizedBox(height: 4.h),
                Text(time, style: TextStyle(fontSize: 10.sp, color: Colors.grey)),
              ],
            ),
          ),
          SizedBox(width: 40.w),
        ],
      ),
    );
  }

  Widget _buildMyMessage({required String message, required String time, required String imagePath}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SizedBox(width: 40.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: const Color(0xFF7B61FF),
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(15.r), bottomLeft: Radius.circular(15.r), bottomRight: Radius.circular(15.r)),
                  ),
                  child: Text(message, style: TextStyle(fontSize: 14.sp, color: Colors.white)),
                ),
                SizedBox(height: 4.h),
                Text(time, style: TextStyle(fontSize: 10.sp, color: Colors.grey)),
              ],
            ),
          ),
          SizedBox(width: 10.w),
          CircleAvatar(radius: 18.r, backgroundImage: AssetImage(imagePath)),
        ],
      ),
    );
  }
}