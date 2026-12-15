import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pradhul_test/bloc/user/user_state.dart';
import 'package:pradhul_test/core/theme/app_colors.dart';

class SortBottomSheet extends StatefulWidget {
  const SortBottomSheet({
    super.key,
    this.initialFilter = AgeFilter.all,
  });

  final AgeFilter initialFilter;

  static Future<AgeFilter?> show(
    BuildContext context, {
    AgeFilter initialFilter = AgeFilter.all,
  }) {
    return showModalBottomSheet<AgeFilter>(
      context: context,
      backgroundColor: AppColors.background,
      barrierColor: Colors.black.withValues(alpha: 0.72),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (_) => SortBottomSheet(initialFilter: initialFilter),
    );
  }

  @override
  State<SortBottomSheet> createState() => _SortBottomSheetState();
}

class _SortBottomSheetState extends State<SortBottomSheet> {
  late AgeFilter _selectedFilter;

  @override
  void initState() {
    super.initState();
    _selectedFilter = widget.initialFilter;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 24.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sort',
              style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w600,
                fontSize: 14.sp,
                height: 1.0,
                color: AppColors.black,
              ),
            ),
            SizedBox(height: 18.h),
            for (final filter in AgeFilter.values) ...[
              InkWell(
                onTap: () {
                  setState(() => _selectedFilter = filter);
                  Navigator.of(context).pop(filter);
                },
                borderRadius: BorderRadius.circular(8.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: Row(
                    children: [
                      Container(
                        width: 20.w,
                        height: 20.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.background,
                          border: Border.all(
                            color: _selectedFilter == filter
                                ? AppColors.linkBlue
                                : AppColors.cancelButtonBg,
                            width: _selectedFilter == filter ? 5.w : 1.w,
                          ),
                        ),
                      ),
                      SizedBox(width: 14.w),
                      Text(
                        filter.label,
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.w500,
                          fontSize: 12.sp,
                          height: 1.0,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (filter != AgeFilter.values.last) SizedBox(height: 6.h),
            ],
          ],
        ),
      ),
    );
  }
}
