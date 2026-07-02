import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/theme/app_theme.dart';
import 'screens/login_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/essay_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

   await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const RepertaApp());
}

class RepertaApp extends StatelessWidget {
  const RepertaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Reperta+',
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
      routes: {

"/essay": (context) => const EssayScreen(),

"/editProfile": (context) => const EditProfileScreen(),

},
    );
  }
}
