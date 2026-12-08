import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract final class AppSnackbar {
  // const AppSnackbar._();

  static void success(
    String desc, {
    String title = 'Success',
    IconData icon = Icons.check_circle_rounded,
  }) => _show(title, desc, true, icon);

  static void error(
    String desc, {
    String title = 'Error',
    IconData icon = Icons.error_outline_rounded,
  }) => _show(title, desc, false, icon);

  static void _show(String title, String desc, bool isTrue, IconData icon) {
    Get.snackbar(
      title,
      desc,
      icon: Icon(icon, color: const Color(0xFFFFFFFF)),
      backgroundColor: isTrue ? Colors.green : Colors.red,
      colorText: Colors.white,
    );
  }
}
