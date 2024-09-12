import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:kichole/models/user.dart';
import 'package:kichole/services/data_provider.dart';

class AuthProvider with ChangeNotifier {
  late DataProvider db;
  FirebaseAuth auth = FirebaseAuth.instance;

  KiUser? user;
  bool loggedIn = false;

  AuthProvider({required this.db}) {
    registerAuthStateChangesListener();
    // logout();
  }

  // Listen to auth state changes and update the user object
  registerAuthStateChangesListener() {
    auth.authStateChanges().listen((User? user) {
      if (user != null) {
        // logout();
        loggedIn = true;
        notifyListeners();
        db.listenToUserStream(user.uid, (KiUser user) {
          this.user = user;
          notifyListeners();
        });
      } else {
        user = null;
        loggedIn = false;
        notifyListeners();
      }
    });
  }

  Future<String> login(String email, String password) async {
    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);
      return 'success';
    } catch (e) {
      return 'Failed to login';
    }
  }

  Future<String> signUp(String email, String password) async {
    try {
      await auth.createUserWithEmailAndPassword(
          email: email, password: password);
      // await db.createUser(email, password, auth.currentUser!.uid);
      await auth.currentUser!.sendEmailVerification();
      return 'success';
    } catch (e) {
      return 'Failed to create account';
    }
  }

  Future<String> signInWithGoogle() async {
    try {
      if (kIsWeb) {
        GoogleAuthProvider googleProvider = GoogleAuthProvider();
        await auth.signInWithPopup(googleProvider);
      } else {
        GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
        GoogleSignInAuthentication googleAuth =
            await googleUser!.authentication;
        AuthCredential credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );

        await auth.signInWithCredential(credential);
      }

      db.createUser(
        email: auth.currentUser!.email!,
        name: auth.currentUser!.displayName!,
        phone: auth.currentUser!.phoneNumber,
        uid: auth.currentUser!.uid,
        profilePictureURL: auth.currentUser!.photoURL,
      );

      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to sign in with Google';
    }
  }

  Future<String> sendPasswordResetLink(String email) async {
    try {
      auth.sendPasswordResetEmail(email: email);
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to send link';
    }
  }

  logout() async {
    await auth.signOut();
    await GoogleSignIn().signOut();
  }
}
