import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'utils/constants.dart';

void main() {
  runApp(const FeedtanApp());
}

class FeedtanApp extends StatelessWidget {
  const FeedtanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FEEDTAN CMG',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme.copyWith(
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: const OnboardingScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
      },
    );
  }
}
