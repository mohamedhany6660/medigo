import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medigo/core/network/api_client.dart';
import 'package:medigo/features/home/data/datasource/home_datasource.dart';
import 'package:medigo/features/home/data/models/doctor_model.dart';
import 'package:medigo/features/home/presentation/manager/home_cubit/home_cubit.dart';
import 'package:medigo/features/home/presentation/manager/home_cubit/home_state.dart';
import 'package:medigo/features/home/presentation/widgets/custom_search_bar.dart';
import 'package:medigo/features/home/presentation/widgets/doctor_card.dart';
import 'package:medigo/features/home/presentation/widgets/filter_bottom_sheet.dart';
import 'package:medigo/features/home/presentation/widgets/sort_bottom_sheet.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorListScreen extends StatefulWidget {
  final String? specialty;
  const DoctorListScreen({super.key, this.specialty});

  @override
  State<DoctorListScreen> createState() => _DoctorListScreenState();
}

class _DoctorListScreenState extends State<DoctorListScreen> {
  List<DoctorModel> allDoctors = [];
  List<DoctorModel> filteredDoctors = [];
  final TextEditingController searchController = TextEditingController();
  String selectedSort = "Full Name (A-Z)";
  double? _currentMinPrice;
  double? _currentMaxPrice;
  double? _currentMinRating;
  int? _currentAvailability;
  int? _currentConsultationType;
  int? _currentExperience;
  int? _currentGender;

  void _showSortBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (innerContext) => SortBottomSheet(
            selectedSort: selectedSort,
            onSortSelected: (sort) {
              setState(() {
                selectedSort = sort;
                _sortDoctors();
              });
            },
            onFilterPressed: () {
              Navigator.pop(innerContext);
              _showFilterBottomSheet(context);
            },
          ),
    );
  }

  Future<void> _showFilterBottomSheet(BuildContext context) async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (innerContext) => FilterBottomSheet(
        specialty: widget.specialty,
        initialMinPrice: _currentMinPrice,
        initialMaxPrice: _currentMaxPrice,
        initialRating: _currentMinRating?.toInt(),
        initialAvailability: _currentAvailability,
        initialConsultationType: _currentConsultationType,
        initialExperience: _currentExperience,
        initialGender: _currentGender,
      ),
    );

    if (result != null && mounted) {
      setState(() {
        _currentMinPrice = result['min_price'];
        _currentMaxPrice = result['max_price'];
        _currentMinRating = result['rating'];
        _currentAvailability = result['availability'];
        _currentConsultationType = result['consultation_type'];
        _currentExperience = result['experience'];
        _currentGender = result['gender'];
      });
      _fetchFilteredDoctors(context);
    }
  }

  void _fetchFilteredDoctors(BuildContext context) {
    context.read<HomeCubit>().getDoctors(
      name: searchController.text,
      specialty: widget.specialty,
      minPrice: _currentMinPrice,
      maxPrice: _currentMaxPrice,
      minRating: _currentMinRating,
      availability: _currentAvailability,
      consultationType: _currentConsultationType,
      experience: _currentExperience,
      gender: _currentGender,
    );
  }

  void _applyInitialFilters(List<DoctorModel> loadedDoctors) {
    allDoctors = List.from(loadedDoctors);
    _sortDoctors();
  }

  void _sortDoctors() {
    setState(() {
      filteredDoctors = List.from(allDoctors);
      if (selectedSort == "Full Name (A-Z)") {
        filteredDoctors.sort((a, b) => a.name.compareTo(b.name));
      } else if (selectedSort == "Rating (High-Low)") {
        filteredDoctors.sort((a, b) => b.rating.compareTo(a.rating));
      } else if (selectedSort == "Price (Low-High)") {
        filteredDoctors.sort((a, b) => a.price.compareTo(b.price));
      }
    });
  }

  void _filterDoctors(BuildContext context, String query) {
    _fetchFilteredDoctors(context);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (innerContext) => HomeCubit(
        HomeDataSource(apiClient: ApiClient())
      )..getDoctors(specialty: widget.specialty),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.transparent,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.black,
              size: 20.sp,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            widget.specialty ?? "Doctors",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 18.sp,
            ),
          ),
          centerTitle: true,
        ),
        body: BlocConsumer<HomeCubit, HomeState>(
          listener: (context, state) {
            if (state is HomeLoaded) {
              _applyInitialFilters(state.doctors);
            }
          },
          builder: (context, state) {
             if (state is HomeLoading) {
                return const Center(child: CircularProgressIndicator());
             } else if (state is HomeError) {
                return Center(child: Text("Error: ${state.message}"));
              } else if (state is HomeLoaded) {
                return _buildDoctorListContent(context, state);
              }
              return const SizedBox.shrink();
            },
        ),
      ),
    );
  }

  Widget _buildDoctorListContent(BuildContext context, HomeLoaded state) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(24.w),
          child: CustomSearchBar(
            controller: searchController,
            autofocus: widget.specialty == null,
            onChanged: (query) => _filterDoctors(context, query),
            onFilterTap: () => _showFilterBottomSheet(context),
          ),
        ),
        _buildResultHeader(),
        Expanded(
          child: filteredDoctors.isEmpty
              ? _buildEmptyStateFallback()
              : _buildListView(),
        ),
      ],
    );
  }

  Widget _buildResultHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              "${filteredDoctors.length} Found for \"${searchController.text.isEmpty ? (widget.specialty ?? "Doctors") : searchController.text}\"",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16.sp,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          TextButton.icon(
            onPressed: () => _showSortBottomSheet(context),
            icon: Icon(Icons.sort_rounded, size: 18.sp),
            label: Text("Sort by", style: TextStyle(fontSize: 14.sp)),
            style: TextButton.styleFrom(foregroundColor: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildListView() {
    return ListView.separated(
      padding: EdgeInsets.all(24.w),
      itemCount: filteredDoctors.length,
      separatorBuilder: (context, index) => SizedBox(height: 16.h),
      itemBuilder: (context, index) {
        return DoctorCard(doctor: filteredDoctors[index]);
      },
    );
  }

  Widget _buildEmptyStateFallback() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
          child: Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.amber.shade50,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.amber.shade200),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline_rounded, color: Colors.amber.shade800),
                SizedBox(width: 12.w),
                const Expanded(
                  child: Text(
                    "No exact matches found. Check out these other doctors instead:",
                    style: TextStyle(height: 1.4),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.all(24.w),
            itemCount: allDoctors.length,
            separatorBuilder: (context, index) => SizedBox(height: 16.h),
            itemBuilder: (context, index) {
              return DoctorCard(doctor: allDoctors[index]);
            },
          ),
        ),
      ],
    );
  }
}
