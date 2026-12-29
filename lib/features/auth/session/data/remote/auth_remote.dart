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
        email: email.trim(),
        password: password,
      );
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
          message: message,
          fieldErrors: {
            'username': [message],
          },
        );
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

  Future<User> signIn(String email, String password) async {
    final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;

    if (user == null) {
      throw Exception('User not found after sign in.');
    }

    await user.reload();

    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      throw Exception('User session not found.');
    }

    if (!currentUser.emailVerified) {
      await FirebaseAuth.instance.signOut();

      throw FirebaseAuthException(
        code: 'email-not-verified',
        message: 'Please verify your email before signing in.',
      );
    }

    return currentUser;
  }
    Future<User> signInGoogle() async {
    final googleUser = await GoogleSignIn.instance.authenticate();
    final googleAuth = googleUser.authentication;
    final credential = GoogleAuthProvider.credential(idToken: googleAuth.idToken);
    final result = await _auth.signInWithCredential(credential);
    final user = result.user!;

    final userDoc = _firestore.collection('users').doc(user.uid);
    final existing = await userDoc.get();
    if (!existing.exists) {
      final suggested = (user.displayName ?? 'user').toLowerCase()
          .replaceAll(RegExp(r'[^a-z0-9._]'), '');
      final username = '${suggested.isEmpty ? 'user' : suggested}_${user.uid.substring(0, 8)}';
      await _firestore.runTransaction((transaction) async {
        final usernameRef = _firestore.collection('usernames').doc(username);
        transaction.set(usernameRef, {'uid': user.uid});
        transaction.set(userDoc, {
          'uid': user.uid, 'username': username, 'usernameLower': username,
          'email': user.email, 'phoneNumber': user.phoneNumber,
          'createdAt': FieldValue.serverTimestamp(),
        });
      });
    }
    return user;
  }
  Future <void> forgetPassword(String email)async{

  await FirebaseAuth.instance.sendPasswordResetEmail(
      email: email,
    );
  }
  Future<void> signOut()async{
    return await _auth.signOut();
  }
}

