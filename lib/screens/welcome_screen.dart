import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_in_hour_final/constants/colors.dart';
import 'package:hire_in_hour_final/constants/sizes.dart';
import 'package:get/get.dart';
import 'package:hire_in_hour_final/screens/brand_login_screen.dart';
import 'package:hire_in_hour_final/screens/brand_signup_screen.dart';
import 'package:hire_in_hour_final/screens/user_login_screen.dart';
import 'package:hire_in_hour_final/screens/user_signup_screen.dart';
import 'package:lottie/lottie.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: tWhiteColor,
      body: Container(
          padding: EdgeInsets.all(tDefaultSize),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                    height: height * 0.5,
                    width: width * 0.8,
                    child: Lottie.asset('assets/images/37332-service-icons.json')),
                Column(
                  children: [
                    Text(
                      "Get Your Work Done!",
                      style: GoogleFonts.montserrat(fontSize: 28,
                        color: Colors.black,
                        height: 2,)
                    ),
                    Text(
                      "Experience our high-quality and cost-effective services",
                      style: GoogleFonts.montserrat(fontSize: 15,
                        color: Colors.grey[700],),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                        child: OutlinedButton(
                            onPressed: () => Get.to(() => LoginScreen()),
                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8.0))),
                              foregroundColor: tSecondaryColor,
                              side: BorderSide(color: tSecondaryColor),
                              padding:
                                  EdgeInsets.symmetric(vertical: tButtonHeight),
                            ),
                            child: Text(
                              "Login as User".toUpperCase(),
                              style: GoogleFonts.montserrat(),
                            ))),
                    SizedBox(
                      width: 10.0,
                    ),
                    Expanded(
                        child: ElevatedButton(
                            onPressed: () => Get.to(() => const UserSignupScreen()),
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8.0))),
                              foregroundColor: tWhiteColor,
                              backgroundColor: tSecondaryColor,
                              side: BorderSide(color: tSecondaryColor),
                              padding:
                                  EdgeInsets.symmetric(vertical: tButtonHeight),
                            ),
                            child: Text(
                              "Register as User".toUpperCase(),
                              style: GoogleFonts.montserrat(),
                            ))),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                        child: OutlinedButton(
                            onPressed: () => Get.to(() => const BrandLoginScreen()),
                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8.0))),
                              foregroundColor: tSecondaryColor,
                              side: BorderSide(color: tSecondaryColor),
                              padding:
                                  EdgeInsets.symmetric(vertical: tButtonHeight),
                            ),
                            child: Text(
                              "Login as Brand".toUpperCase(),
                              style: GoogleFonts.montserrat(),
                            ))),
                  ],
                ),
              ])),
    );
  }
}
