import 'package:flutter/material.dart';
import 'package:lms_mobile_app/features/auth/presentation/screens/login_screen.dart';
import 'package:lms_mobile_app/features/auth/presentation/screens/register_screen.dart';

class AuthPage extends StatefulWidget{
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool showLoginPage = true;

  void togglePages() {
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showLoginPage) {
      return LoginScreen(showRegisterPage: togglePages);
    } else {
      return RegisterScreen(showLoginPage: togglePages);
    }
  }
}