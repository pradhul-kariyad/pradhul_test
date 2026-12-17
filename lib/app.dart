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

  Widget _wrapPreload(Widget target, {required bool isHome}) {
    return skipPreload
        ? target
        : AssetPrecacher(isHome: isHome, child: target);
  }

  Widget _buildInitialHome() {
    if (home != null) {
      return _wrapPreload(home!, isHome: false);
    }
    if (Firebase.apps.isEmpty) {
      return _wrapPreload(const LoginScreen(), isHome: false);
    }
    return FutureBuilder<User?>(
      future: FirebaseAuth.instance.authStateChanges().first,
      initialData: FirebaseAuth.instance.currentUser,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting &&
            snapshot.data == null) {
          return const Scaffold(backgroundColor: AppColors.background);
        }
        final isLoggedIn = snapshot.data != null;
        return _wrapPreload(
          isLoggedIn ? const HomeScreen() : const LoginScreen(),
          isHome: isLoggedIn,
        );
      },
    );
  }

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
        builder: (context, _) {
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
            home: _buildInitialHome(),
          );
        },
      ),
    );
  }
}
