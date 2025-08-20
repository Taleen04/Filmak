import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/core/constants/app_colors.dart';
import 'package:movies_app/core/router.dart';
import 'package:movies_app/core/service/secure_storage_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main()async {
   WidgetsFlutterBinding.ensureInitialized();
  await _initStorage();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  runApp(const MyApp());
  FirebaseAuth.instance
  .authStateChanges()
  .listen((User? user) {
    if (user == null) {
      log('User is currently signed out!');
      
    } else {
      log('User is signed in!');
      log(user.displayName.toString());
    }
  });
}
Future<void> _initStorage() async {
  final storage = SecureStorageService();
  final existingKey = await storage.getApiKey();

  if (existingKey == null || existingKey.isEmpty) {
    await storage.saveApiKey("AIzaSyA_WXxemWGQ6QCZ8YPSXbdSaKWJU3Urziw");
  }
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});
  

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    
    return MaterialApp.router(
      routerConfig: router,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        scaffoldBackgroundColor:AppColors.mainAppColor
      ),
     // home:MovieView()
      //Root()
    );
  }
} 
//FirebaseAuth.instance.currentUser==null?LoginView():FirebaseAuth.instance.currentUser!.emailVerified?MovieView(): RegisterView()
