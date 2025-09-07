import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_in_hour_final/constants/colors.dart';
import 'package:hire_in_hour_final/constants/sizes.dart';
import 'package:hire_in_hour_final/controllers/signup_controller.dart';
import 'package:hire_in_hour_final/models/user_model.dart';
import 'package:hire_in_hour_final/screens/user_login_screen.dart';
import 'package:lottie/lottie.dart';

class UserSignupScreen extends StatefulWidget {
  const UserSignupScreen({Key? key}) : super(key: key);

  @override
  State<UserSignupScreen> createState() => _UserSignupScreenState();
}

class _UserSignupScreenState extends State<UserSignupScreen> {
  static final _formKey = GlobalKey<FormState>();
  final controller = Get.put(SignUpController());
  @override
  Widget build(BuildContext context) {
    // var height = MediaQuery.of(context).size.height;
    // var width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        body: LayoutBuilder(
          builder: (BuildContext ctx, BoxConstraints constraints) {
            return
            SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.all(tDefaultSize),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                        height: constraints.maxHeight * 0.3,
                        width: constraints.maxWidth * 0.3,
                        child: Lottie.asset(
                            'assets/images/127341-registration-by-ezra-whittaker.json')),
                    Text(
                      "Get On Board!",
                      style: GoogleFonts.montserrat(fontSize: 28,
                        color: Colors.black,
                        height: 2,),
                    ),
                    Text(
                      "Create your profile to start your journey.",
                      style: GoogleFonts.montserrat(fontSize: 15,
                        color: Colors.grey,)
                    ),
                    Container(
                      padding:
                      const EdgeInsets.symmetric(vertical: tFormHeight - 10),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextFormField(
                              controller: controller.fullName,
                              decoration: InputDecoration(
                                label: Text(
                                  "Full Name",
                                  style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
                                ),
                                hintText: "Enter your full name",
                                prefixIcon: Icon(
                                  Icons.person,
                                  color: Colors.blue,
                                ),
                                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8.0))),
                                labelStyle: TextStyle(color: tSecondaryColor, fontFamily: 'Montserrat'),
                                focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        width: 2.0, color: tSecondaryColor)),
                              ),
                              style: GoogleFonts.montserrat(),
                            ),
                            const SizedBox(
                              height: tFormHeight - 20,
                            ),
                            TextFormField(
                              controller: controller.email,
                              decoration: InputDecoration(
                                label: Text(
                                  "E-Mail ID",
                                  style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
                                ),
                                hintText: "Enter you email",
                                prefixIcon: Icon(
                                  Icons.email,
                                  color: Colors.blue,
                                ),
                                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8.0))),
                                labelStyle: TextStyle(color: tSecondaryColor, fontFamily: 'Montserrat'),
                                focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        width: 2.0, color: tSecondaryColor)),
                              ),
                              style: GoogleFonts.montserrat(),
                            ),
                            const SizedBox(
                              height: tFormHeight - 20,
                            ),
                            TextFormField(
                              controller: controller.phoneNo,
                              decoration: InputDecoration(
                                label: Text(
                                  "Phone Number",
                                  style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
                                ),
                                hintText: "Enter your phone number",
                                prefixIcon: Icon(
                                  Icons.phone_in_talk,
                                  color: Colors.blue,
                                ),
                                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8.0))),
                                labelStyle: TextStyle(color: tSecondaryColor, fontFamily: 'Montserrat'),
                                focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        width: 2.0, color: tSecondaryColor)),
                              ),
                              style: GoogleFonts.montserrat(),
                            ),
                            const SizedBox(
                              height: tFormHeight - 20,
                            ),
                            TextFormField(
                              controller: controller.password,
                              decoration: InputDecoration(
                                label: Text(
                                  "Password",
                                  style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
                                ),
                                hintText: "Enter your password",
                                prefixIcon: Icon(
                                  Icons.lock,
                                  color: Colors.blue,
                                ),
                                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8.0))),
                                labelStyle: TextStyle(color: tSecondaryColor, fontFamily: 'Montserrat'),
                                focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        width: 2.0, color: tSecondaryColor)),
                              ),
                              style: GoogleFonts.montserrat()
                            ),
                            const SizedBox(
                              height: tFormHeight - 10,
                            ),
                            SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                    onPressed: () {
                                      if (_formKey.currentState!.validate()) {
                                        // SignUpController.instance.registerUser(
                                        //     controller.email.text.trim(),
                                        //     controller.password.text.trim());
                                        final user = UserModel(
                                          email: controller.email.text.trim(),
                                          password: controller.password.text.trim(),
                                          fullName: controller.fullName.text.trim(),
                                          phoneNo: controller.phoneNo.text.trim(),
                                        );
                                        SignUpController.instance.createUser(user);
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8.0)))),
                                    child: Text(
                                      "Signup".toUpperCase(),
                                      style: GoogleFonts.montserrat(color: Colors.white),
                                    ))),
                          ],
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(
                          height: tFormHeight - 30,
                        ),
                        Center(
                          child: TextButton(
                              onPressed: () => Get.to(() => LoginScreen()),
                              child: Text.rich(TextSpan(
                                  text: "Already have an Account? ",
                                  style: GoogleFonts.montserrat(color: tSecondaryColor),
                                  children: [
                                    TextSpan(
                                        text: "Login",
                                        style: GoogleFonts.montserrat(color: Colors.blue))
                                  ]))),
                        )
                      ],
                    )
                  ],
                ),
              ),
            );
          }),
      ),
    );
  }
}
