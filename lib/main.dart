import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/theme/app_theme.dart';
import 'screens/login_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/essay_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/support_screen.dart';
import 'screens/performance_screen.dart';
import 'controllers/theme_controller.dart';
import 'screens/account_screen.dart';
import 'screens/privacy_screen.dart';
import 'screens/help_screen.dart';
import 'screens/about_screen.dart';
import 'screens/auth_gate.dart';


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

class RepertaApp extends StatefulWidget {
  const RepertaApp({super.key});

  static final ThemeController themeController = ThemeController();

  @override
  State<RepertaApp> createState() => _RepertaAppState();
}

class _RepertaAppState extends State<RepertaApp> {
  @override
  void initState() {
    super.initState();

    RepertaApp.themeController.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Reperta+',

      // TEMAS
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: RepertaApp.themeController.themeMode,

      home: const AuthGate(),

      routes: {
        '/essay': (context) => const EssayScreen(),
        '/editProfile': (context) => const EditProfileScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/support': (context) => const SupportScreen(),
        '/performance': (context) => const PerformanceScreen(),
        '/account': (context) => const AccountScreen(),
        '/privacy': (context) => const PrivacyScreen(),
        '/help': (context) => const HelpScreen(),
        '/about': (context) => const AboutScreen(),
      },
    );
  }
}