import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pradhul_test/core/constants/app_assets.dart';
import 'package:pradhul_test/core/theme/app_colors.dart';

class AddUserDialog extends StatefulWidget {
  const AddUserDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.72),
      builder: (_) => const AddUserDialog(),
    );
  }

  @override
  State<AddUserDialog> createState() => _AddUserDialogState();
}

class _AddUserDialogState extends State<AddUserDialog> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.background,
      insetPadding: EdgeInsets.symmetric(horizontal: 12.w),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add A New User',
                style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w600,
                  fontSize: 13.sp,
                  height: 23 / 13,
                  color: AppColors.black,
                ),
              ),
              SizedBox(height: 12.h),
              Center(
                child: GestureDetector(
                  onTap: () {},
                  child: SizedBox(
                    width: 84.w,
                    height: 78.w,
                    child: Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.topCenter,
                      children: [
                        Image.asset(
                          AppAssets.userPlaceholder,
                          width: 75.w,
                          height: 75.w,
                          fit: BoxFit.contain,
                          gaplessPlayback: true,
                        ),
                        Positioned(
                          bottom: 0,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.asset(
                                AppAssets.ellipse48,
                                width: 82.w,
                                fit: BoxFit.contain,
                                gaplessPlayback: true,
                              ),
                              Padding(
                                padding: EdgeInsets.only(bottom: 3.h),
                                child: Icon(
                                  Icons.camera_alt_outlined,
                                  size: 16.sp,
                                  color: AppColors.background,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 14.h),
              Padding(
                padding: EdgeInsets.only(left: 4.w),
                child: Text(
                  'Name',
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w400,
                    fontSize: 12.sp,
                    height: 23 / 12,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              SizedBox(height: 6.h),
              _DialogTextField(
                controller: _nameController,
                hintText: 'Sam Curren',
                keyboardType: TextInputType.name,
              ),
              SizedBox(height: 12.h),
              Padding(
                padding: EdgeInsets.only(left: 4.w),
                child: Text(
                  'Age',
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w400,
                    fontSize: 12.sp,
                    height: 23 / 12,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              SizedBox(height: 6.h),
              _DialogTextField(
                controller: _ageController,
                hintText: '43',
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Opacity(
                    opacity: 0.5,
                    child: SizedBox(
                      width: 95.w,
                      height: 28.h,
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.cancelButtonBg,
                          foregroundColor: AppColors.black,
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),
                        child: Text(
                          'Cancel',
                          style: GoogleFonts.montserrat(
                            fontWeight: FontWeight.w500,
                            fontSize: 12.sp,
                            height: 1.0,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  SizedBox(
                    width: 95.w,
                    height: 28.h,
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlue,
                        foregroundColor: AppColors.background,
                        elevation: 0,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      child: Text(
                        'Save',
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.w500,
                          fontSize: 12.sp,
                          height: 1.0,
                          color: AppColors.background,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DialogTextField extends StatelessWidget {
  const _DialogTextField({
    required this.controller,
    required this.hintText,
    required this.keyboardType,
  });

  final TextEditingController controller;
  final String hintText;
  final TextInputType keyboardType;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 323.w,
      height: 44.h,
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        style: GoogleFonts.montserrat(
          fontWeight: FontWeight.w500,
          fontSize: 14.sp,
          height: 1.2,
          color: AppColors.textPrimary,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: GoogleFonts.montserrat(
            fontWeight: FontWeight.w500,
            fontSize: 14.sp,
            height: 1.2,
            color: AppColors.textPrimary,
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(
              color: AppColors.searchBorder.withValues(alpha: 0.3),
              width: 1.w,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(
              color: AppColors.primaryBlue,
              width: 1.w,
            ),
          ),
        ),
      ),
    );
  }
}
