import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:netmirror/constants/constants.dart';
import 'package:netmirror/firebase_options.dart';
import 'package:netmirror/screens/SplashScreen.dart';

Future<void> main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NetMirror',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      home: const Splashscreen(),
    );
  }
}
