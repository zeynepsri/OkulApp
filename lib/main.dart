
import 'package:flutter/material.dart';
import 'login_page.dart';
/* import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart'; */



void main() async { /*
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  ); */
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Öğrenci Bilgi Sistemi',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: LoginPage(), //Açılış sayfasını belirledik.
    );
  }
}