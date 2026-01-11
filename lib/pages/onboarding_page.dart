import 'package:flutter/material.dart';
import 'package:package_del_app/Admin/admin_login.dart';
import 'package:package_del_app/pages/loginpage.dart';
import 'package:package_del_app/service/widget_support.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(50),
              child: Image.asset("assets/onboardingpage.png"),
            ),
            SizedBox(height: 10),
            Text(
              "Track your Parcel\nfrom anywhere",
              textAlign: TextAlign.center,
              style: AppWidget.HeadLineTextfieldStyle(30.0),
            ),
            SizedBox(height: 10),
            Text(
              "Check the progress\nof your delivery",
              textAlign: TextAlign.center,
              style: AppWidget.SimpleTextfieldStyle(),
            ),
            SizedBox(height: 20),
            Material(
              borderRadius: BorderRadius.circular(40),
              elevation: 3.0,
              child: Container(
                width: MediaQuery.of(context).size.width / 2,
                height: 70,
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 248, 174, 57),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Loginpage()),
                      );
                    },
                    child: Text(
                      "Track Now",
                      style: AppWidget.WhiteTextfieldStyle(20),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AdminLogin()),
                );
              },
              child: Text(
                'Continue as Admin!',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
