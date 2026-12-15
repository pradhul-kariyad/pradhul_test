import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pradhul_test/core/constants/app_assets.dart';
import 'package:pradhul_test/core/theme/app_colors.dart';
import 'package:pradhul_test/view/home/widgets/add_user_dialog.dart';
import 'package:pradhul_test/view/home/widgets/sort_bottom_sheet.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<({String name, int age, Color avatarBg})> _sampleUsers = [
    (name: 'Martin Dokidis', age: 34, avatarBg: Color(0xFFE3EEF8)),
    (name: 'Marilyn Rosser', age: 34, avatarBg: Color(0xFFE8F2EA)),
    (name: 'Cristofer Lipshutz', age: 34, avatarBg: Color(0xFFF5EAE6)),
    (name: 'Wilson Botosh', age: 34, avatarBg: Color(0xFFEDE8F5)),
    (name: 'Anika Saris', age: 34, avatarBg: Color(0xFFF5F0E3)),
    (name: 'Phillip Gouse', age: 34, avatarBg: Color(0xFFE6F0F5)),
    (name: 'Wilson Bergson', age: 34, avatarBg: Color(0xFFF2E8EE)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.homeScaffoldBg,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(69.h),
        child: AppBar(
          backgroundColor: AppColors.homeAppBarBg,
          elevation: 0,
          automaticallyImplyLeading: false,
          titleSpacing: 16.w,
          toolbarHeight: 69.h,
          title: Row(
            children: [
              Image.asset(
                AppAssets.mapsAndFlags,
                width: 18.w,
                height: 18.w,
                fit: BoxFit.contain,
                gaplessPlayback: true,
              ),
              SizedBox(width: 6.w),
              Text(
                'Nilambur',
                style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                  height: 1.0,
                  color: AppColors.background,
                ),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 14.h),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 44.h,
                    child: TextFormField(
                      style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.w400,
                        fontSize: 13.sp,
                        height: 1.0,
                        color: AppColors.black,
                      ),
                      decoration: InputDecoration(
                        hintText: 'search by name',
                        hintStyle: GoogleFonts.montserrat(
                          fontWeight: FontWeight.w400,
                          fontSize: 13.sp,
                          height: 1.0,
                          color: AppColors.black.withValues(alpha: 0.45),
                        ),
                        prefixIcon: Padding(
                          padding: EdgeInsets.all(12.w),
                          child: Image.asset(
                            AppAssets.magnifyingGlass,
                            width: 18.w,
                            height: 18.w,
                            fit: BoxFit.contain,
                            gaplessPlayback: true,
                          ),
                        ),
                        filled: true,
                        fillColor: AppColors.homeScaffoldBg,
                        contentPadding: EdgeInsets.symmetric(vertical: 12.h),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24.r),
                          borderSide: BorderSide(
                            color: AppColors.searchBorder,
                            width: 1.w,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24.r),
                          borderSide: BorderSide(
                            color: AppColors.black,
                            width: 1.w,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                GestureDetector(
                  onTap: () => SortBottomSheet.show(context),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: Image.asset(
                      AppAssets.vectorFilter,
                      width: 34.w,
                      height: 34.w,
                      fit: BoxFit.cover,
                      gaplessPlayback: true,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Text(
              'Users Lists',
              style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w600,
                fontSize: 14.sp,
                height: 1.0,
                color: AppColors.black,
              ),
            ),
            SizedBox(height: 8.h),
              ],
            ),
          ),
            Expanded(
              child: ListView.separated(
                itemCount: _sampleUsers.length,
                padding: EdgeInsets.fromLTRB(12.w, 4.h, 12.w, 84.h),
                separatorBuilder: (context, index) => SizedBox(height: 10.h),
                itemBuilder: (context, index) {
                  final user = _sampleUsers[index];
                  return Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 12.h,
                    ),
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
                        CircleAvatar(
                          radius: 26.r,
                          backgroundColor: user.avatarBg,
                          child: Icon(
                            Icons.person,
                            size: 26.sp,
                            color: AppColors.textPrimary.withValues(alpha: 0.7),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.name,
                              style: GoogleFonts.montserrat(
                                fontWeight: FontWeight.w600,
                                fontSize: 13.sp,
                                height: 1.0,
                                color: AppColors.black,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              'Age: ${user.age}',
                              style: GoogleFonts.montserrat(
                                fontWeight: FontWeight.w500,
                                fontSize: 12.sp,
                                height: 1.0,
                                color: AppColors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
        ],
      ),
      floatingActionButton: SizedBox(
        width: 56.w,
        height: 56.w,
        child: FloatingActionButton(
          onPressed: () => AddUserDialog.show(context),
          backgroundColor: AppColors.homeAppBarBg,
          shape: const CircleBorder(),
          elevation: 4,
          child: Image.asset(
            AppAssets.vectorPlus,
            width: 18.w,
            height: 18.w,
            fit: BoxFit.contain,
            gaplessPlayback: true,
          ),
        ),
      ),
    );
  }
}
