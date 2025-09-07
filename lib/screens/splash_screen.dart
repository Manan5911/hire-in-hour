import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_in_hour_final/constants/colors.dart';
import 'package:hire_in_hour_final/constants/sizes.dart';
import 'package:hire_in_hour_final/controllers/splash_screen_controller.dart';
import 'package:hire_in_hour_final/screens/welcome_screen.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({Key? key}) : super(key: key);

  final splashController = Get.put(SplashScreenController());
  @override
  Widget build(BuildContext context) {
    splashController.startAnimation();
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Obx(
          () => AnimatedPositioned(
                top: 80,
                left: splashController.animate.value ? 70 : -40,
                duration: const Duration(milliseconds: 4000),
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 3000),
                  opacity: splashController.animate.value ? 1 : 0,
                  child: Column(
                    children: [
                      Text("Hire in Hour", style: GoogleFonts.montserrat(fontWeight: FontWeight.bold, fontSize: 35, color: Colors.black),),
                      Text("a service by DGTLMart", style: GoogleFonts.montserrat(fontSize: 22, fontStyle: FontStyle.italic, color: tSecondaryColor),)
                    ],
                  ),
                )),
          ),
          Obx(
          () => AnimatedPositioned(
              duration: const Duration(milliseconds: 4000),
              bottom: splashController.animate.value ? 100 : 0,
              left: 55,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 3000),
                opacity: splashController.animate.value ? 1 : 0,
                child: Container(
                    height: height * 0.7,
                    width: width * 0.7,
                    child: Lottie.asset('assets/images/96602-qr-code-loader.json')),
              ),
            ),
          )
        ],
      ),
    );
  }
}
