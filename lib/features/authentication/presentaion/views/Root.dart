// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:movies_app/features/authentication/presentaion/views/email_verify.dart';
// import 'package:movies_app/features/authentication/presentaion/views/login_view.dart';
// import 'package:movies_app/features/authentication/presentaion/views/register_view.dart';
// import 'package:movies_app/features/home/persentation/views/movie_view.dart';

// class Root extends StatefulWidget {//! اعمل splash screen  بدالها

//   const Root({super.key});

//   @override
//   State<Root> createState() => _RootState();
// }

// class _RootState extends State<Root> {
//   User? user;
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     checkAuthState();
//   }

//   Future<void> checkAuthState() async {
   

   
//     FirebaseAuth.instance.currentUser?.reload();
//     user = FirebaseAuth.instance.currentUser;

//     setState(() {
//       isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (isLoading) {
//       return const Scaffold(
//         body: Center(child: CircularProgressIndicator()),
//       );
//     }

//     if (user == null) {
//        WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.go('/');
//     });
//     return SizedBox.shrink();
//     } else if (!user!.emailVerified) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.go('Email_Verify');
//     });
//       return SizedBox.shrink();
//     } else {
//       return const MovieView(); 
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    _checkAuthState();
  }

  Future<void> _checkAuthState() async {
    await Future.delayed(const Duration(seconds: 2));
    
    final user = FirebaseAuth.instance.currentUser;
    await user?.reload();

    if (!mounted) return;

    if (user == null) {
      context.go('/');
    } else if (!user.emailVerified) {
      context.go('/Email_Verify');
    } else {
      context.go('/movie_list');
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
