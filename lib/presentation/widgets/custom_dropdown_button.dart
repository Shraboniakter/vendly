// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:david_nlm_orderid/core/constansts/color_manger.dart';

class CustomMultiSelectDropdown extends StatefulWidget {
  final List<String> items;
  final String hint;
  final Color? color;
  final Widget? peffixIcon;
  final Color? prefixIconColor;


  const CustomMultiSelectDropdown({
    super.key,
    required this.items,
    this.hint = "Select",
    this.color,
    this.peffixIcon, this.prefixIconColor,
  });

  @override
  State<CustomMultiSelectDropdown> createState() =>
      _CustomMultiSelectDropdownState();
}

class _CustomMultiSelectDropdownState extends State<CustomMultiSelectDropdown> {
  final List<String> selectedItems = [];

  void _openMultiSelect() async {
    List<String> tempSelected = List.from(selectedItems);

    final result = await showModalBottomSheet<List<String>>(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Operated Services",
                    style:
                    TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16.h),

                  ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: 400.h),
                    child: ListView(
                      shrinkWrap: true,
                      children: widget.items.map((item) {
                        final isSelected = tempSelected.contains(item);
                        return CheckboxListTile(
                          value: isSelected,
                          activeColor: ColorManager.purpleShade,
                          title: Text(item),
                          onChanged: (value) {
                            setModalState(() {
                              if (value == true) {
                                tempSelected.add(item);
                              } else {
                                tempSelected.remove(item);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorManager.purpleShade,
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25.r),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context, tempSelected),
                      child: const Text(
                        "Done",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                ],
              ),
            );
          },
        );
      },
    );

    if (result != null) {
      setState(() {
        selectedItems.clear();
        selectedItems.addAll(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    String displayText =
    selectedItems.isEmpty ? widget.hint : selectedItems.join(", ");

    return GestureDetector(
      onTap: _openMultiSelect,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: widget.color ?? ColorManager.normal25,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: ColorManager.black200.withOpacity(0.5),
          ),
        ),
        child: Row(
          children: [
            if (widget.peffixIcon != null) ...[
              IconTheme(
                data: IconThemeData(
                  color: widget.prefixIconColor ?? Colors.grey,
                ),
                child: widget.peffixIcon!,
              ),
              SizedBox(width: 8.w),
            ],

            /// Text Section
            Expanded(
              child: Text(
                displayText,
                style: TextStyle(
                  color: selectedItems.isEmpty ? Colors.grey : Colors.black,
                  fontSize: 14.sp,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),

            const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}