import 'package:firebase_auth/firebase_auth.dart';

abstract interface class FirebaseSessionDataSource {
  Future<User?> getCurrentUser();
}

class FirebaseSessionDataSourceImpl
    implements FirebaseSessionDataSource {
  final FirebaseAuth firebaseAuth;

  FirebaseSessionDataSourceImpl(this.firebaseAuth);

  @override
  Future<User?> getCurrentUser() async {
    User? user = firebaseAuth.currentUser;

    if (user == null) return null;

    // Fetch the latest user information from Firebase.
    await user.reload();

    user = firebaseAuth.currentUser;

    // No user or email not verified means no valid session.
    if (user == null || !user.emailVerified) {
      await firebaseAuth.signOut();
      return null;
    }

    return user;
  }
}