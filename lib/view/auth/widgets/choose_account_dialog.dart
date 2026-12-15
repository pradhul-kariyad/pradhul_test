import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pradhul_test/core/constants/app_assets.dart';
import 'package:pradhul_test/core/theme/app_colors.dart';
import 'package:pradhul_test/view/home/home_screen.dart';

class ChooseAccountDialog extends StatelessWidget {
  const ChooseAccountDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.72),
      builder: (_) => const ChooseAccountDialog(),
    );
  }

  static const List<({String name, String email, Color avatarBg})> _accounts = [
    (
      name: 'Jaseel Rahman',
      email: 'exampleexample@gmail.com',
      avatarBg: Color(0xFFE3EEF8),
    ),
    (
      name: 'Anshaf MK',
      email: 'exampleexample@gmail.com',
      avatarBg: Color(0xFFE8F2EA),
    ),
    (
      name: 'Sidhu Ramu',
      email: 'exampleexample@gmail.com',
      avatarBg: Color(0xFFF5EAE6),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.background,
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Choose An Account',
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w400,
                fontSize: 16.sp,
                height: 1.6,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 16.h),
            for (final account in _accounts) ...[
              InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(
                      builder: (_) => const HomeScreen(),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(8.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 18.r,
                        backgroundColor: account.avatarBg,
                        child: Icon(
                          Icons.person,
                          size: 20.sp,
                          color: AppColors.textPrimary.withValues(alpha: 0.7),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              account.name,
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.w400,
                                fontSize: 14.sp,
                                height: 1.6,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Text(
                              account.email,
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.w400,
                                fontSize: 12.sp,
                                height: 1.6,
                                color: AppColors.textPrimary.withValues(
                                  alpha: 0.6,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: 276.w,
                child: Divider(
                  height: 1.h,
                  thickness: 1.h,
                  color: AppColors.textPrimary.withValues(alpha: 0.2),
                ),
              ),
            ],
            InkWell(
              onTap: () => Navigator.of(context).pop(),
              borderRadius: BorderRadius.circular(8.r),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 6.w),
                child: Row(
                  children: [
                    Image.asset(
                      AppAssets.userCirclePlus,
                      width: 22.w,
                      height: 22.w,
                      fit: BoxFit.contain,
                      gaplessPlayback: true,
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      'Add Another Account',
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w400,
                        fontSize: 11.84.sp,
                        height: 1.6,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              'Lorem Ipsum Dolor Sit Amet, Consectetur Adipiscing Elit. '
              'Sed Do Ponnankanni Keerai, Eiusmod Tempor Incididunt '
              'Ut Labore Et Dolore Magna Aliqua. Eiusmod Tempor '
              'Incididunt Ut Labore Et Dolore Magna Aliqua.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w400,
                fontSize: 10.sp,
                height: 1.6,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
