import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_in_hour_final/constants/colors.dart';
import 'package:hire_in_hour_final/constants/sizes.dart';
import 'package:hire_in_hour_final/controllers/signup_controller.dart';
import 'package:hire_in_hour_final/screens/forget_password_mail_screen.dart';
import 'package:hire_in_hour_final/screens/otp_sccreen.dart';
import 'package:lottie/lottie.dart';

class BrandLoginScreen extends StatefulWidget {
  const BrandLoginScreen({Key? key}) : super(key: key);

  @override
  State<BrandLoginScreen> createState() => _BrandLoginScreenState();
}

class _BrandLoginScreenState extends State<BrandLoginScreen> {
  static final _formKey = GlobalKey<FormState>();
  final controller = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
          backgroundColor: tWhiteColor,
          body: SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.all(tDefaultSize),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                        height: height * 0.3,
                        width: width * 0.3,
                        child: Lottie.asset('assets/images/109211-user-profile.json')),
                    Padding(
                      padding: const EdgeInsets.only(top: 0),
                      child: Text(
                        "Welcome Back,",
                        style: GoogleFonts.montserrat(
                          fontSize: 28,
                          color: Colors.black,
                          height: 2,
                        ),
                      ),
                    ),
                    Text(
                      "make it work, make it right, make it fast",
                      style: GoogleFonts.montserrat(
                        fontSize: 15, color: Colors.grey,
                      ),
                    ),
                    Form(
                      key: _formKey,
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: tFormHeight - 10),
                        child: Column(
                          children: [
                            TextFormField(
                              controller: controller.companyEmail,
                              decoration: const InputDecoration(
                                prefixIcon: Icon(Icons.person, color: Colors.blue),
                                labelText: "Email",
                                hintText: "Enter company email",
                                labelStyle: TextStyle(color: tSecondaryColor, fontFamily: 'Montesrrat', fontWeight: FontWeight.bold),
                                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8.0))),
                                focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(width: 2.0, color: tSecondaryColor)
                                ),
                              ),
                              style: GoogleFonts.montserrat(),
                            ),
                            SizedBox(
                              height: tFormHeight - 20,
                            ),
                            TextFormField(
                              controller: controller.companyPassword,
                              decoration: const InputDecoration(
                                prefixIcon: Icon(Icons.lock, color: Colors.blue),
                                labelText: "Password",
                                hintText: "Enter the password",
                                labelStyle: TextStyle(color: tSecondaryColor, fontFamily: 'Montserrat', fontWeight: FontWeight.bold),
                                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8.0))),
                                focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(width: 2.0, color: tSecondaryColor)
                                ),
                                suffixIcon: IconButton(
                                    onPressed: null,
                                    icon: Icon(Icons.remove_red_eye_sharp, color: tSecondaryColor)),
                              ),
                              style: GoogleFonts.montserrat(),
                            ),
                            SizedBox(
                              height: tFormHeight - 20,
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                  onPressed: (){
                                    showModalBottomSheet(
                                        context: context,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20.0),
                                        ),
                                        builder: (context) => Container(
                                          padding: const EdgeInsets.all(
                                              tDefaultSize),
                                          child: Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Make Selection!",
                                                style: GoogleFonts.montserrat(fontSize: 22,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.bold,
                                                  height: 2,),
                                              ),
                                              Text(
                                                  "Select one of the options given below to reset your password.",
                                                  style: GoogleFonts.montserrat(fontSize: 16)),
                                              const SizedBox(
                                                height: 30.0,
                                              ),
                                              GestureDetector(
                                                onTap: (){
                                                  //to close the modal sheet
                                                  Navigator.pop(context);
                                                  Get.to(() => const ForgetPasswordMailScreen());
                                                },
                                                child: Container(
                                                  padding:
                                                  const EdgeInsets.all(20.0),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                    BorderRadius.circular(
                                                        10.0),
                                                    color: Colors.grey.shade200,
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      const Icon(
                                                        Icons
                                                            .mail_outline_rounded,
                                                        size: 60.0,
                                                      ),
                                                      SizedBox(width: 10,),
                                                      Column(
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                        children: [
                                                          Text("E-Mail", style: GoogleFonts.montserrat(fontSize: 18,
                                                            color: Colors.black,)),
                                                          Text("Reset via E-Mail verification",
                                                              style: GoogleFonts.montserrat(fontSize: 14)),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(height: 20.0,),
                                              GestureDetector(
                                                onTap: (){
                                                  Navigator.pop(context);
                                                  Get.to(() => const OTPScreen());
                                                },
                                                child: Container(
                                                  padding:
                                                  const EdgeInsets.all(20.0),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                    BorderRadius.circular(
                                                        10.0),
                                                    color: Colors.grey.shade200,
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      const Icon(
                                                        Icons
                                                            .mobile_friendly_rounded,
                                                        size: 60.0,
                                                      ),
                                                      SizedBox(width: 10,),
                                                      Column(
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                        children: [
                                                          Text("Phone No.", style: GoogleFonts.montserrat(fontSize: 18,
                                                            color: Colors.black,)),
                                                          Text("Reset via OTP verification",
                                                              style: GoogleFonts.montserrat(fontSize: 14)),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ));
                                  },
                                  child: Text(
                                    "Forgot Password?",
                                    style: GoogleFonts.montserrat(color: Colors.black),
                                  )),
                            ),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                  onPressed: () {
                                    if (_formKey.currentState!.validate()) {
                                      SignUpController.instance.loginCompany(
                                          controller.companyEmail.text.trim(),
                                          controller.companyPassword.text.trim());
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8.0)))),
                                  child: Text(
                                    "Login".toUpperCase(),
                                    style: GoogleFonts.montserrat(color: Colors.white),
                                  )),
                            )
                          ],
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(
                          height: tFormHeight - 20,
                        ),
                        Center(
                          child: TextButton(
                              onPressed: () {},
                              child: Text.rich(TextSpan(
                                  text: "Don't have an Account? ",
                                  style: GoogleFonts.montserrat(color: tSecondaryColor),
                                  children: [TextSpan(
                                      text: "Signup", style: GoogleFonts.montserrat(color: Colors.blue))]))),
                        )
                      ],
                    )
                  ],
                ),
              ))),
    );
  }
}
