import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pradhul_test/bloc/auth/auth_bloc.dart';
import 'package:pradhul_test/bloc/user/user_bloc.dart';
import 'package:pradhul_test/core/constants/app_assets.dart';
import 'package:pradhul_test/core/theme/app_colors.dart';
import 'package:pradhul_test/firebase_options.dart';
import 'package:pradhul_test/repository/user_repository.dart';
import 'package:pradhul_test/service/google_auth_service.dart';
import 'package:pradhul_test/view/auth/login_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const TotalXApp());
}

class TotalXApp extends StatelessWidget {
  const TotalXApp({super.key, this.home, this.skipPreload = false});

  final Widget? home;
  final bool skipPreload;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => UserBloc(UserRepository())),
        BlocProvider(create: (_) => AuthBloc(GoogleAuthService())),
      ],
      child: ScreenUtilInit(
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
            home: skipPreload ? child : _AssetPrecacher(child: child!),
          );
        },
        child: home ?? const LoginScreen(),
      ),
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
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_started) {
      _started = true;
      AppAssets.precacheAll(context);
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
