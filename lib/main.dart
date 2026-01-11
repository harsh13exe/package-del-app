import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:package_del_app/Admin/admin_login.dart';
import 'package:package_del_app/Admin/home_admin.dart';
import 'package:package_del_app/Admin/manager_user.dart';
import 'package:package_del_app/Admin/order_admin.dart';
import 'package:package_del_app/firebase_options.dart';
import 'package:package_del_app/pages/bottomnav.dart';
import 'package:package_del_app/pages/home.dart';
import 'package:package_del_app/pages/loginpage.dart';
import 'package:package_del_app/pages/onboarding_page.dart';
import 'package:package_del_app/pages/order.dart';
import 'package:package_del_app/pages/post.dart';
import 'package:package_del_app/pages/signup.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseAppCheck.instance.activate(
    androidProvider: AndroidProvider.playIntegrity, // for Android
  );
  await FirebaseAuth.instance.setSettings(
    appVerificationDisabledForTesting: true,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: OnboardingPage(),
    );
  }
}
