import 'package:flutter/material.dart';
import 'package:gifty_com/login.dart';

class Siginup extends StatelessWidget {
  const Siginup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image(
                    height: 200,
                    width: 200,
                    image: AssetImage('chatcom2.png'),
                    fit: BoxFit.cover,
                  ),
                  SizedBox(width: 10),
                  // Column(
                  //   crossAxisAlignment: CrossAxisAlignment.start,
                  //   children: [
                  //     Text(
                  //       'ChatCom ',
                  //       style: TextStyle(
                  //         color: Color(0xff080809),
                  //         fontSize: 24,
                  //         fontFamily: ' RubikMedium',
                  //         fontWeight: FontWeight.w900,
                  //       ),
                  //     ),
                  //     Text(
                  //       'Box',
                  //       style: TextStyle(
                  //         color: Color(0xFFFF8400),
                  //         fontSize: 24,
                  //         fontFamily: ' RubikMedium',
                  //         fontWeight: FontWeight.w900,
                  //       ),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
              SizedBox(height: 20),
              Center(
                child: Text(
                  'Sign Up',
                  style: TextStyle(
                    color: Color(0xff203142),
                    fontSize: 30,
                    fontFamily: ' RubikMedium',
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              SizedBox(height: 15),
              Center(
                child: Text(
                  ' Sign Up To Continue',
                  style: TextStyle(
                      fontSize: 15,
                      fontFamily: ' RubikMedium',
                      fontWeight: FontWeight.w600,
                      color: Color(0xff080809)),
                ),
              ),
              SizedBox(height: 20),

              // Name Field
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Name',
                    fillColor: Color(0xffF8F9FA),
                    filled: true,
                    prefixIcon: Icon(Icons.person_outline),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffE4E7EB), width: 2),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffE4E7EB), width: 1.2),
                      borderRadius: BorderRadius.circular(70),
                    ),
                  ),
                  keyboardType: TextInputType.name,
                ),
              ),
              SizedBox(height: 20),

              // Contact Field
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Contact',
                    fillColor: Color(0xffF8F9FA),
                    filled: true,
                    prefixIcon: Icon(Icons.phone_outlined),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffE4E7EB), width: 2),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffE4E7EB), width: 1.2),
                      borderRadius: BorderRadius.circular(70),
                    ),
                  ),
                  keyboardType: TextInputType.phone,
                ),
              ),
              SizedBox(height: 20),

              // Email Field
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Email',
                    fillColor: Color(0xffF8F9FA),
                    filled: true,
                    prefixIcon: Icon(Icons.email_outlined),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffE4E7EB), width: 2),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffE4E7EB), width: 1.2),
                      borderRadius: BorderRadius.circular(70),
                    ),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
              ),
              SizedBox(height: 20),

              // Password Field
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Password',
                    fillColor: Color(0xffF8F9FA),
                    filled: true,
                    prefixIcon: Icon(Icons.lock_outline),
                    suffixIcon: Icon(Icons.visibility_off_outlined),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffE4E7EB), width: 2),
                      borderRadius: BorderRadius.circular(70),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffE4E7EB), width: 1.2),
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  obscureText: true,
                ),
              ),
              SizedBox(height: 40),

              // Sign Up Button
              GestureDetector(
                onTap: () {
                  // Navigate to Login page after signup
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Login()),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFFF8400),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  height: 60,
                  width: 350,
                  child: Center(
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: 'RubikMedium',
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15),

              // Already Have an Account
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already Have an Account ?',
                    style: TextStyle(
                      color: Color(0xff080809),
                      fontSize: 15,
                      fontFamily: ' RubikMedium',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Login()),
                      );
                    },
                    child: Text(
                      ' Login',
                      style: TextStyle(
                        color: Color(0xFFFF8400),
                        fontSize: 16,
                        fontFamily: ' RubikMedium',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
