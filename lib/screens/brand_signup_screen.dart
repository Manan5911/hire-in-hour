import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_in_hour_final/constants/colors.dart';
import 'package:hire_in_hour_final/constants/sizes.dart';
import 'package:hire_in_hour_final/controllers/signup_controller.dart';
import 'package:hire_in_hour_final/models/company_model.dart';
import 'package:lottie/lottie.dart';

class BrandSignupScreen extends StatefulWidget {
  const BrandSignupScreen({Key? key}) : super(key: key);

  @override
  State<BrandSignupScreen> createState() => _BrandSignupScreenState();
}

class _BrandSignupScreenState extends State<BrandSignupScreen> {
  final controller = Get.put(SignUpController());
  static final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery
        .of(context)
        .size
        .height;
    var width = MediaQuery
        .of(context)
        .size
        .width;
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(tDefaultSize),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                    height: height * 0.3,
                    width: width * 0.3,
                    child: Lottie.asset('assets/images/127341-registration-by-ezra-whittaker.json')),
                Text(
                  "Get On Board!",
                  style: GoogleFonts.montserrat(fontSize: 28,
                    color: Colors.black,
                    height: 2,),
                ),
                Text(
                  "Create your profile to start your journey.",
                  style: GoogleFonts.montserrat(fontSize: 15, color: Colors.grey,),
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
                          controller: controller.companyName,
                          decoration: InputDecoration(
                            label: Text(
                              "Company Name",
                              style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
                            ),
                            hintText: "Enter company name",
                            prefixIcon: Icon(
                              Icons.business_center,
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
                          decoration: InputDecoration(
                            label: Text(
                              "E-Mail ID",
                              style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
                            ),
                            hintText: "Enter company email",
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
                          controller: controller.contactName,
                          decoration: InputDecoration(
                            label: Text(
                              "Contact Person Name",
                              style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
                            ),
                            hintText: "Enter full name",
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
                          controller: controller.contactEmail,
                          decoration: InputDecoration(
                            label: Text(
                              "Contact Person E-Mail ID",
                              style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
                            ),
                            hintText: "Enter person's email",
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
                          controller: controller.companyPhoneNo,
                          decoration: InputDecoration(
                            label: Text(
                              "Phone Number",
                              style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
                            ),
                            hintText: "Enter your phone number",
                            prefixIcon: Icon(
                              Icons.phone_in_talk_rounded,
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
                          style: GoogleFonts.montserrat(),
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
                                    final company = CompanyModel(
                                      companyName: controller.companyName.text.trim(),
                                      companyPassword: controller.companyPassword.text.trim(),
                                      companyEmail: controller.companyEmail.text.trim(),
                                      contactEmail: controller.contactEmail.text.trim(),
                                      contactName: controller.contactName.text.trim(),
                                      companyPhoneNo: controller.companyPhoneNo.text.trim(),
                                    );
                                    SignUpController.instance.createCompany(company);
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
                          onPressed: () {},
                          child: Text.rich(TextSpan(
                              text: "Already have an Account? ",
                              style: GoogleFonts.montserrat(color: tSecondaryColor),
                              children: [TextSpan(
                                  text: "Login",
                                  style: GoogleFonts.montserrat(color: Colors.blue))
                              ]))),
                    )
                  ],
                )
              ],

            ),
          ),
        ),
      ),
    );
  }
}
