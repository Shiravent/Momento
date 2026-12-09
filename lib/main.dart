import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:momento/firebase_options.dart';

import 'app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GoogleSignIn.instance.initialize();

  final isLoggedIn = FirebaseAuth.instance.currentUser != null;

  runApp(
    GetMaterialApp(
      title: "Momento",
      initialRoute: isLoggedIn ? Routes.HOME : Routes.LOGIN,
      getPages: AppPages.routes,
      themeMode: ThemeMode.system,
      theme: ThemeData(textTheme: GoogleFonts.poppinsTextTheme()),
      darkTheme: ThemeData(textTheme: GoogleFonts.poppinsTextTheme()),
    ),
  );
}
