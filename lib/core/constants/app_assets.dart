import 'package:material_ui/material_ui.dart';

class AppAssets {
  AppAssets._();

  static const String objectsIllustration = 'assets/images/objects.png';
  static const String googleIcon = 'assets/images/flat-color-icons_google.png';
  static const String userCirclePlus = 'assets/images/user_circle_plus.png';
  static const String mapsAndFlags = 'assets/images/maps_and_flags.png';
  static const String magnifyingGlass = 'assets/images/magnifying_glass.png';
  static const String vectorPlus = 'assets/images/vector_plus.png';
  static const String vectorFilter = 'assets/images/vector_filter.png';
  static const String userPlaceholder = 'assets/images/user_placeholder.png';
  static const String ellipse48 = 'assets/images/ellipse_48.png';
  static const String avatarJaseel = 'assets/images/avatar_jaseel.png';
  static const String avatarAnshaf = 'assets/images/avatar_anshaf.png';
  static const String avatarSidhu = 'assets/images/avatar_sidhu.png';

  static const List<String> all = [
    objectsIllustration,
    googleIcon,
    userCirclePlus,
    mapsAndFlags,
    magnifyingGlass,
    vectorPlus,
    vectorFilter,
    userPlaceholder,
    ellipse48,
    avatarJaseel,
    avatarAnshaf,
    avatarSidhu,
  ];

  static Future<void> precacheStartup(BuildContext context) async {
    await Future.wait([
      precacheImage(const AssetImage(objectsIllustration), context),
      precacheImage(const AssetImage(googleIcon), context),
    ]);
  }

  static Future<void> precacheHome(BuildContext context) async {
    await Future.wait([
      precacheImage(const AssetImage(mapsAndFlags), context),
      precacheImage(const AssetImage(magnifyingGlass), context),
      precacheImage(const AssetImage(vectorFilter), context),
      precacheImage(const AssetImage(vectorPlus), context),
    ]);
  }

  static Future<void> precacheAll(BuildContext context) async {
    await Future.wait(
      all.map((path) => precacheImage(AssetImage(path), context)),
    );
  }
}
