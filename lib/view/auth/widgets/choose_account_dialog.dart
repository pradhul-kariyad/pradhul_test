import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pradhul_test/bloc/auth/auth_bloc.dart';
import 'package:pradhul_test/bloc/auth/auth_event.dart';
import 'package:pradhul_test/core/constants/app_assets.dart';
import 'package:pradhul_test/core/theme/app_colors.dart';

class ChooseAccountDialog extends StatefulWidget {
  const ChooseAccountDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.72),
      builder: (_) => const ChooseAccountDialog(),
    );
  }

  @override
  State<ChooseAccountDialog> createState() => _ChooseAccountDialogState();
}

class _ChooseAccountDialogState extends State<ChooseAccountDialog> {
  String? _demoNotice;

  static const List<({String name, String email, String avatar})> _accounts = [
    (
      name: 'Jaseel Rahman',
      email: 'exampleexample@gmail.com',
      avatar: AppAssets.avatarJaseel,
    ),
    (
      name: 'Anshaf MK',
      email: 'exampleexample@gmail.com',
      avatar: AppAssets.avatarAnshaf,
    ),
    (
      name: 'Sidhu Ramu',
      email: 'exampleexample@gmail.com',
      avatar: AppAssets.avatarSidhu,
    ),
  ];

  void _onDemoAccountTap(String name) {
    setState(() {
      _demoNotice =
          '$name is a demo account. Please tap "Add Another Account" to sign in.';
    });
  }

  void _onAddAnotherAccount() {
    Navigator.of(context).pop();
    context.read<AuthBloc>().add(const GoogleSignInEvent());
  }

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
                onTap: () => _onDemoAccountTap(account.name),
                borderRadius: BorderRadius.circular(8.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  child: Row(
                    children: [
                      ClipOval(
                        child: Image.asset(
                          account.avatar,
                          width: 36.w,
                          height: 36.w,
                          fit: BoxFit.cover,
                          gaplessPlayback: true,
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
                                  alpha: 0.5,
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
              onTap: _onAddAnotherAccount,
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
            if (_demoNotice != null) ...[
              SizedBox(height: 6.h),
              Text(
                _demoNotice!,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w500,
                  fontSize: 11.sp,
                  height: 1.4,
                  color: Colors.red.shade700,
                ),
              ),
            ],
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
