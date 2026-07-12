import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netmirror/app/auth_gate.dart';
import 'package:netmirror/bloc/auth/auth_bloc.dart';
import 'package:netmirror/bloc/auth/auth_event.dart';
import 'package:netmirror/constants/constants.dart';
import 'package:netmirror/data/repositories/auth_repository.dart';
import 'package:netmirror/firebase_options.dart';

Future<void> main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => AuthRepository(),
      child: BlocProvider(
        create: (context) => AuthBloc(
          authRepository: context.read<AuthRepository>(),
        )..add(const AuthStarted()),
        child: MaterialApp(
          title: 'NetMirror',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.dark,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.dark,
          home: const AuthGate(),
        ),
      ),
    );
  }
}
