import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netmirror/bloc/auth/auth_bloc.dart';
import 'package:netmirror/bloc/auth/auth_state.dart';
import 'package:netmirror/screens/splash/SplashScreen.dart';
import 'package:netmirror/screens/home/HomeScreen.dart';
import 'package:netmirror/screens/login/LoginScreen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is AuthInitial) {
          return const SplashScreen();
        }
        if (state is AuthAuthenticated) {
          return const HomeScreen();
        }
        return const LoginScreen();
      },
    );
  }
}
