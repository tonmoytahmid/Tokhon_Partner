import 'dart:convert';
import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:ridedriver/app/routes/app_pages.dart';
import 'package:ridedriver/const/api_const.dart';

import '../../../global_controller.dart';
import '../../../model/user_model.dart';

class SignupController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  String countryCode = "+880";
  TextEditingController phoneController = TextEditingController();
  GlobalController globalController = Get.find<GlobalController>();
  var isLoading = false.obs;
  sendOTP() async {
    isLoading.value = true;
    try {
      String validphoneNumber = phoneController.text.startsWith("0")
          ? phoneController.text.substring(1)
          : phoneController.text;
      var response = await http.post(
          Uri.parse(ApiConst.baseUrl + ApiConst.sendOTP),
          body: jsonEncode({"phone_number": countryCode + validphoneNumber}),
          headers: {"Content-Type": "application/json"});
      if (response.statusCode == 200 || response.statusCode == 202) {
        Get.toNamed(Routes.OTPVERIFY,
            arguments: countryCode + validphoneNumber);
      }
    } catch (e) {
      Get.snackbar("Failed", "Failed to send OTP");
    }
    isLoading.value = false;
  }

  Future<void> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser != null) {
        final GoogleSignInAuthentication googleAuth =
            await googleUser.authentication;

        final AuthCredential credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );

        final UserCredential authResult =
            await _auth.signInWithCredential(credential);
        final User? firebaseUser = authResult.user;

        if (firebaseUser != null) {
          String email = firebaseUser.email ?? '';
          String name = firebaseUser.displayName ?? '';
          String profilePicture = firebaseUser.photoURL ?? '';
          debugPrint(
              'Google Sign-In succeeded: $email, $name, $profilePicture');
          // Pass the idToken to your backend
          String? idToken = await firebaseUser.getIdToken();

          await _handleUserSignIn(email, name, profilePicture, idToken!);
        }
      }
    } catch (e) {
      log('Google Sign-In failed: $e');
      // Handle error
    }
  }

  Future<void> _handleUserSignIn(
      String email, String name, String profilePicture, String idToken) async {
    // Call your backend API to verify or create the user
    try {
      debugPrint("IdToken: $idToken");
      final response = await http.post(
        Uri.parse(ApiConst.baseUrl + ApiConst.googleLogin),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'name': name,
          'profile_picture': profilePicture,
          'id_token': idToken, // Pass the Firebase ID token
        }),
      );
      log("status code ${response.statusCode}");
      log("body ${response.body}");
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        globalController.setJwtToken(data["token"]);
        UserModel user = UserModel.fromJson(data["user"]);
        Get.toNamed(Routes.EDITPROFILE,
            arguments: {"user": user, "authenticateBy": "email"});
      } else {
        Get.snackbar(
            "Failed", "Failed to sign in with Google ${response.body}");
        debugPrint('Failed to sign in with Google: ${response.body}');
      }
    } catch (e) {
      Get.snackbar("Failed", "Failed to sign in with Google $e");
      debugPrint('Failed to sign in with Google: $e');
    }
  }
}
