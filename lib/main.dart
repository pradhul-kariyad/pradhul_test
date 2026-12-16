import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:total_xtest/app.dart';
import 'package:total_xtest/firebase/firebase_options.dart';
export 'package:total_xtest/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const TotalXApp());
}
