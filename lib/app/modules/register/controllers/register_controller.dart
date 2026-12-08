import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:momento/app/core/helper/auth_error.dart';
import 'package:momento/app/core/widgets/app_snackbar.dart';
import 'package:momento/app/data/services/user_service.dart';

class RegisterController extends GetxController {
  // form variables
  final formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmationPasswordController = TextEditingController();

  final isLoading = false.obs; // form state

  final _service = UserService(); // service

  @override
  void onClose() {
    super.onClose();
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmationPasswordController.dispose();
  }

  Future<void> signUpWithEmail() async {
    if (isLoading.value) return;
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;

    try {
      final username = usernameController.text.trim();
      final email = emailController.text.trim();
      final password = passwordController.text;

      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      final user = credential.user!;

      await user.updateDisplayName(username);
      _service.insertNewUser(user.uid, username, email);

      Get.back();

      AppSnackbar.success(
        'Account successfully created. Now you can planning and capture your trip.',
      );
    } on FirebaseException catch (e) {
      AppSnackbar.error(AuthError.message(e));
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signUpWithGoogle() async {
    if (isLoading.value) return;

    try {
      final googleAccount = await GoogleSignIn.instance.authenticate();
      isLoading.value = true;

      final idToken = googleAccount.authentication.idToken;
      if (idToken == null) {
        await GoogleSignIn.instance.signOut();
        AppSnackbar.error('Failed to sign up with Google');
        return;
      }

      final credential = GoogleAuthProvider.credential(idToken: idToken);
      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );

      final user = userCredential.user;
      if (user == null) {
        await FirebaseAuth.instance.signOut();
        await GoogleSignIn.instance.signOut();
        AppSnackbar.error('Failed to sign up with Google');
        return;
      }

      final email = user.email ?? googleAccount.email;

      final isNewUser = userCredential.additionalUserInfo?.isNewUser ?? false;
      if (!isNewUser) {
        await FirebaseAuth.instance.signOut();
        await GoogleSignIn.instance.signOut();
        AppSnackbar.error('Google account already registered. Please sign in');
        return;
      }

      final displayName =
          user.displayName ??
          googleAccount.displayName ??
          email.split('@').first;

      await _service.insertNewUser(
        user.uid,
        displayName,
        email,
        user.photoURL ?? googleAccount.photoUrl,
      );

      Get.back();
      AppSnackbar.success(
        'Account successfully created. Now you can planning and capture your trip.',
      );
    } on FirebaseException catch (e) {
      AppSnackbar.error(e.code);
    } on GoogleSignInException catch (e) {
      if (e.code.name != 'canceled') {
        AppSnackbar.error(e.code.name);
      }
    } catch (e) {
      AppSnackbar.error(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
