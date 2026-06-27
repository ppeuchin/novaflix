import 'package:flutter/material.dart';

class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  final _emailController = TextEditingController();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  final double _fieldgap = 12;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          'NOVAFLIX',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: Colors.red,
            fontSize: 25,
            letterSpacing: 2,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          // TODO: REPLACE WITH APPROPRIATE BACK ARROW
          icon: Icon(Icons.keyboard_double_arrow_left_rounded),
          color: Colors.white,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: TweenAnimationBuilder(
          tween: Tween<double>(begin: 0, end: 1),
          duration: Duration(milliseconds: 900),
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Padding(
                padding: EdgeInsets.only(top: (1 - value) * 20),
                child: child,
              ),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Text(
                'Create Account',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Join millions streaming today',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 20),
              Form(
                // TODO: ADD VALIDATORS
                child: Column(
                  children: [
                    TextField(
                      controller: _nameController,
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
                        hintText: 'Full Name',
                        hintStyle: TextStyle(
                          color: const Color.fromARGB(255, 214, 214, 214),
                        ),
                      ),
                      keyboardType: TextInputType.name,
                      style: TextStyle(color: Colors.white),
                      onChanged: (value) {
                        // some function
                        setState(() {
                          // some = value;
                        });
                      },
                    ),
                    SizedBox(height: _fieldgap),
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
                        hintText: 'Email Address',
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
                    SizedBox(height: _fieldgap),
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
                      // keyboardType: TextInputType.,
                      style: TextStyle(color: Colors.white),
                      obscureText: true,
                      onChanged: (value) {
                        // some function
                        setState(() {
                          // some = value;
                        });
                      },
                    ),
                    SizedBox(height: _fieldgap),
                    TextField(
                      controller: _confirmController,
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
                        hintText: 'Confirm Password',
                        hintStyle: TextStyle(
                          color: const Color.fromARGB(255, 214, 214, 214),
                        ),
                      ),
                      // keyboardType: TextInputType.,
                      style: TextStyle(color: Colors.white),
                      obscureText: true,
                      onChanged: (value) {
                        // some function
                        setState(() {
                          // some = value;
                        });
                      },
                    ),
                    SizedBox(height: 27),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () {},
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 255, 30, 14),
                          padding: EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(10),
                          ),
                        ),
                        child: Text(
                          'Register',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account? ',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            'Sign in',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
