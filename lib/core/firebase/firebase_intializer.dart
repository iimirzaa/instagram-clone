import 'package:firebase_core/firebase_core.dart';

class FirebaseInitializationException implements Exception {
  final String message;

  const FirebaseInitializationException(this.message);

  @override
  String toString() => 'FirebaseInitializationException: $message';
}

class FirebaseConfig {
  FirebaseConfig._();

  static Future<void> initializeApp() async {
    try {
      await Firebase.initializeApp();
    } on FirebaseException catch (error) {
      throw FirebaseInitializationException(
        error.message ?? 'Failed to initialize Firebase.',
      );
    } catch (error) {
      throw FirebaseInitializationException(error.toString());
    }
  }
}