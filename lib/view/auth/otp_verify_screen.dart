import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pinput/pinput.dart';
import 'package:pradhul_test/core/constants/app_assets.dart';
import 'package:pradhul_test/core/theme/app_colors.dart';
import 'package:pradhul_test/view/home/home_screen.dart';

class OtpVerifyScreen extends StatefulWidget {
  const OtpVerifyScreen({
    super.key,
    required this.phoneNumber,
  });

  final String phoneNumber;

  @override
  State<OtpVerifyScreen> createState() => _OtpVerifyScreenState();
}

class _OtpVerifyScreenState extends State<OtpVerifyScreen> {
  final _pinController = TextEditingController();
  bool _isCodeComplete = false;

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  String _formatMaskedPhone(String raw) {
    final parts = raw.trim().split(RegExp(r'\s+'));
    final code = parts.isNotEmpty && parts.first.startsWith('+')
        ? parts.first
        : '+1';
    final numberDigits = (parts.length > 1 ? parts.sublist(1).join() : raw)
        .replaceAll(RegExp(r'\D'), '');
    if (numberDigits.length >= 4) {
      final last4 = numberDigits.substring(numberDigits.length - 4);
      return '$code (•••) •••-$last4.';
    }
    return '+1 (•••) •••-0148.';
  }

  void _onVerify() {
    if (!_isCodeComplete) return;
    Navigator.of(context).pushAndRemoveUntil(
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => const HomeScreen(),
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 45.w,
      height: 54.h,
      textStyle: GoogleFonts.inter(
        fontWeight: FontWeight.w600,
        fontSize: 18.sp,
        color: AppColors.authHeading,
      ),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: AppColors.pinputBorder,
          width: 1.w,
        ),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      width: 47.w,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: AppColors.authAccentBlue,
          width: 2.w,
        ),
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: 44.w,
                      height: 44.w,
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: AppColors.backButtonBorder,
                          width: 1.w,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Image.asset(
                        AppAssets.arrowBack,
                        width: 14.w,
                        height: 14.w,
                        fit: BoxFit.contain,
                        gaplessPlayback: true,
                      ),
                    ),
                  ),
                  Container(
                    constraints: BoxConstraints(minWidth: 91.w),
                    height: 28.h,
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.authPillBg,
                      borderRadius: BorderRadius.circular(99.r),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'STEP 2 OF 2',
                      maxLines: 1,
                      softWrap: false,
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w700,
                        fontSize: 11.sp,
                        height: 16 / 11,
                        letterSpacing: 0.6,
                        color: AppColors.homeAppBarBg,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32.h),
              Container(
                width: 56.w,
                height: 56.w,
                decoration: BoxDecoration(
                  color: AppColors.authPillBg,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                alignment: Alignment.center,
                child: Image.asset(
                  AppAssets.smsMessage,
                  width: 28.w,
                  height: 28.w,
                  fit: BoxFit.contain,
                  gaplessPlayback: true,
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                'Enter verification code',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w700,
                  fontSize: 28.sp,
                  height: 34 / 28,
                  letterSpacing: -0.65,
                  color: AppColors.authHeading,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                'We sent a 6-digit code to',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w400,
                  fontSize: 15.sp,
                  height: 22 / 15,
                  color: AppColors.authSubtitle,
                ),
              ),
              Text(
                _formatMaskedPhone(widget.phoneNumber),
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  fontSize: 15.sp,
                  height: 22 / 15,
                  color: AppColors.authHeading,
                ),
              ),
              SizedBox(height: 14.h),
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Text(
                  'Edit number',
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                    height: 20 / 14,
                    color: AppColors.authAccentBlue,
                  ),
                ),
              ),
              SizedBox(height: 28.h),
              Text(
                '6-digit code',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  fontSize: 14.sp,
                  height: 20 / 14,
                  color: AppColors.authHeading,
                ),
              ),
              SizedBox(height: 10.h),
              Pinput(
                length: 6,
                controller: _pinController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                defaultPinTheme: defaultPinTheme,
                focusedPinTheme: focusedPinTheme,
                submittedPinTheme: defaultPinTheme,
                separatorBuilder: (_) => SizedBox(width: 8.w),
                onChanged: (value) {
                  final complete = value.length == 6;
                  if (complete != _isCodeComplete) {
                    setState(() => _isCodeComplete = complete);
                  }
                },
              ),
              SizedBox(height: 22.h),
              SizedBox(
                width: 312.w,
                height: 52.h,
                child: ElevatedButton(
                  onPressed: _isCodeComplete ? _onVerify : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.homeAppBarBg,
                    disabledBackgroundColor: AppColors.verifyDisabledBg,
                    foregroundColor: AppColors.background,
                    disabledForegroundColor: AppColors.verifyDisabledText,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    'Verify code',
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      fontSize: 15.sp,
                      height: 20 / 15,
                      color: _isCodeComplete
                          ? AppColors.background
                          : AppColors.verifyDisabledText,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Didn’t get a code? ',
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                      height: 20 / 14,
                      color: AppColors.authSubtitle,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      'Resend code',
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w600,
                        fontSize: 14.sp,
                        height: 20 / 14,
                        color: AppColors.authAccentBlue,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}
