import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:total_xtest/core/constants/app_assets.dart';
import 'package:total_xtest/core/theme/app_colors.dart';
import 'package:total_xtest/core/widgets/shimmer_box.dart';
import 'package:total_xtest/view/home/widgets/user_list_skeleton.dart';

class AssetPrecacher extends StatefulWidget {
  const AssetPrecacher({super.key, required this.child, this.isHome = false});

  final Widget child;
  final bool isHome;

  @override
  State<AssetPrecacher> createState() => _AssetPrecacherState();
}

class _AssetPrecacherState extends State<AssetPrecacher> {
  bool _started = false;
  bool _ready = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_started) {
      _started = true;
      _preload();
    }
  }

  Future<void> _preload() async {
    try {
      GoogleFonts.montserrat();
      GoogleFonts.inter();
      await Future.wait([
        widget.isHome
            ? AppAssets.precacheHome(context)
            : AppAssets.precacheStartup(context),
        GoogleFonts.pendingFonts(),
      ]).timeout(const Duration(seconds: 5));
    } catch (_) {}
    if (!mounted) return;
    setState(() => _ready = true);
    AppAssets.precacheAll(context);
  }

  @override
  Widget build(BuildContext context) {
    if (_ready) return widget.child;
    return widget.isHome
        ? const _HomeStartupSkeleton()
        : const _LoginStartupSkeleton();
  }
}

class _HomeStartupSkeleton extends StatelessWidget {
  const _HomeStartupSkeleton();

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
          title: ShimmerScope(
            child: ShimmerBox(width: 140.w, height: 16.h, radius: 6.r),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShimmerScope(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: ShimmerBox(height: 44.h, radius: 24.r),
                      ),
                      SizedBox(width: 10.w),
                      ShimmerBox(width: 34.w, height: 34.w, radius: 8.r),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  ShimmerBox(width: 90.w, height: 14.h, radius: 4.r),
                  SizedBox(height: 8.h),
                ],
              ),
            ),
          ),
          const Expanded(child: UserListSkeleton()),
        ],
      ),
    );
  }
}

class _LoginStartupSkeleton extends StatelessWidget {
  const _LoginStartupSkeleton();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ShimmerScope(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 18.h),
                ShimmerBox(width: 210.w, height: 22.h, radius: 6.r),
                SizedBox(height: 36.h),
                Center(
                  child: Column(
                    children: [
                      ShimmerBox(width: 120.w, height: 24.h, radius: 6.r),
                      SizedBox(height: 10.h),
                      ShimmerBox(width: 148.w, height: 28.h, radius: 6.r),
                    ],
                  ),
                ),
                SizedBox(height: 36.h),
                Center(
                  child: ShimmerBox(width: 292.w, height: 220.h, radius: 20.r),
                ),
                SizedBox(height: 82.h),
                ShimmerBox(width: 328.w, height: 48.h, radius: 8.r),
                SizedBox(height: 14.h),
                ShimmerBox(width: 280.w, height: 12.h, radius: 4.r),
                SizedBox(height: 6.h),
                ShimmerBox(width: 110.w, height: 12.h, radius: 4.r),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
