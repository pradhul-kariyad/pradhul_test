import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pradhul_test/core/constants/app_assets.dart';
import 'package:pradhul_test/core/theme/app_colors.dart';
import 'package:pradhul_test/view/auth/otp_verify_screen.dart';

class MobileLoginScreen extends StatefulWidget {
  const MobileLoginScreen({super.key});

  @override
  State<MobileLoginScreen> createState() => _MobileLoginScreenState();
}

class _MobileLoginScreenState extends State<MobileLoginScreen> {
  final _phoneController = TextEditingController();
  String _countryCode = '+1';

  static const List<String> _countryCodes = ['+1', '+91'];

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Log in',
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      height: 22 / 16,
                      color: AppColors.authHeading,
                    ),
                  ),
                  Container(
                    constraints: BoxConstraints(minWidth: 90.w),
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
                      'STEP 1 OF 2',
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
              SizedBox(height: 36.h),
              Container(
                width: 56.w,
                height: 56.w,
                decoration: BoxDecoration(
                  color: AppColors.authPillBg,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                alignment: Alignment.center,
                child: Image.asset(
                  AppAssets.mobilePhone,
                  width: 24.w,
                  height: 24.w,
                  fit: BoxFit.contain,
                  gaplessPlayback: true,
                ),
              ),
              SizedBox(height: 20.h),
              SizedBox(
                width: 312.w,
                child: Text(
                  'Enter your mobile\nnumber',
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w700,
                    fontSize: 28.sp,
                    height: 34 / 28,
                    letterSpacing: -0.65,
                    color: AppColors.authHeading,
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              SizedBox(
                width: 312.w,
                child: Text(
                  'We’ll text you a 6-digit code to log in.',
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w400,
                    fontSize: 15.sp,
                    height: 22 / 15,
                    color: AppColors.authSubtitle,
                  ),
                ),
              ),
              SizedBox(height: 28.h),
              Text(
                'Mobile number',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  fontSize: 14.sp,
                  height: 20 / 14,
                  color: AppColors.authHeading,
                ),
              ),
              SizedBox(height: 8.h),
              Container(
                width: 312.w,
                height: 54.h,
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: AppColors.authDivider,
                    width: 1.w,
                  ),
                ),
                child: Row(
                  children: [
                    PopupMenuButton<String>(
                      initialValue: _countryCode,
                      onSelected: (value) =>
                          setState(() => _countryCode = value),
                      itemBuilder: (context) => _countryCodes
                          .map(
                            (code) => PopupMenuItem<String>(
                              value: code,
                              child: Text(code),
                            ),
                          )
                          .toList(),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _countryCode,
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontSize: 15.sp,
                              height: 22 / 15,
                              color: AppColors.authHeading,
                            ),
                          ),
                          SizedBox(width: 6.w),
                          Image.asset(
                            AppAssets.countryChevron,
                            width: 12.w,
                            height: 12.w,
                            fit: BoxFit.contain,
                            gaplessPlayback: true,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Container(
                      width: 1.w,
                      height: 22.h,
                      color: AppColors.authDivider,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w400,
                          fontSize: 15.sp,
                          height: 22 / 15,
                          color: AppColors.authHeading,
                        ),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                          hintText: '(555) 000-0000',
                          hintStyle: GoogleFonts.inter(
                            fontWeight: FontWeight.w400,
                            fontSize: 15.sp,
                            height: 22 / 15,
                            color: AppColors.authHint,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              SizedBox(
                width: 312.w,
                height: 52.h,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).push(
                    PageRouteBuilder<void>(
                      pageBuilder: (_, _, _) => OtpVerifyScreen(
                        phoneNumber:
                            '$_countryCode ${_phoneController.text.trim()}',
                      ),
                      transitionDuration: Duration.zero,
                      reverseTransitionDuration: Duration.zero,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.homeAppBarBg,
                    foregroundColor: AppColors.background,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    'Send code',
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      fontSize: 15.sp,
                      height: 20 / 15,
                      color: AppColors.background,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}
