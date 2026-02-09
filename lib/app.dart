import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lms_mobile_app/features/auth/application/cubit/auth_cubit.dart';
import 'package:lms_mobile_app/features/auth/application/state/auth_state.dart';
import 'package:lms_mobile_app/features/auth/presentation/pages/auth_page.dart';
import 'package:lms_mobile_app/features/auth/presentation/screens/home_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override 
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Auth App",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          filled: true,
          fillColor: Colors.grey[200],
        ),
      ),
      home: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          if (state is AuthAuthenticated) {
            return const HomeScreen();
          }
          return const AuthPage();
        },
      ),
    );
  }
}