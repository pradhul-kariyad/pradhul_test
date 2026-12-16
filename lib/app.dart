import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:total_xtest/bloc/auth/auth_bloc.dart';
import 'package:total_xtest/bloc/user/user_bloc.dart';
import 'package:total_xtest/core/theme/app_colors.dart';
import 'package:total_xtest/core/widgets/asset_precacher.dart';
import 'package:total_xtest/core/widgets/connectivity_banner.dart';
import 'package:total_xtest/repository/user_repository.dart';
import 'package:total_xtest/service/google_auth_service.dart';
import 'package:total_xtest/view/auth/login_screen.dart';
import 'package:total_xtest/view/home/home_screen.dart';

class TotalXApp extends StatelessWidget {
  const TotalXApp({super.key, this.home, this.skipPreload = false});

  final Widget? home;
  final bool skipPreload;

  bool get _isLoggedIn =>
      Firebase.apps.isNotEmpty && FirebaseAuth.instance.currentUser != null;

  Widget get _initialScreen =>
      _isLoggedIn ? const HomeScreen() : const LoginScreen();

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
            builder: (context, appChild) {
              if (skipPreload || appChild == null) {
                return appChild ?? const SizedBox();
              }
              return ConnectivityBanner(child: appChild);
            },
            home: skipPreload
                ? child
                : AssetPrecacher(
                    isHome: home == null && _isLoggedIn,
                    child: child!,
                  ),
          );
        },
        child: home ?? _initialScreen,
      ),
    );
  }
}
