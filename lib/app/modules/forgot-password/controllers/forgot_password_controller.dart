import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:momento/app/core/widgets/app_snackbar.dart';

class ForgotPasswordController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  final isLoading = false.obs;

  Future<void> sendEmail() async {
    if (isLoading.value) return;
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;

    try {
      final email = emailController.text.trim();
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);

      AppSnackbar.success('Reset passsword sent, check your email');
    } on FirebaseAuthException catch (e) {
      AppSnackbar.error(e.code);
    } catch (e) {
      AppSnackbar.success(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
