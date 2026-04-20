import 'package:flutter/material.dart';
import 'package:modelhandling/screen/chat_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: "https://ulqmxwwrcjeocbiktdzn.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InVscW14d3dyY2plb2NiaWt0ZHpuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzY2MzIxMDUsImV4cCI6MjA5MjIwODEwNX0.j-HimkhJQ8EynJxv_a2iQEHeHRBevJB0WqjhaGNGrDc",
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

      home: ChatPage(username: 'john doe'),
    );
  }
}
