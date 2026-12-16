import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:total_xtest/bloc/auth/auth_bloc.dart';
import 'package:total_xtest/bloc/auth/auth_state.dart';
import 'package:total_xtest/core/constants/app_assets.dart';
import 'package:total_xtest/core/theme/app_colors.dart';
import 'package:total_xtest/view/auth/widgets/choose_account_dialog.dart';
import 'package:total_xtest/view/home/home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.authenticated) {
          Navigator.of(context).pushReplacement(
            PageRouteBuilder<void>(
              pageBuilder: (_, _, _) => const HomeScreen(),
              transitionDuration: Duration.zero,
              reverseTransitionDuration: Duration.zero,
            ),
          );
        } else if (state.status == AuthStatus.error &&
            state.errorMessage != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(state.errorMessage!)));
        }
      },
      builder: (context, state) {
        final isLoading = state.status == AuthStatus.loading;

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: AppColors.black,
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.dark,
          ),
          child: Scaffold(
            backgroundColor: AppColors.background,
            body: Column(
              children: [
                Container(
                  width: double.infinity,
                  height: MediaQuery.paddingOf(context).top,
                  color: AppColors.black,
                ),
                Expanded(
                  child: SafeArea(
                    top: false,
                    child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 36.h),
                    Text(
                      'Login or create an Account',
                      style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.w600,
                        fontSize: 18.sp,
                        height: 1.0,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 52.h),
                    Center(
                      child: Column(
                        children: [
                          Text(
                            'Welcome',
                            style: GoogleFonts.montserrat(
                              fontWeight: FontWeight.w600,
                              fontSize: 26.sp,
                              height: 1.2,
                              color: AppColors.brandBlue,
                            ),
                          ),
                          Text(
                            'TOTAL-X',
                            style: GoogleFonts.montserrat(
                              fontWeight: FontWeight.w600,
                              fontSize: 29.sp,
                              height: 1.2,
                              color: AppColors.brandBlue,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 36.h),
                    Center(
                      child: Image.asset(
                        AppAssets.objectsIllustration,
                        width: 292.w,
                        fit: BoxFit.contain,
                        gaplessPlayback: true,
                      ),
                    ),
                    SizedBox(height: 82.h),
                    SizedBox(
                      width: 328.w,
                      height: 48.h,
                      child: OutlinedButton(
                        onPressed: isLoading
                            ? null
                            : () => ChooseAccountDialog.show(context),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: AppColors.background,
                          side: BorderSide(
                            color: AppColors.buttonBorder,
                            width: 1.w,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                        ),
                        child: isLoading
                            ? SizedBox(
                                width: 16.w,
                                height: 16.w,
                                child: CircularProgressIndicator(
                                  strokeWidth: 1.8.w,
                                  color: AppColors.buttonBorder,
                                ),
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    AppAssets.googleIcon,
                                    width: 22.w,
                                    height: 22.w,
                                    gaplessPlayback: true,
                                  ),
                                  SizedBox(width: 14.w),
                                  Flexible(
                                    child: Text(
                                      'Continue With Google',
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14.sp,
                                        height: 1.0,
                                        color: AppColors.black,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                    SizedBox(height: 14.h),
                    RichText(
                      text: TextSpan(
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.w600,
                          fontSize: 11.sp,
                          height: 1.4,
                          color: AppColors.black,
                        ),
                        children: [
                          const TextSpan(
                            text: 'By Continuing, I agree to TotalX’s ',
                          ),
                          TextSpan(
                            text: 'Terms and condition',
                            style: GoogleFonts.montserrat(
                              fontWeight: FontWeight.w600,
                              fontSize: 11.sp,
                              color: AppColors.linkBlue,
                            ),
                            recognizer: TapGestureRecognizer()..onTap = () {},
                          ),
                          const TextSpan(text: ' & '),
                          TextSpan(
                            text: 'privacy policy',
                            style: GoogleFonts.montserrat(
                              fontWeight: FontWeight.w600,
                              fontSize: 11.sp,
                              color: AppColors.linkBlue,
                            ),
                            recognizer: TapGestureRecognizer()..onTap = () {},
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 28.h),
                  ],
                ),
              ),
            ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
