import 'package:car_rent/firebase_options.dart';
import 'package:car_rent/pages/Maps_details.dart';
import 'package:car_rent/pages/car_details.dart';
import 'package:car_rent/pages/car_list_screen.dart';
import 'package:car_rent/pages/onboarding.dart';
import 'package:car_rent/widgets/car_card.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Car Rental App',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: Onboarding(),
    );
  }
}
