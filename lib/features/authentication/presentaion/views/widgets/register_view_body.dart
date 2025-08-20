import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movies_app/core/constants/app_colors.dart';
import 'package:movies_app/core/widgets/custom_text_form_field.dart';
import 'package:movies_app/features/authentication/data/data_sources/auth_remote_data_source.dart';
import 'package:movies_app/features/authentication/data/repos/auth_repo_impl.dart';
import 'package:movies_app/features/authentication/presentaion/controllers/auth_controller.dart';
import 'package:movies_app/features/authentication/presentaion/views/email_verify.dart';
import 'package:toastification/toastification.dart';

class RegisterViewBody extends StatefulWidget {
  const RegisterViewBody({super.key});

  @override
  State<RegisterViewBody> createState() => _RegisterViewBodyState();
}

class _RegisterViewBodyState extends State<RegisterViewBody> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset("assets/images/Avatar.png", width: 150, height: 200),
              Text(
                "F i l m a k ",
                style: TextStyle(
                  color: Colors.purple[100],
                  fontSize: 37,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 60),
              CustomTextField(
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Username is required';
                  }
                  return null;
                },
                textEditingController: nameController,
                iconPath: Icons.person,
                iconColor: Colors.purple[100],
                obscureText: false,
                label: "Enter your name",
              ),
              CustomTextField(
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Email is required';
                  }
                  if (!RegExp(
                    r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$",
                  ).hasMatch(value)) {
                    return 'Enter a valid email';
                  }
                  return null;
                },
                textEditingController: emailController,
                iconPath: Icons.mark_email_read,
                iconColor: Colors.purple[100],
                obscureText: false,
                label: "Enter your email",
              ),
              CustomTextField(
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Password is required';
                  }

                  final password = value.trim();

                  if (password.length < 8) {
                    return 'Password must be at least 8 characters';
                  }

                  final hasUppercase = password.contains(RegExp(r'[A-Z]'));
                  final hasLowercase = password.contains(RegExp(r'[a-z]'));
                  final hasDigit = password.contains(RegExp(r'[0-9]'));
                  final hasSpecialChar = password.contains(
                    RegExp(r'[!@#$%^&*(),.?":{}|<>]'),
                  );

                  if (!hasUppercase ||
                      !hasLowercase ||
                      !hasDigit ||
                      !hasSpecialChar) {
                    return 'Password must contain upper, lower, number & special char';
                  }

                  return null;
                },
                textEditingController: passwordController,
                iconPath: Icons.password_rounded,
                iconColor: Colors.purple[100],
                obscureText: true,
                label: "Enter your password",
              ),
              ElevatedButton(
                onPressed:
                    isLoading
                        ? null
                        : () async {
                          log(emailController.text);
                          log(nameController.text);
                          if (!_formKey.currentState!.validate()) return;
                          setState(() {
                            isLoading = true;
                          });
                          try {
                            final authController = AuthController(
                              AuthRepoImpl(
                                remoteDataSource: AuthRemoteDataSource(),
                              ),
                            );
                            
                            await authController.register(
                              nameController.text,
                              emailController.text,
                              passwordController.text,
                            );

                            toastification.show(
                              context: context,
                              title: Text("Success"),
                              type: ToastificationType.success,
                              style: ToastificationStyle.minimal,
                              autoCloseDuration: const Duration(seconds: 3),
                            );
                            Future.delayed(Duration(seconds: 5));
                            context.go("/Email_Verify");
                            // Navigator.pushReplacement(
                            //   context,
                            //   MaterialPageRoute(
                            //     builder: (context) => EmailVerify(),
                            //   ),
                            // );
                          } on Exception catch (e) {
                            log("Error$e");
                            toastification.show(
                              context: context,
                              title: Text("Error"),
                              type: ToastificationType.error,
                              style: ToastificationStyle.minimal,
                              autoCloseDuration: const Duration(seconds: 5),
                            );
                          } finally {
                            setState(() {
                              isLoading = false;
                            });
                          }
                        },
                style: ElevatedButton.styleFrom(
                  backgroundColor:AppColors.lightPinkColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 60,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 8,
                  shadowColor:AppColors.lightPinkColor
                ),
                child:
                    isLoading
                        ? CircularProgressIndicator(color: Color(0xFF09FACA))
                        :  Text(
                          'Sign Up',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.whiteColor,
                          ),
                        ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
