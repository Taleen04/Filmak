

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/core/widgets/custom_text_form_field.dart';
import 'dart:developer';

import 'package:toastification/toastification.dart';
class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({super.key});

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {


  
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Scaffold(
        backgroundColor: Color.fromARGB(255, 31, 31, 48),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/images/forgot-password-icon-14.png",
                height: 230,
              ),
              SizedBox(height: 30),
              Text(
                "Enter your registered email below to receive password reset instruction",
                textAlign: TextAlign.center,

                style: TextStyle(color: Colors.white, fontSize: 15),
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
              TextButton(
                onPressed: () async {
                  await FirebaseAuth.instance.sendPasswordResetEmail(
                    email: emailController.text.trim(),
                  );

                  try {
                    FirebaseAuth.instance.confirmPasswordReset(
                      code:
                          "https://moviesapp-efc5a.firebaseapp.com/__/auth/action?mode=resetPassword&oobCode=B7XArTDRVn-BOOtM6f3xd1JIPnhrnybdD4YwQIQDUZgAAAGYvZ-jYQ&apiKey=AIzaSyAfEsy6QVpAUAS-3lqbc3--G0W_3CxhqJM&lang=en",
                      newPassword: "Toto004@@",
                    );
                    log("Password has been reset successfully!");
                     toastification.show(
                              context: context,
                              title: Text("Password has been reset successfully!"),
                              type: ToastificationType.error,
                              style: ToastificationStyle.minimal,
                              autoCloseDuration: const Duration(seconds: 5),
                            );
                  } on FirebaseAuthException catch (e) {
                    log("Error: ${e.message}");

                  }
                },
                
                child: Text(
                  "Send Reset Password Link",
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    color: const Color.fromRGBO(170, 162, 162, 1),
                    fontSize: 20,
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
