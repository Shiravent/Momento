import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:momento/app/core/theme/app_colors.dart';
import 'package:momento/app/core/widgets/app_text_field.dart';
import 'package:momento/app/routes/app_pages.dart';

import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);

    return Scaffold(
      backgroundColor: c.base,
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return Center(child: CircularProgressIndicator(color: c.mauve));
          }

          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Form(
                  key: controller.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Logo
                      // Center(
                      //   child: Container(
                      //     width: 72,
                      //     height: 72,
                      //     decoration: BoxDecoration(
                      //       color: c.mauve.withAlpha(40),
                      //       shape: BoxShape.circle,
                      //     ),
                      //     child: Icon(
                      //       Icons.flight_takeoff_rounded,
                      //       size: 34,
                      //       color: c.mauve,
                      //     ),
                      //   ),
                      // ),
                      // const SizedBox(height: 24),

                      // Judul
                      Text(
                        'Welcome back',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: c.text,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Sign in to continue planning your trips',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14, color: c.subtext0),
                      ),
                      const SizedBox(height: 32),

                      // Email
                      AppTextField(
                        label: 'Email',
                        icon: Icons.email_rounded,
                        controller: controller.emailController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Email required';
                          } else if (!GetUtils.isEmail(value)) {
                            return 'Enter a valid email';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 16),

                      // Password
                      Obx(
                        () => AppTextField(
                          controller: controller.passwordController,
                          obscureText: controller.isPasswordHidden.value,
                          textInputAction: TextInputAction.done,
                          suffix: IconButton(
                            onPressed: controller.isPasswordHidden.toggle,
                            icon: Icon(
                              controller.isPasswordHidden.value
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: c.overlay1,
                            ),
                          ),
                          validator: (v) => (v == null || v.isEmpty)
                              ? 'Password is required'
                              : null,
                          label: 'Password  ',
                          icon: Icons.lock_outline_rounded,
                        ),
                      ),

                      Align(
                        alignment: AlignmentGeometry.centerLeft,
                        child: TextButton(
                          onPressed: () => Get.toNamed(Routes.FORGOT_PASSWORD),
                          child: Text(
                            'Forgot your password?',
                            style: TextStyle(color: c.text),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Tombol login
                      FilledButton(
                        onPressed: () => controller.signInWithEmail(),
                        style: FilledButton.styleFrom(
                          backgroundColor: c.mauve,
                          foregroundColor: c.base,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Sign in',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Divider
                      Row(
                        children: [
                          Expanded(child: Divider(color: c.surface1)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              'or',
                              style: TextStyle(color: c.overlay1),
                            ),
                          ),
                          Expanded(child: Divider(color: c.surface1)),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Google
                      OutlinedButton.icon(
                        onPressed: () => controller.signInWithGoogle(),
                        icon: FaIcon(
                          FontAwesomeIcons.google,
                          size: 18,
                          color: Colors.blue,
                        ),
                        label: Text(
                          'Sign in with Google',
                          style: TextStyle(
                            color: c.text,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: BorderSide(color: c.surface2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Register
                      TextButton(
                        onPressed: () => Get.toNamed(Routes.REGISTER),
                        child: Text.rich(
                          // style: TextStyle(fontSize: 12),
                          textAlign: TextAlign.center,
                          TextSpan(
                            style: TextStyle(color: c.subtext0),
                            children: [
                              const TextSpan(text: "Didn't have an account? "),
                              TextSpan(
                                text: 'Sign up',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: c.mauve,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
