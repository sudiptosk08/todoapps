import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import '../models/user_model.dart';

class AuthService {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
  );

  Future<UserModel?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        return null; // User cancelled the sign-in
      }

      return UserModel(
        id: googleUser.id,
        name: googleUser.displayName ?? '',
        email: googleUser.email,
        photoUrl: googleUser.photoUrl,
        loginType: 'google',
      );
    } catch (e) {
      // Provide more helpful error messages
      String errorMessage = 'Google sign in failed: $e';
      
      if (e.toString().contains('ApiException: 10') || 
          e.toString().contains('DEVELOPER_ERROR')) {
        errorMessage = 'Google Sign-In is not configured. Please:\n'
            '1. Go to Google Cloud Console\n'
            '2. Create OAuth 2.0 Client ID for Android\n'
            '3. Add SHA-1: 01:59:7D:09:CA:5A:2D:7C:A1:4E:AB:13:B6:2B:9E:B4:2C:5C:B9:5E\n'
            '4. Package name: com.example.taskapp\n'
            '5. Wait 5-10 minutes and try again';
      }
      
      throw Exception(errorMessage);
    }
  }

  Future<UserModel?> signInWithFacebook() async {
    try {
      // Check if Facebook is configured before attempting login
      // This will help catch configuration errors early
      final LoginResult result = await FacebookAuth.instance.login();
      
      if (result.status == LoginStatus.success) {
        final userData = await FacebookAuth.instance.getUserData();
        
        return UserModel(
          id: userData['id'] as String,
          name: userData['name'] as String? ?? '',
          email: userData['email'] as String? ?? '',
          photoUrl: userData['picture']?['data']?['url'] as String?,
          loginType: 'facebook',
        );
      } else if (result.status == LoginStatus.failed) {
        // Check for configuration errors in the message
        final errorMsg = result.message ?? '';
        if (errorMsg.contains('Invalid application ID') || 
            errorMsg.contains('YOUR_APP_ID') ||
            errorMsg.contains('190')) {
          throw Exception(
            'Facebook is not configured.\n\n'
            'To fix this:\n'
            '1. Go to https://developers.facebook.com/\n'
            '2. Create an app and get your App ID & Client Token\n'
            '3. Update android/app/src/main/res/values/strings.xml\n'
            '4. Update ios/Runner/Info.plist\n'
            '5. Rebuild the app'
          );
        }
        throw Exception('Facebook login failed: $errorMsg');
      } else {
        return null; // User cancelled
      }
    } catch (e) {
      // Check if it's a configuration error
      final errorString = e.toString();
      if (errorString.contains('Invalid application ID') || 
          errorString.contains('YOUR_APP_ID') ||
          errorString.contains('190') ||
          errorString.contains('OAuthException')) {
        throw Exception(
          'Facebook is not configured.\n\n'
          'To fix this:\n'
          '1. Go to https://developers.facebook.com/\n'
          '2. Create an app and get your App ID & Client Token\n'
          '3. Update android/app/src/main/res/values/strings.xml:\n'
          '   Replace YOUR_APP_ID and YOUR_CLIENT_TOKEN\n'
          '4. Update ios/Runner/Info.plist:\n'
          '   Replace YOUR_APP_ID and YOUR_CLIENT_TOKEN\n'
          '5. Rebuild the app'
        );
      }
      throw Exception('Facebook sign in failed: $e');
    }
  }

  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await FacebookAuth.instance.logOut();
    } catch (e) {
      throw Exception('Sign out failed: $e');
    }
  }
}

