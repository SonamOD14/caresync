import 'package:material_ui/material_ui.dart';
import 'pages/splash_page.dart';
import 'pages/onboarding_page.dart';
import 'pages/login_page.dart';
import 'pages/signup_page.dart';
import 'pages/navigation_page.dart';

// Main brand color used across the whole app
const Color primaryColor = Color(0xFF00937E);

class CareSyncApp extends StatelessWidget {
  const CareSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CareSync',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: primaryColor,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Inter',
),
      // First page shown when the app opens
      initialRoute: '/',
      // All the pages of the app, each with a name
      routes: {
        '/': (context) => const SplashPage(),
        '/onboarding': (context) => const OnboardingPage(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/dashboard': (context) => const NavigationPage(),
      },
    );
  }
}