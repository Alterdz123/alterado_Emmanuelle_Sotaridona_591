import 'package:flutter/material.dart';
import 'package:modelhandling/screen/login.dart';
import 'package:modelhandling/screen/signup.dart';

import 'package:modelhandling/screen/student_screen (1).dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: "https://tarrfycyxawvaxxxbmmi.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRhcnJmeWN5eGF3dmF4eHhibW1pIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzU0MTU3NzYsImV4cCI6MjA5MDk5MTc3Nn0.UCFQRO_DZSWTV9KhB74lhoRewQPjaTQOldDvxU_CDIA",
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Info Manager',

      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),

        useMaterial3: true,
      ),

      home: RegisterPage(),
    );
  }
}
