import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_in_hour_final/constants/colors.dart';
import 'package:hire_in_hour_final/constants/sizes.dart';
import 'package:hire_in_hour_final/controllers/profile_controller.dart';
import 'package:hire_in_hour_final/models/user_model.dart';
import 'package:hire_in_hour_final/screens/user_profile_screen.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:lottie/lottie.dart';

class UpdateProfileScreen extends StatelessWidget {
  const UpdateProfileScreen({Key? key}) : super(key: key);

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
            "Edit Profile",
            style: GoogleFonts.montserrat(
                fontWeight: FontWeight.bold, fontSize: 20.0),
          ),
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(tDefaultSize),
            child: FutureBuilder(
              future: controller.getUserData(),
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
                              controller: fullName,
                              decoration: InputDecoration(
                                label: Text(
                                  "Full Name",
                                  style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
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
                              controller: email,
                              decoration: InputDecoration(
                                label: Text(
                                  "E-Mail ID",
                                  style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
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
                              controller: phoneNo,
                              decoration: InputDecoration(
                                label: Text(
                                  "Phone Number",
                                  style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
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
                            const SizedBox(
                              height: tFormHeight - 20,
                            ),
                            TextFormField(
                              controller: password,
                              decoration: InputDecoration(
                                label: Text(
                                  "Password",
                                  style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
                                ),
                                hintText: "Enter your password",
                                prefixIcon: Icon(
                                  Icons.fingerprint,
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
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () async{
                                  final updatedUserData = UserModel(
                                    id: userData.id,
                                    email: email.text.trim(),
                                    password: password.text.trim(),
                                    fullName: fullName.text.trim(),
                                    phoneNo: phoneNo.text.trim(),
                                    userType: "user"
                                  );
                                  await controller.updateRecord(updatedUserData);
                                },
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: tSecondaryColor,
                                    side: BorderSide.none,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8.0)))
                                ),
                                child: const Text("Edit Profile", style: TextStyle(fontFamily: 'Montserrat'),),
                              ),
                            )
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
