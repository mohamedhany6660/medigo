import 'package:flutter/material.dart';
import 'package:medigo/core/constant/app_color.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FilterBottomSheet extends StatefulWidget {
  final String? specialty;
  final double? initialMinPrice;
  final double? initialMaxPrice;
  final int? initialRating;
  final int? initialAvailability;
  final int? initialConsultationType;
  final int? initialExperience;
  final int? initialGender;

  const FilterBottomSheet({
    super.key,
    this.specialty,
    this.initialMinPrice,
    this.initialMaxPrice,
    this.initialRating,
    this.initialAvailability,
    this.initialConsultationType,
    this.initialExperience,
    this.initialGender,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late RangeValues _priceRange;
  int? _selectedRating;

  int? _selectedAvailability;
  int? _selectedConsultationType;
  int? _selectedExperience;
  int? _selectedGender;

  final List<String> _availability = ["Tomorrow", "Today", "Next Week"];
  final List<String> _consultationTypes = ["Video call", "Audio call", "In Person"];
  final List<String> _experience = ["1-2 years", "3-5 years", "5+ years", "10+ years"];
  final List<String> _gender = ["Male", "Female"];

  @override
  void initState() {
    super.initState();
    _priceRange = RangeValues(
      widget.initialMinPrice ?? 50.0,
      widget.initialMaxPrice ?? 500.0,
    );
    _selectedRating = widget.initialRating;
    _selectedAvailability = widget.initialAvailability;
    _selectedConsultationType = widget.initialConsultationType;
    _selectedExperience = widget.initialExperience;
    _selectedGender = widget.initialGender;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.r),
          topRight: Radius.circular(30.r),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            "Filter - ${widget.specialty ?? "Doctors"}",
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 24.h),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSection(
                    title: "Availability",
                    child: _buildChips(_availability, _selectedAvailability, (index) {
                      setState(() => _selectedAvailability = index);
                    }),
                  ),
                  _buildSection(
                    title: "Consultation Type",
                    child: _buildChips(_consultationTypes, _selectedConsultationType, (index) {
                      setState(() => _selectedConsultationType = index);
                    }),
                  ),
                  _buildSection(
                    title: "Fee / Price",
                    child: Column(
                      children: [
                        RangeSlider(
                          values: _priceRange,
                          min: 50,
                          max: 500,
                          activeColor: AppColor.primary,
                          onChanged: (values) {
                            setState(() {
                              _priceRange = values;
                            });
                          },
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("\$ ${_priceRange.start.round()}", style: TextStyle(fontSize: 14.sp)),
                            Text("\$ ${_priceRange.end.round()}", style: TextStyle(fontSize: 14.sp)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  _buildSection(
                    title: "Doctor Rating",
                    child: Row(
                      children: List.generate(5, (index) {
                        return IconButton(
                          icon: Icon(
                            index < (_selectedRating ?? 0)
                                ? Icons.star_rounded
                                : Icons.star_outline_rounded,
                            color: AppColor.yellow,
                            size: 32.sp,
                          ),
                          onPressed:
                              () => setState(() => _selectedRating = index + 1),
                        );
                      }),
                    ),
                  ),
                  _buildSection(
                    title: "Experience",
                    child: _buildChips(_experience, _selectedExperience, (index) {
                      setState(() => _selectedExperience = index);
                    }),
                  ),
                  _buildSection(
                    title: "Gender",
                    child: _buildChips(_gender, _selectedGender, (index) {
                      setState(() => _selectedGender = index);
                    }),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 24.h),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _priceRange = const RangeValues(50, 500);
                      _selectedRating = null;
                      _selectedAvailability = null;
                      _selectedConsultationType = null;
                      _selectedExperience = null;
                      _selectedGender = null;
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text("Clear", style: TextStyle(fontSize: 16.sp, color: AppColor.primary)),
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context, {
                      'min_price': _priceRange.start,
                      'max_price': _priceRange.end,
                      'rating': _selectedRating?.toDouble(),
                      'availability': _selectedAvailability,
                      'consultation_type': _selectedConsultationType,
                      'experience': _selectedExperience,
                      'gender': _selectedGender,
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primary,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    "Filter",
                    style: TextStyle(color: Colors.white, fontSize: 16.sp),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 24.0.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12.h),
          child,
        ],
      ),
    );
  }

  Widget _buildChips(List<String> items, int? selectedIndex, Function(int) onSelected) {
    return Wrap(
      spacing: 12.w,
      runSpacing: 12.h,
      children: List.generate(items.length, (index) {
        final isSelected = index == selectedIndex;
        return GestureDetector(
          onTap: () => onSelected(index),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: isSelected ? AppColor.primary : Colors.white,
              borderRadius: BorderRadius.circular(24.r),
              border: Border.all(
                color: isSelected ? AppColor.primary : Colors.grey.shade300,
              ),
            ),
            child: Text(
              items[index],
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey.shade600,
                fontSize: 14.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        );
      }),
    );
  }
}

