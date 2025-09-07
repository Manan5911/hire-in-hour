import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_in_hour_final/constants/colors.dart';
import 'package:hire_in_hour_final/constants/sizes.dart';
import 'package:hire_in_hour_final/controllers/profile_controller.dart';
import 'package:hire_in_hour_final/models/company_model.dart';
import 'package:hire_in_hour_final/models/user_model.dart';
import 'package:hire_in_hour_final/screens/user_profile_screen.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:lottie/lottie.dart';

class BrandEditProfileScreen extends StatelessWidget {
  const BrandEditProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    return Scaffold(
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
            future: controller.getCompanyData(),
            builder: (context, snapshot){
              if(snapshot.connectionState == ConnectionState.done){
                if(snapshot.hasData){
                  CompanyModel companyData = snapshot.data as CompanyModel;

                  final companyEmail = TextEditingController(text: companyData.companyEmail);
                  final companyName = TextEditingController(text: companyData.companyName);
                  final companyPassword = TextEditingController(text: companyData.companyPassword);
                  final companyPhoneNo = TextEditingController(text: companyData.companyPhoneNo);
                  final contactEmail = TextEditingController(text: companyData.contactEmail);
                  final contactName = TextEditingController(text: companyData.contactName);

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
                            controller: companyName,
                            decoration: InputDecoration(
                              label: Text(
                                "Company Name",
                                style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
                              ),
                              hintText: "Enter your company name",
                              prefixIcon: Icon(
                                Icons.work_history_outlined,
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
                            controller: companyEmail,
                            decoration: InputDecoration(
                              label: Text(
                                "Company E-mail ID",
                                style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
                              ),
                              hintText: "Enter you company email",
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
                            controller: companyPhoneNo,
                            decoration: InputDecoration(
                              label: Text(
                                "Phone Number",
                                style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
                              ),
                              hintText: "Enter your company phone number",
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
                            controller: contactName,
                            decoration: InputDecoration(
                              label: Text(
                                "Contact Person Name",
                                style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
                              ),
                              hintText: "Enter contact person name",
                              prefixIcon: Icon(
                                Icons.person_outline,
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
                            controller: contactEmail,
                            decoration: InputDecoration(
                              label: Text(
                                "Contact E-mail ID",
                                style: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
                              ),
                              hintText: "Enter contact person's email",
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
                            controller: companyPassword,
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
                              onPressed: () async {
                                final updatedCompany = CompanyModel(
                                  id: companyData.id,
                                  companyEmail: companyEmail.text.trim(),
                                  companyName: companyName.text.trim(),
                                  companyPassword: companyPassword.text.trim(),
                                  companyPhoneNo: companyPhoneNo.text.trim(),
                                  contactEmail: contactEmail.text.trim(),
                                  contactName: contactName.text.trim(),
                                  userType: "company"
                                );
                                await controller.updateCompanyRecord(updatedCompany);
                              },
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: tSecondaryColor,
                                  side: BorderSide.none,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8.0)))
                              ),
                              child: const Text("Edit Profile", style: TextStyle(fontFamily: 'Montserrat', color: Colors.white),),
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
    );
  }
}
