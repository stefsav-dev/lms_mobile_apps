import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lms_mobile_app/features/auth/application/cubit/auth_cubit.dart';
import 'package:lms_mobile_app/features/auth/application/state/auth_state.dart';
import 'package:lms_mobile_app/features/auth/presentation/screens/splash_screen.dart';
import 'package:lms_mobile_app/features/auth/presentation/screens/introduction_screen.dart';
import 'package:lms_mobile_app/features/auth/presentation/screens/home_screen.dart';
import 'package:lms_mobile_app/features/auth/presentation/pages/auth_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "LMS Mobile App",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          filled: true,
          fillColor: Colors.grey[100],
        ),
      ),
      // BlocBuilder di HOME akan merespon perubahan state
      home: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          print('Current state di App: $state');
          
          if (state is AuthAuthenticated) {
            print('Menampilkan HomeScreen');
            return const HomeScreen();
          } else {
            print('Menampilkan SplashScreen');
            return const SplashScreen();
          }
        },
      ),
      routes: {
        '/introduction': (context) => const IntroductionScreen(),
        '/auth': (context) => const AuthPage(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}