import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:movies_app/features/authentication/data/models/user_model.dart';

class AuthRemoteDataSource {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  //final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  String? emailAdress;

  Future<void> registerUser(UserModel user, String password) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: user.email,
        password: password,
      );
      verifyEmail();
      final uid = credential.user!.uid;
      final newUser = user.copyWith(uid: uid);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        log('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        log('The account already exists for that email.');
      } else {
        log(e.code);
      }
    } catch (e) {
      log(e.toString());
    }
  }

  verifyEmail() async {
    await FirebaseAuth.instance.currentUser!.sendEmailVerification();
  }
  
}
