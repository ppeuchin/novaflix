import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:novaflix/screens/create_account.dart';
import 'package:novaflix/screens/MovieDetail.dart';
import 'package:novaflix/screens/signin.dart';
import 'package:novaflix/screens/splash.dart';
import 'package:novaflix/shared/start.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: const Color.fromARGB(255, 255, 255, 255),
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark
    ),
  );

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/' : (context) => Splash(),
        '/signin' : (context) => SignIn(),
        '/signup' : (context) => CreateAccount(),
        '/start' : (context) => Start(),
        '/detail' : (context) => MovieDetail()
        // '/home' : (context) => Home()
      },
    );
  }
}
