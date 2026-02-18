import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:pin2help2/home_page/login_page.dart';
import 'package:pin2help2/screens/map_report_combined.dart';
import 'package:pin2help2/screens/splash_screen.dart';
import 'firebase_options.dart';
void main()async {

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pin2help',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SplashScreen(),
      routes: {
        '/login': (_) => LogInScreen(),
        '/home': (_) => const MapReportCombinedScreen(),
      },
    );
  }
}