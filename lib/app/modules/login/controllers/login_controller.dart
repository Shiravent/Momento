import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:momento/app/core/widgets/app_snackbar.dart';
import 'package:momento/app/routes/app_pages.dart';

class LoginController extends GetxController {
  // form variables
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs; // loading state

  final isPasswordHidden = true.obs; // obscure pass state

  @override
  void onClose() {
    super.onClose();
    emailController.dispose();
    passwordController.dispose();
  }

  Future<void> signInWithEmail() async {
    if (isLoading.value) return;
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;

    try {
      final email = emailController.text.trim();
      final password = passwordController.text;

      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user!;

      AppSnackbar.success('Welcome back ${user.displayName}');

      Get.offAndToNamed(Routes.HOME);
    } on FirebaseException catch (e) {
      AppSnackbar.error(e.code);
    } catch (e) {
      AppSnackbar.error(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signInWithGoogle() async {
    if (isLoading.value) return;

    try {
      final googleAccount = await GoogleSignIn.instance.authenticate();
      isLoading.value = true;

      final idToken = googleAccount.authentication.idToken;
      if (idToken == null || idToken.isEmpty) {
        await GoogleSignIn.instance.signOut();
        AppSnackbar.error('Failed sign in with Google');
        return;
      }

      final credential = GoogleAuthProvider.credential(idToken: idToken);
      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );

      final user = userCredential.user;
      if (user == null) {
        await GoogleSignIn.instance.signOut();
        AppSnackbar.error('Failed sign in with Google');
        return;
      }

      // Cek dokumen Firestore, bukan hanya isNewUser
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      if (!doc.exists) {
        if (userCredential.additionalUserInfo?.isNewUser ?? false) {
          await user.delete(); // akun baru yang tidak sengaja terbuat
        } else {
          await FirebaseAuth.instance.signOut();
        }

        await GoogleSignIn.instance.signOut();
        AppSnackbar.error('Account not registered. Please sign up first');
        return;
      }

      Get.offAndToNamed(Routes.HOME);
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
