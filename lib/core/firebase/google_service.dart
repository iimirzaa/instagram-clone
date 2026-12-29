import 'package:google_sign_in/google_sign_in.dart';
import 'package:template/core/config/app_config.dart';

class GoogleSignInService {


  static Future<void> initialize() async {
    await GoogleSignIn.instance.initialize(
      serverClientId: AppConfig.clientId,
    );
  }
}