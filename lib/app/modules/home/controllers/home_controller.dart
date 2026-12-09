import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:momento/app/routes/app_pages.dart';

class HomeController extends GetxController {
  Future<void> signOutAccount() async {
    // await FirebaseAuth.instance.signOut();
    // await GoogleSignIn.instance.signOut();
    Get.offAllNamed(Routes.LOGIN);
  }
}
