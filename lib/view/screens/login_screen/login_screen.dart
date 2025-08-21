
import 'package:flutter/material.dart';
import '../../../custom_widget/custom_button.dart';
import '../../../custom_widget/custom_textfeld.dart';
import '../home_screen/home_screen.dart';
import '../signup_screen/signup_screen.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 48),
                const Text(
                  'Welcome Back!',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Get your things done and take control of them.',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 40),


                const CustomTextField(
                  label: 'Email Address',
                  hintText: 'adnanahid360@example.com',
                  icon: Icons.email_outlined,
                ),
                const SizedBox(height: 16),


                const CustomTextField(
                  label: 'Password',
                  hintText: 'Your password',
                  isPassword: true,
                  icon: Icons.lock_outline,
                ),
                const SizedBox(height: 24),

                // "Remember me" এবং "Forgot password" অংশ
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Checkbox(
                          value: true, // You can use state management to change this value
                          onChanged: (bool? value) {},
                          activeColor: const Color(0xFF84c000),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const Text('Remember Me'),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                //======================================== or section ================================================
                Row(
                  children: const [
                    Expanded(child: Divider(color: Color(0xFFD1D5DB))),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'OR',
                        style: TextStyle(color: Color(0xFF6B7280)),
                      ),
                    ),
                    Expanded(child: Divider(color: Color(0xFFD1D5DB))),
                  ],
                ),
                const SizedBox(height: 24),
                // "Sign up" অংশ
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account?",
                        style: TextStyle(
                          color: Color(0xFF6B7280),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const signupPage()),
                          );
                        },
                        child: const Text(
                          'Sign Up',
                          style: TextStyle(
                            color: Color(0xFF84c000),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // < =================================== use custom button ========================= >
                CustomButton(
                  text: 'Login',
                  onPressed: () {
                    Navigator.push(context,MaterialPageRoute(builder: (context) => HomeScreen(),));

                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}