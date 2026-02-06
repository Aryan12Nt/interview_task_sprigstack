import 'package:flutter/material.dart';
import 'package:interview_task/Constants/app_colors.dart';
import 'package:interview_task/Constants/asset_helper.dart';
import 'package:interview_task/Constants/custom_textfield.dart';
import 'package:interview_task/Routes/routes.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileNumberController = TextEditingController();
  final passwordController = TextEditingController();
  bool hidePassWord = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.asset(AssetHelper.loginImage),
          SizedBox(height: 30),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Create Account',
                        style: TextStyle(
                          fontSize: 20,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 20),
                      CustomTextField(
                        controller: emailController,
                        hint: 'Enter full name',
                        hintStyle: TextStyle(color: AppColors.hintColor),
                        validator: (val) {
                          if (val == null || val.isEmpty) {
                            return "Enter your name!";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      CustomTextField(
                        controller: emailController,
                        hint: 'Enter your email',
                        hintStyle: TextStyle(color: AppColors.hintColor),
                        validator: (val) {
                          if (val == null || val.isEmpty) {
                            return "Enter your email!";
                          }
                          final emailRegex = RegExp(
                            r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                          );

                          if (emailRegex.hasMatch(val)) {
                            return null;
                          }

                          return "Enter valid email";
                        },
                      ),
                      SizedBox(height: 15),
                      CustomTextField(
                        controller: emailController,
                        hint: 'Enter your number',
                        hintStyle: TextStyle(color: AppColors.hintColor),
                        validator: (val) {
                          if (val == null || val.isEmpty) {
                            return "Enter your mobile Number";
                          }

                          final mobileRegex = RegExp(
                            r'^(?!([0-9])\1{9})[6-9][0-9]{9}$',
                          );

                          String cleaned = val.replaceAll(RegExp(r'\D'), '');

                          if (mobileRegex.hasMatch(cleaned)) {
                            return null;
                          }

                          return "Enter valid mobile number";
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
                          width: double.infinity,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: AppColors.primary,
                          ),
                          child: Text(
                            "Signup",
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
                              Navigator.of(context).pop(),
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Already have an account? ',
                                  style: TextStyle(
                                    color: AppColors.hintColor,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12,
                                  ),
                                ),
                                TextSpan(
                                  text: 'Login',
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
                      SizedBox(height: 60),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
