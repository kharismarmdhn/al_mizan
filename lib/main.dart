import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart'; 
import 'pages/start_page.dart'; 
import 'pages/main_layout.dart'; 
import 'pages/auth/login_page.dart'; 
import 'pages/auth/signup_page.dart';
import 'pages/onboarding_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  
  await initializeDateFormatting('id_ID', null); 

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Al-Mizan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Inter',
      ),
      initialRoute: '/onboarding', 
      routes: {
        '/onboarding': (context) => const OnboardingPage(), 
        '/start': (context) => const StartPage(), 
        '/login': (context) => const LoginPage(), 
        '/signup': (context) => const SignUpPage(), 
        '/home': (context) => const MainLayout(), 
      },
    );
  }
}