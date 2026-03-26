import 'package:flutter/material.dart';
import 'package:medigo/core/constant/app_color.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SortBottomSheet extends StatefulWidget {
  final String selectedSort;
  final Function(String) onSortSelected;
  final VoidCallback onFilterPressed;

  const SortBottomSheet({
    super.key,
    required this.selectedSort,
    required this.onSortSelected,
    required this.onFilterPressed,
  });

  @override
  State<SortBottomSheet> createState() => _SortBottomSheetState();
}

class _SortBottomSheetState extends State<SortBottomSheet> {
  late String _currentSort;

  final List<String> _options = [
    "Full Name (A-Z)",
    "Experience (High -> Low)",
    "Rating (High -> Low)",
    "Fee (Low -> High)",
    "Availability",
  ];

  @override
  void initState() {
    super.initState();
    _currentSort = widget.selectedSort;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.r),
          topRight: Radius.circular(24.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            "Sort by",
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12.h),
          Divider(color: Colors.grey.shade200),
          SizedBox(height: 8.h),
          ..._options.map((option) {
            final isSelected = _currentSort == option;
            return InkWell(
              onTap: () {
                setState(() {
                  _currentSort = option;
                });
                widget.onSortSelected(option);
              },
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 12.0.h),
                child: Row(
                  children: [
                    Container(
                      width: 22.w,
                      height: 22.w,
                      decoration: BoxDecoration(
                        color: isSelected ? AppColor.primary : Colors.white,
                        borderRadius: BorderRadius.circular(6.r),
                        border: Border.all(
                          color:
                              isSelected
                                  ? AppColor.primary
                                  : Colors.grey.shade400,
                          width: 1.5,
                        ),
                      ),
                      child:
                          isSelected
                              ? Icon(
                                Icons.check,
                                size: 16.sp,
                                color: Colors.white,
                              )
                              : null,
                    ),
                    SizedBox(width: 16.w),
                    Text(
                      option,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color:
                            isSelected ? Colors.black87 : Colors.grey.shade600,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          SizedBox(height: 24.h),
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    backgroundColor: AppColor.primary.withOpacity(0.15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24.r),
                    ),
                  ),
                  child: const Text(
                    "Clear",
                    style: TextStyle(
                      color: AppColor.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: ElevatedButton(
                  onPressed: widget.onFilterPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primary,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24.r),
                    ),
                  ),
                  child: const Text(
                    "Filter",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
        ],
      ),
    );
  }
}
