//import 'dart:io';

import 'package:bionz_trade/pages/auth/models/login_result.dart';
import 'package:bionz_trade/pages/auth/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
//import 'package:firebase_storage/firebase_storage.dart';



class AuthService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Store user with questionnaireCompleted flag
  Future<AuthResult> storeUser(User firebaseUser, String name) async {
    UserModel user = UserModel(
      id: firebaseUser.uid,
      email: firebaseUser.email!,
      name: name,
      
    );

    try {
      await _firestore
          .collection('AppUsers')
          .doc(firebaseUser.uid)
          .set(user.toJson());
      return AuthResult(isSuccess: true, message: 'User Registered');
    } catch (e) {
      return AuthResult(
          isSuccess: false, message: 'Failed to register user: $e');
    }
  }

 

  
}
