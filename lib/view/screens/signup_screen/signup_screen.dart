import 'package:flutter/material.dart';
import 'package:toduapp1/view/screens/login_screen/login_screen.dart';
import 'package:toduapp1/view/screens/signup_screen/verify_email_screen/verify_email.dart';
import '../../../custom_widget/custom_button.dart';
import '../../../custom_widget/custom_textfeld.dart';

class signupPage extends StatelessWidget {
  const signupPage({Key? key}) : super(key: key);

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
                  'Create Your Account',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Join Task Manager today — organize better, work smarter, and stay in control of your day.',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 40),

                // Using the custom text field for First Name
                const CustomTextField(
                  label: 'First Name',
                  hintText: 'e.g. Kristin',
                ),
                const SizedBox(height: 16),

                // Using the custom text field for Last Name
                const CustomTextField(
                  label: 'Last Name',
                  hintText: 'e.g. Cooper',
                ),
                const SizedBox(height: 16),

                // Using the custom text field for email
                const CustomTextField(
                  label: 'Email Address',
                  hintText: 'adnanahid360@example.com',
                ),
                const SizedBox(height: 16),

                // Using the custom text field for address
                const CustomTextField(
                  label: 'Address',
                  hintText: 'e.g. 1234 Elm Street, Springfield, IL',
                ),
                const SizedBox(height: 16),

                // Using the custom text field for password
                const CustomTextField(
                  label: 'Password',
                  hintText: 'Your password',
                  isPassword: true,
                ),
                const SizedBox(height: 16),

                // Using the custom text field for confirm password
                const CustomTextField(
                  label: 'Confirm Password',
                  hintText: 'Confirm your password',
                  isPassword: true,
                ),
                const SizedBox(height: 16),

                // I agree to terms and conditions checkbox
                Row(
                  children: [
                    Checkbox(
                      value: false, // You can use state management to change this value
                      onChanged: (bool? value) {},
                      activeColor: const Color(0xFF84c000),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const Expanded(
                      child: Text(
                        'I agree to the Terms & Conditions and Privacy Policy.',
                        style: TextStyle(color: Color(0xFF6B7280)),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // "OR" section
                // "অথবা" অংশ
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

                // "Sign up" section
                // "সাইন আপ" অংশ
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Already have an account?",
                        style: TextStyle(
                          color: Color(0xFF6B7280),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          // Handle login logic
                          Navigator.push(context, MaterialPageRoute(builder:(context) {
                            return LoginPage();
                          },));
                        },
                        child: const Text(
                          'Log In',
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


                // =================== Using the custom button for Continue  with navigate ===============//
                CustomButton(
                  text: 'Continue',
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => VerifyEmailScreen(),));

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

