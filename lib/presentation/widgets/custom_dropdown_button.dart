import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:david_nlm_orderid/core/constansts/color_manger.dart';

class CustomMultiSelectDropdown extends StatefulWidget {
  final List<String> items;
  final String hint;
  final Color? color;

  const CustomMultiSelectDropdown({super.key, required this.items, this.hint = "Select", this.color});

  @override
  State<CustomMultiSelectDropdown> createState() => _CustomMultiSelectDropdownState();
}

class _CustomMultiSelectDropdownState extends State<CustomMultiSelectDropdown> {
  final List<String> selectedItems = [];

  @override
  Widget build(BuildContext context) {
    String displayText = selectedItems.isEmpty ? widget.hint : selectedItems.join(", ");

    return Container(
      padding: EdgeInsets.symmetric(horizontal:12.w, vertical:5.h),
      decoration: BoxDecoration(
        color: widget.color ?? ColorManager.normal25,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          borderRadius:BorderRadius.all(Radius.circular(16.r)),
          alignment: AlignmentDirectional.centerStart,
          menuMaxHeight: 200.h,
          menuWidth: 200.w,

          dropdownColor: Colors.white,
          isExpanded: true,
          hint: Text(displayText),
          icon: Icon(Icons.keyboard_arrow_down),
          items: widget.items.map((item) {
            final isSelected = selectedItems.contains(item);
            return DropdownMenuItem<String>(
              value: item,
              child: StatefulBuilder(
                builder: (context, menuSetState) {
                  return InkWell(
                    onTap: () {
                      menuSetState(() {
                        setState(() {
                          if (isSelected) {
                            selectedItems.remove(item);
                          } else {
                            selectedItems.add(item);
                          }
                        });
                      });
                    },
                    child: Row(
                      children: [
                        Container(
                          width: 20.w,
                          height: 20.h,
                          decoration: BoxDecoration(
                            color: isSelected ? ColorManager.purpleShade : Colors.transparent,
                            borderRadius: BorderRadius.circular(4.r),
                            border: Border.all(color: isSelected ? ColorManager.purpleShade : ColorManager.black200),
                          ),
                          child: isSelected
                              ? Icon(Icons.check, size: 16.sp, color: ColorManager.white)
                              : null,
                        ),
                        SizedBox(width: 8.w),
                        Text(item),
                      ],
                    ),
                  );
                },
              ),
            );
          }).toList(),
          onChanged: (_) {},
        ),
      ),
    );
  }
}
