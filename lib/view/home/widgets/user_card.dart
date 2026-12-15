import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pradhul_test/core/theme/app_colors.dart';
import 'package:pradhul_test/model/user_model.dart';

class UserCard extends StatelessWidget {
  const UserCard({super.key, required this.user});

  final UserModel user;

  Uint8List? _decodeImage() {
    if (user.imageBase64.isEmpty) return null;
    try {
      return base64Decode(user.imageBase64);
    } catch (_) {
      return null;
    }
  }

  Widget _fallbackAvatar() {
    return CircleAvatar(
      radius: 26.r,
      backgroundColor: const Color(0xFFE3EEF8),
      child: Icon(
        Icons.person,
        size: 26.sp,
        color: AppColors.textPrimary.withValues(alpha: 0.7),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final imageBytes = _decodeImage();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.12),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          if (imageBytes != null)
            ClipOval(
              child: Image.memory(
                imageBytes,
                width: 52.r,
                height: 52.r,
                fit: BoxFit.cover,
                gaplessPlayback: true,
                errorBuilder: (context, error, stackTrace) =>
                    _fallbackAvatar(),
              ),
            )
          else
            _fallbackAvatar(),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w600,
                    fontSize: 13.sp,
                    height: 1.0,
                    color: AppColors.black,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  'Age: ${user.age}',
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w500,
                    fontSize: 12.sp,
                    height: 1.0,
                    color: AppColors.black,
                  ),
                ),
                if (user.phone.isNotEmpty) ...[
                  SizedBox(height: 4.h),
                  Text(
                    user.phone,
                    style: GoogleFonts.montserrat(
                      fontWeight: FontWeight.w400,
                      fontSize: 11.sp,
                      height: 1.0,
                      color: AppColors.textPrimary.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
