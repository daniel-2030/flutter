import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: AppColors.bg,
  ));
  runApp(const GoSportApp());
}

class GoSportApp extends StatelessWidget {
  const GoSportApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GoSport',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.accent,
          surface: AppColors.card,
          onPrimary: AppColors.bg,
          onSurface: Colors.white,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}

/// Paleta central de la app — impórtala en cada pantalla
class AppColors {
  static const Color bg     = Color(0xFF080810);
  static const Color card   = Color(0xFF12121F);
  static const Color surface= Color(0xFF1C1C2E);
  static const Color accent = Color(0xFF00C853); // verde deportivo
  static const Color accentSoft = Color(0xFF69F0AE);
  static const Color gold   = Color(0xFFFFD600);
  static const Color muted  = Color(0xFF6B6B8A);
  static const Color border = Color(0xFF2A2A40);
}
