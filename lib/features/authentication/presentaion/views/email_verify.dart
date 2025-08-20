import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movies_app/core/constants/app_colors.dart';
import 'package:movies_app/features/authentication/presentaion/views/register_view.dart';

class EmailVerify extends StatefulWidget {
  const EmailVerify({super.key});

  @override
  State<EmailVerify> createState() => _EmailVerifyState();
}

class _EmailVerifyState extends State<EmailVerify> {
  late Timer timer;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(seconds: 3), (timer) async {
      await FirebaseAuth.instance.currentUser?.reload();
      var user = FirebaseAuth.instance.currentUser;

      if (user != null && user.emailVerified) {
        timer.cancel();

        context.go("/movie_list");
      }
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Color.fromARGB(255, 31, 31, 48),
   body:  Center(
         child: Column(
           mainAxisAlignment: MainAxisAlignment.center,
        children: [
        IconButton(onPressed: (){
Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => RegisterView()),
        );
        }, icon: Icon(Icons.arrow_back)),
           Image.asset("assets/images/mail-inbox (1).png",height: 260,),
            SizedBox(height: 30),
           Text(
            "Email has been sent!",
               textAlign: TextAlign.center,
              
               style: TextStyle(color:Colors.white,fontSize: 30),
             ),
           Text(
            "Please verify your email.\nCheck your inbox...",
               textAlign: TextAlign.center,
              
               style: TextStyle(color:const Color.fromRGBO(170, 162, 162, 1),fontSize: 16),
             ),
             SizedBox(height: 30),
            
           Container(
            height: 50,
            width: 240,
           
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
               color: AppColors.lightPinkColor,
            ),
           child: Center(
            child: CircularProgressIndicator(color: Colors.white),
           )
           )
           
         ],
       ),
       ),
    
    );
  }
}
