import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_in_hour_final/constants/colors.dart';
import 'package:hire_in_hour_final/constants/sizes.dart';
import 'package:hire_in_hour_final/controllers/profile_controller.dart';
import 'package:hire_in_hour_final/models/user_model.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:lottie/lottie.dart';

class UserDataScreen extends StatelessWidget {
  late String email;
  UserDataScreen({required this.email});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.black,
          leading: IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(LineAwesomeIcons.angle_left),
          ),
          title: Text(
            "User Profile",
            style: GoogleFonts.montserrat(
                fontWeight: FontWeight.bold, fontSize: 20.0),
          ),
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(tDefaultSize),
            child: FutureBuilder(
              future: controller.getUserDataViaEmail(email),
              builder: (context, snapshot){
                if(snapshot.connectionState == ConnectionState.done){
                  if(snapshot.hasData){
                    UserModel userData = snapshot.data as UserModel;

                    final email = TextEditingController(text: userData.email);
                    final password = TextEditingController(text: userData.password);
                    final fullName = TextEditingController(text: userData.fullName);
                    final phoneNo = TextEditingController(text: userData.phoneNo);

                    return Column(
                      children: [
                        SizedBox(
                          width: 120,
                          height: 120,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Lottie.asset('assets/images/48876-user-outlined.json'),
                          ),
                        ),
                        const SizedBox(
                          height: 50,
                        ),
                        Form(child: Column(
                          children: [
                            TextFormField(
                              readOnly: true,
                              controller: fullName,
                              decoration: InputDecoration(
                                label: Text(
                                  "Full Name",
                                  style: GoogleFonts.montserrat(),
                                ),
                                hintText: "Enter your full name",
                                prefixIcon: Icon(
                                  Icons.person_outline_rounded,
                                  color: tSecondaryColor,
                                ),
                                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8.0))),
                                labelStyle: TextStyle(color: tSecondaryColor),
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
                              readOnly: true,
                              controller: email,
                              decoration: InputDecoration(
                                label: Text(
                                  "E-Mail ID",
                                  style: GoogleFonts.montserrat(),
                                ),
                                hintText: "Enter you email",
                                prefixIcon: Icon(
                                  Icons.email_outlined,
                                  color: tSecondaryColor,
                                ),
                                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8.0))),
                                labelStyle: TextStyle(color: tSecondaryColor),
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
                              readOnly: true,
                              controller: phoneNo,
                              decoration: InputDecoration(
                                label: Text(
                                  "Phone Number",
                                  style: GoogleFonts.montserrat(),
                                ),
                                hintText: "Enter your phone number",
                                prefixIcon: Icon(
                                  Icons.numbers,
                                  color: tSecondaryColor,
                                ),
                                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8.0))),
                                labelStyle: TextStyle(color: tSecondaryColor),
                                focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        width: 2.0, color: tSecondaryColor)),
                              ),
                              style: GoogleFonts.montserrat(),
                            ),
                            const SizedBox(height: tFormHeight,),
                          ],
                        ),)
                      ],
                    );
                  } else if(snapshot.hasError){
                    return Center(child: Text(snapshot.error.toString()));
                  } else {
                    return const Center(child: Text("Something went wrong"));
                  }
                } else{
                  return Center(child: CircularProgressIndicator());
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
