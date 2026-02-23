import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:david_nlm_orderid/core/constansts/color_manger.dart';

class CustomMultiSelectDropdown extends StatefulWidget {
  final List<String> items;
  final String hint;
  final Color? color;

  const CustomMultiSelectDropdown({super.key, required this.items, this.hint = "Select", this.color});
  const CustomMultiSelectDropdown({
    super.key,
    required this.items,
    this.hint = "Location",
  });

  @override
  State<CustomMultiSelectDropdown> createState() =>
      _CustomMultiSelectDropdownState();
}

class _CustomMultiSelectDropdownState
    extends State<CustomMultiSelectDropdown> {
  final List<String> selectedItems = [];

  @override
  Widget build(BuildContext context) {
    String displayText = selectedItems.isEmpty ? widget.hint : selectedItems.join(", ");

    return Container(
      padding: EdgeInsets.symmetric(horizontal:12.w, vertical:5.h),
      decoration: BoxDecoration(
        color: widget.color ?? ColorManager.normal25,
        borderRadius: BorderRadius.circular(12.r),
  void _openMultiSelect() async {
    final result = await showModalBottomSheet<List<String>>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) {
        List<String> tempSelected = List.from(selectedItems);

        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Operated Services ",
                    style: TextStyle(
                        fontSize: 18.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16.h),
                  ...widget.items.map((item) {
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
                          Navigator.pop(context, tempSelected);
                        });
                      },
                    );
                  }).toList(),
                ],
              ),
            );
          },
        );
      },
    );

    if (result != null) {
      setState(() {
        selectedItems
          ..clear()
          ..addAll(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    String displayText = selectedItems.isEmpty
        ? widget.hint
        : selectedItems.join(", ");

    return GestureDetector(
      onTap: _openMultiSelect,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: ColorManager.normal25,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: ColorManager.black200),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                displayText,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(Icons.keyboard_arrow_down),
          ],
        ),
      ),
    );
  }
}