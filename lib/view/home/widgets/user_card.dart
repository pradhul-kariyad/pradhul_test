import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:total_xtest/core/theme/app_colors.dart';
import 'package:total_xtest/model/user_model.dart';

class UserCard extends StatefulWidget {
  const UserCard({super.key, required this.user});

  final UserModel user;

  @override
  State<UserCard> createState() => _UserCardState();
}

class _UserCardState extends State<UserCard> {
  Uint8List? _cachedImageBytes;

  @override
  void initState() {
    super.initState();
    _cachedImageBytes = _decodeImage(widget.user.imageBase64);
  }

  @override
  void didUpdateWidget(covariant UserCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.user.imageBase64 != widget.user.imageBase64) {
      _cachedImageBytes = _decodeImage(widget.user.imageBase64);
    }
  }

  Uint8List? _decodeImage(String base64Str) {
    if (base64Str.isEmpty) return null;
    try {
      return base64Decode(base64Str);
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
    final user = widget.user;
    final imageBytes = _cachedImageBytes;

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
