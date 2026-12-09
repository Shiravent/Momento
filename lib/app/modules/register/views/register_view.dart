import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:get/get.dart';
import 'package:momento/app/core/theme/app_colors.dart';
import 'package:momento/app/core/widgets/app_text_field.dart';

import '../controllers/register_controller.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);

    return Scaffold(
      appBar: AppBar(),

      body: Center(
        child: Obx(() {
          if (controller.isLoading.value) {
            return CircularProgressIndicator();
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 420),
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
                      'Sign up',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: c.text,
                      ),
                    ),
                    // const SizedBox(height: 8),
                    // Text(
                    //   'Create new account',
                    //   textAlign: TextAlign.center,
                    //   style: TextStyle(fontSize: 14, color: c.subtext0),
                    // ),
                    const SizedBox(height: 32),

                    // Username
                    AppTextField(
                      label: 'Username',
                      icon: Icons.person,
                      controller: controller.usernameController,
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Username required';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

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
                    AppTextField(
                      controller: controller.passwordController,
                      obscureText: true,
                      textInputAction: TextInputAction.next,
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return 'Password is required';
                        }

                        return null;
                      },
                      label: 'Password',
                      icon: Icons.lock_outline_rounded,
                    ),

                    const SizedBox(height: 16),

                    // Confirmation Password
                    AppTextField(
                      controller: controller.confirmationPasswordController,
                      textInputAction: TextInputAction.done,
                      obscureText: true,
                      validator: (v) {
                        final password = controller.passwordController.text;

                        if (v == null || v.isEmpty) {
                          return 'Confirmation password is required';
                        } else if (v != password) {
                          return "Didn't match";
                        }

                        return null;
                      },
                      label: 'Confirmation Password',
                      icon: Icons.lock_outline_rounded,
                    ),

                    const SizedBox(height: 24),

                    // Tombol daftar
                    FilledButton(
                      onPressed: () => controller.signUpWithEmail(),
                      style: FilledButton.styleFrom(
                        backgroundColor: c.mauve,
                        foregroundColor: c.base,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Sign up',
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
                      onPressed: () => controller.signUpWithGoogle(),
                      icon: FaIcon(
                        FontAwesomeIcons.google,
                        size: 18,
                        color: Colors.blue,
                      ),
                      label: Text(
                        'Sign up with Google',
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
                      onPressed: () => Get.back(),
                      child: Text.rich(
                        TextSpan(
                          style: TextStyle(color: c.subtext0),
                          children: [
                            const TextSpan(text: "Already have account? "),
                            TextSpan(
                              text: 'Sign in',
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
          );
        }),
      ),
    );
  }
}
