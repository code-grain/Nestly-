import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:nestly/views/login.dart'; // Make sure this import matches your project structure

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const NestlyApp());
}

class NestlyApp extends StatelessWidget {
  const NestlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nestly',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: const LoginScreen(), // Points to your login view instead of hardcoded text
    );
  }
}
