import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_in_hour_final/constants/colors.dart';
import 'package:hire_in_hour_final/constants/sizes.dart';
import 'package:hire_in_hour_final/screens/otp_sccreen.dart';
import 'package:lottie/lottie.dart';

class ForgetPasswordMailScreen extends StatelessWidget {
  const ForgetPasswordMailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(tDefaultSize),
            child: Column(
              children: [
                SizedBox(
                  height: tDefaultSize * 4,
                ),
                Center(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                          height: height * 0.3,
                          width: width * 0.3,
                          child: Lottie.asset(
                              'assets/images/112418-forgot-password.json')),
                      const SizedBox(
                        height: 30.0,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 0),
                        child: Text(
                          "Forget Password",
                          style: GoogleFonts.montserrat(fontSize: 28,
                            color: Colors.black,
                            height: 2,),
                        ),
                      ),
                      Text(
                        "Don't worry! We've got your back",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.montserrat(fontSize: 15,
                          color: Colors.grey,),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: tFormHeight,
                ),
                Form(
                    child: Column(
                  children: [
                    TextFormField(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.mail_outline_rounded,
                              color: tSecondaryColor),
                          labelText: "Email",
                          hintText: "Enter your email",
                          labelStyle: TextStyle(color: tSecondaryColor, fontFamily: 'Montserrat'),
                          border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8.0))),
                          focusedBorder: OutlineInputBorder(
                              borderSide:
                                  BorderSide(width: 2.0, color: tSecondaryColor)),
                        ),
                        style: GoogleFonts.montserrat()),
                    const SizedBox(height: 20.0,),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(onPressed: (){
                        Get.to(()=>OTPScreen());
                      }, style: ElevatedButton.styleFrom(
                          backgroundColor: tSecondaryColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8.0)))),child: Text("Next".toUpperCase(), style: GoogleFonts.montserrat())),
                    )
                  ],
                ))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
