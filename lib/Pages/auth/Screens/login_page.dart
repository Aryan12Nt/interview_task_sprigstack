import 'package:flutter/material.dart';
import 'package:interview_task/Constants/app_colors.dart';
import 'package:interview_task/Constants/asset_helper.dart';
import 'package:interview_task/Constants/custom_textfield.dart';
import 'package:interview_task/Routes/routes.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool hidePassWord = true;

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(AssetHelper.loginImage),
            SizedBox(height: 120),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Login in to your account',
                      style: TextStyle(
                        fontSize: 20,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 20),
                    CustomTextField(
                      controller: emailController,
                      hint: 'Enter your email/number',
                      hintStyle: TextStyle(color: AppColors.hintColor),
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return "Enter email or mobile";
                        }
                        final emailRegex = RegExp(
                          r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                        );
                        final mobileRegex = RegExp(
                          r'^(?!([0-9])\1{9})[6-9][0-9]{9}$',
                        );

                        String cleaned = val.replaceAll(RegExp(r'\D'), '');

                        if (emailRegex.hasMatch(val) ||
                            mobileRegex.hasMatch(cleaned)) {
                          return null;
                        }

                        return "Enter valid email or mobile number";
                      },
                    ),
                    SizedBox(height: 15),
                    CustomTextField(
                      controller: passwordController,
                      hint: 'Enter Password',
                      hintStyle: TextStyle(color: AppColors.hintColor),
                      obscure: hidePassWord,
                      suffixIcon: GestureDetector(
                        onTap: () {
                          setState(() {
                            hidePassWord = !hidePassWord;
                          });
                        },
                        child: Icon(
                          hidePassWord
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: AppColors.hintColor,
                        ),
                      ),
                      validator: (val) {
                        if (val == null || val.length < 6) {
                          return "Minimum 6 characters";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "Forgot Password?",
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                    ),

                    SizedBox(height: 25),
                    GestureDetector(
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          Navigator.of(
                            context,
                          ).pushReplacementNamed(Routes.home);
                        }
                      },
                      child: Container(
                        height: 55,
                        width: 315,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: AppColors.primary,
                        ),
                        child: Text(
                          "Login",
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 25),
                    Center(
                      child: GestureDetector(
                        onTap: () =>
                            Navigator.of(context).pushNamed(Routes.signup),
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Don’t have an account? ',
                                style: TextStyle(
                                  color: AppColors.hintColor,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                ),
                              ),
                              TextSpan(
                                text: 'Create Account',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
