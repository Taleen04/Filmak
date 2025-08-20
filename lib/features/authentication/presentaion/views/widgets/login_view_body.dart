import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:movies_app/core/widgets/custom_text_form_field.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _RegisterViewBodyState();
}

class _RegisterViewBodyState extends State<LoginViewBody> {
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

     TextEditingController nameController=TextEditingController();
    TextEditingController emailController=TextEditingController();
    TextEditingController passwordController=TextEditingController();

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
      key:_formKey ,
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
                textEditingController:emailController ,
                iconPath: Icons.mark_email_read,
                 iconColor: Colors.purple[100],
                obscureText: false,
                label: "Enter your email" ,
              ),
              CustomTextField(
                textEditingController:passwordController ,
                iconPath: Icons.password_rounded,
                 iconColor: Colors.purple[100],
                obscureText: true,
                label: "Enter your password" ,
               
              ),
               ElevatedButton(
                onPressed: () {
                log(emailController.text);
                 log(nameController.text);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFFF35B8).withOpacity(0.3),
                  padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 8,
                  shadowColor:   Color(0xFFFF35B8).withOpacity(0.6),
                ),
                child: const Text(
                  'Log In',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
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



