import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // String some = "";

  // TODO: DISPOSE CONTROLLERS

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      // set status bar icons to white
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: TweenAnimationBuilder(
            tween: Tween<double>(begin: 0, end: 1),
            duration: Duration(milliseconds: 700),
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Padding(
                  padding: EdgeInsets.only(top: (1 - value) * 30),
                  child: child,
                ),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: TweenAnimationBuilder(
                    tween: Tween<double>(begin: 0, end: 1),
                    // value is the tween value
                    // child is passed from the parent widget's child
                    builder: (context, value, child) {
                      return Opacity(
                        // with the tween in place which will be passed to the builder function as value, it means whatever value the tween property holds, the opacity property is gonna hold that same value
                        opacity: value,
                        // we want to animate the padding too, so we wrap the child with padding
                        child: Padding(
                          // sort of slides it in from bottom to top/right to left, also based on the tween value
                          padding: EdgeInsets.only(left: (1 - value) * 20),
                          child: child,
                        ),
                      );
                    },
                    // over a duration of 500 ms, the opacity is gonna change from 0 to 1
                    duration: Duration(milliseconds: 500),
                    child: Text(
                      'NOVAFLIX',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 30,
                        fontWeight: FontWeight(800),
                        letterSpacing: 3,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    'Sign In',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 25,
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  child: Form(
                    child: Column(
                      children: [
                        TextField(
                          controller: _emailController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            // labelText: 'Email or Phone number',
                            filled: true,
                            fillColor: const Color.fromARGB(255, 33, 33, 33),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            hintText: 'Email or phone number',
                            hintStyle: TextStyle(
                              color: const Color.fromARGB(255, 214, 214, 214),
                            ),
                          ),
                          keyboardType: TextInputType.emailAddress,
                          style: TextStyle(color: Colors.white),
                          onChanged: (value) {
                            // some function
                            setState(() {
                              // some = value;
                            });
                          },
                        ),
                        SizedBox(height: 15),
                        TextField(
                          controller: _passwordController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            // labelText: 'Email or Phone number',
                            filled: true,
                            fillColor: const Color.fromARGB(255, 33, 33, 33),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            hintText: 'Password',
                            hintStyle: TextStyle(
                              color: const Color.fromARGB(255, 214, 214, 214),
                            ),
                          ),
                          obscureText: true,
                          keyboardType: TextInputType.emailAddress,
                          style: TextStyle(color: Colors.white),
                          onChanged: (value) {
                            // some function
                            setState(() {
                              // some = value;
                            });
                          },
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: FilledButton(
                                style: FilledButton.styleFrom(
                                  backgroundColor: const Color.fromARGB(
                                    255,
                                    255,
                                    30,
                                    14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      10,
                                    ),
                                  ),
                                  padding: EdgeInsets.symmetric(vertical: 12),
                                ),
                                // TODO: ADD ROUTE TO HOME PAGE
                                onPressed: () {
                                  Navigator.pushReplacementNamed(context, '/start');
                                },
                                child: Text(
                                  'Sign In',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 15, bottom: 15),
                    child: Text(
                      'OR',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  child: SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(10),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 13,),
                      ),
                      child: Text(
                        'Use a Sign-In Code',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: GestureDetector(
                    // TODO: ADD FUNCTION OR ROUTE
                    child: Text(
                      'Forgot password?',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w300
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 35),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Text(
                        'New to NovaFlix? ',
                        style: TextStyle(
                          fontWeight: FontWeight.w300,
                          color: Colors.white
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/signup');
                        },
                        child: Text(
                          'Sign up now',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 25,),
                Padding(
                  padding: const EdgeInsetsGeometry.symmetric(horizontal: 20),
                  child: Text(
                    'This page is protected to ensure you\'re not a bot',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w300,
                      fontSize: 12
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
