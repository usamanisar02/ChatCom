import 'package:flutter/material.dart';
import 'package:gifty_com/home.dart';
import 'package:gifty_com/siginup.dart';
import 'demubutton.dart';
import 'textfield.dart';

class Login extends StatelessWidget {
  Login({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Image(
                    height: 200,
                    width: 200,
                    image: AssetImage('chatcom2.png'),
                    // fit: BoxFit.cover,
                  ),
                  const SizedBox(width: 10),
                  // Column(
                  //   crossAxisAlignment: CrossAxisAlignment.start,
                  //   children: const [
                  //     Text(
                  //       'Chat',
                  //       style: TextStyle(
                  //         color: Color(0xff080809),
                  //         fontSize: 30,
                  //         fontWeight: FontWeight.w900,
                  //       ),
                  //     ),
                  //     Text(
                  //       'Com',
                  //       style: TextStyle(
                  //         color: Color(0xFFFF8400),
                  //         fontSize: 30,
                  //         fontWeight: FontWeight.w900,
                  //       ),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'Login',
                style: TextStyle(
                  color: Color(0xff203142),
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'Please Login To Continue',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff080809),
                ),
              ),
              const SizedBox(height: 30),

              //  Custom TextField
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: CustomTextField(
                  hintText: "Email",
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
              ),
              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: CustomTextField(
                  hintText: "Password",
                  controller: passwordController,
                  isPassword: true,
                ),
              ),

              const SizedBox(height: 60),

              // Custom Button
              CustomButton(
                text: "Login",
                color: const Color(0xFFFF8400),
                height: 60,
                width: 350,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Home()),
                  );
                },
              ),

              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Don’t Have an Account?',
                    style: TextStyle(
                      color: Color(0xff080809),
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 5),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Siginup()),
                      );
                    },
                    child: const Text(
                      'Sign Up',
                      style: TextStyle(
                        color: Color(0xFFFF8400),
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

