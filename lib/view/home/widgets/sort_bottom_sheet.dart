import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pradhul_test/core/theme/app_colors.dart';

enum SortOption {
  all('All'),
  below25('Age: Below 25'),
  above25('Age: Above 25');

  const SortOption(this.label);
  final String label;
}

class SortBottomSheet extends StatefulWidget {
  const SortBottomSheet({
    super.key,
    this.initialOption = SortOption.all,
  });

  final SortOption initialOption;

  static Future<SortOption?> show(
    BuildContext context, {
    SortOption initialOption = SortOption.all,
  }) {
    return showModalBottomSheet<SortOption>(
      context: context,
      backgroundColor: AppColors.background,
      barrierColor: Colors.black.withValues(alpha: 0.72),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (_) => SortBottomSheet(initialOption: initialOption),
    );
  }

  @override
  State<SortBottomSheet> createState() => _SortBottomSheetState();
}

class _SortBottomSheetState extends State<SortBottomSheet> {
  late SortOption _selectedOption;

  @override
  void initState() {
    super.initState();
    _selectedOption = widget.initialOption;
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
            for (final option in SortOption.values) ...[
              InkWell(
                onTap: () {
                  setState(() => _selectedOption = option);
                  Navigator.of(context).pop(option);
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
                            color: _selectedOption == option
                                ? AppColors.linkBlue
                                : AppColors.cancelButtonBg,
                            width: _selectedOption == option ? 5.w : 1.w,
                          ),
                        ),
                      ),
                      SizedBox(width: 14.w),
                      Text(
                        option.label,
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
              if (option != SortOption.values.last) SizedBox(height: 6.h),
            ],
          ],
        ),
      ),
    );
  }
}
