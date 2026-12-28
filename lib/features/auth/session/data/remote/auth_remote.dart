import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:template/core/error/failure.dart';
import 'package:template/core/utils/app_logger.dart';

class AuthRemoteDataSource {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;
  AuthRemoteDataSource(this._firestore, this._auth);
Future<void> createAccount({
  required String username,
  required String email,
  required String password,
 
}) async {
  final usernameKey = username.trim().toLowerCase();
  final usernameRef = _firestore.collection('usernames').doc(usernameKey);
  User? user;
  var reserved = false;

  try {
    final result = await _auth.createUserWithEmailAndPassword(
        email: email.trim(), password: password);
    final created = result.user!;
    user = created;
    await created.updateDisplayName(username.trim());

    reserved = await _firestore.runTransaction<bool>((tx) async {
      if ((await tx.get(usernameRef)).exists) return false;
      tx.set(usernameRef, {'uid': created.uid});
      return true;
    });
    if (!reserved) {
      const message = 'This username is already taken.';
      AppLogger.d("This username is taken");
      throw const ValidationFailure(
          message: message, fieldErrors: {'username': [message]});
    }

    await _firestore.collection('users').doc(created.uid).set({
      'uid': created.uid,
      'username': username.trim(),
      'usernameLower': usernameKey,
      'email': email.trim().toLowerCase(),
 
      'createdAt': FieldValue.serverTimestamp(),
    });
    await created.sendEmailVerification();
  } catch (_) {
    if (user != null) {
      try {
        if (reserved) {
          await _firestore.collection('users').doc(user.uid).delete();
          await usernameRef.delete();
        }
      } catch (_) {}
      try {
        await user.delete();
      } catch (_) {
        await _auth.signOut();
      }
    }
    rethrow;
  }
  await _auth.signOut();
}
}
