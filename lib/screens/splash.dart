import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  Future<void> delay() async {
    // 2 second delay
    await Future.delayed(Duration(seconds: 2));

    if (!mounted) return;

    // navigate to home screen
    Navigator.pushReplacementNamed(context, '/signin');
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    delay();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'NOVAFLIX',
              style: TextStyle(
                color: Colors.red,
                fontSize: 50,
                fontWeight: FontWeight(800),
                letterSpacing: 4
              ),
            ), // red color, bold
            Text(
              'STREAM WITHOUT LIMITS',
              style: TextStyle(
                color: Colors.white,
                letterSpacing: 4
              ),
            ), // white color, lean
            SizedBox(height: 40,),
            SpinKitWave(
              color: Colors.red,
              size: 40,
            )
          ],
        ),
      ),
    );
  }
}