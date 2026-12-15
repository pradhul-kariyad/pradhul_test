import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pradhul_test/core/constants/app_assets.dart';
import 'package:pradhul_test/core/theme/app_colors.dart';
import 'package:pradhul_test/view/auth/login_screen.dart';

void main() {
  runApp(const TotalXApp());
}

class TotalXApp extends StatelessWidget {
  const TotalXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 800),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Total-X',
          theme: ThemeData(
            scaffoldBackgroundColor: AppColors.background,
            useMaterial3: true,
          ),
          home: _AssetPrecacher(child: child!),
        );
      },
      child: const LoginScreen(),
    );
  }
}

class _AssetPrecacher extends StatefulWidget {
  const _AssetPrecacher({required this.child});

  final Widget child;

  @override
  State<_AssetPrecacher> createState() => _AssetPrecacherState();
}

class _AssetPrecacherState extends State<_AssetPrecacher> {
  bool _precached = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_precached) {
      _precached = true;
      AppAssets.precacheAll(context);
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
