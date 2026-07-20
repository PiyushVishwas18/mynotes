import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'views/login/login_view.dart';
import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../views/notes/notes_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Notes',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: FirebaseAuth.instance.currentUser != null
          ? NotesView()
          : const LoginView(),
    );
  }
}
