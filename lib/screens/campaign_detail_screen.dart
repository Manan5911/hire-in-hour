import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_in_hour_final/constants/colors.dart';
import 'package:hire_in_hour_final/constants/sizes.dart';
import 'package:hire_in_hour_final/models/campaign_model.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:lottie/lottie.dart';

class CampaignDetails extends StatelessWidget {
  late String position;
  late String askPrice;
  late String termsAndConditions;
  late String companyName;
  late String companyEmail;
  late String category;
  late String subCategory;
  late String jobDescription;

  CampaignDetails({required this.position, required this.askPrice, required this.termsAndConditions, required this.companyName, required this.companyEmail, required this.category, required this.subCategory, required this.jobDescription});
  @override
  Widget build(BuildContext context) {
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
            "Campaign Details",
            style: GoogleFonts.montserrat(
                fontWeight: FontWeight.bold, fontSize: 20.0),
          ),
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(tDefaultSize),
                    child: Column(
                      children: [
                        SizedBox(
                          width: 120,
                          height: 120,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Lottie.asset('assets/images/8255-looking-for-jobs.json'),
                          ),
                        ),
                        const SizedBox(
                          height: 50,
                        ),
                        Form(
                          child: Column(
                          children: [
                            TextFormField(
                              readOnly: true,
                              initialValue: position,
                              decoration: InputDecoration(
                                label: Text(
                                  "Position",
                                  style: GoogleFonts.montserrat(),
                                ),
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
                              readOnly: true,
                              initialValue: askPrice,
                              decoration: InputDecoration(
                                label: Text(
                                  "Price Per Hour",
                                  style: GoogleFonts.montserrat(),
                                ),
                                prefixIcon: Icon(
                                  Icons.monetization_on_outlined,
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
                              initialValue: category,
                              decoration: InputDecoration(
                                label: Text(
                                  "Category",
                                  style: GoogleFonts.montserrat(),
                                ),
                                prefixIcon: Icon(
                                  Icons.monetization_on_outlined,
                                  color: tSecondaryColor,
                                ),
                                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8.0))),
                                labelStyle: TextStyle(color: tSecondaryColor),
                                focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        width: 2.0, color: tSecondaryColor)),
                              ),
                              style: GoogleFonts.montserrat()
                            ),
                            const SizedBox(
                              height: tFormHeight - 20,
                            ),
                            TextFormField(
                              readOnly: true,
                              initialValue: subCategory,
                              decoration: InputDecoration(
                                label: Text(
                                  "Sub-Category",
                                  style: GoogleFonts.montserrat(),
                                ),
                                prefixIcon: Icon(
                                  Icons.monetization_on_outlined,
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
                              initialValue: jobDescription,
                              minLines: 2,
                              maxLines: 10,
                              decoration: InputDecoration(
                                label: Text(
                                  "Job Description",
                                  style: GoogleFonts.montserrat(),
                                ),
                                prefixIcon: Icon(
                                  Icons.integration_instructions_outlined,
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
                              initialValue: termsAndConditions,
                              minLines: 1,
                              maxLines: 5,
                              decoration: InputDecoration(
                                label: Text(
                                  "Terms & Conditions",
                                  style: GoogleFonts.montserrat(),
                                ),
                                prefixIcon: Icon(
                                  Icons.integration_instructions_outlined,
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
                              initialValue: companyName,
                              decoration: InputDecoration(
                                label: Text(
                                  "Company Name",
                                  style: GoogleFonts.montserrat(),
                                ),
                                prefixIcon: Icon(
                                  Icons.work_outline,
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
                              initialValue: companyEmail,
                              decoration: InputDecoration(
                                label: Text(
                                  "Company Email",
                                  style: GoogleFonts.montserrat()
                                ),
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
                            const SizedBox(height: tFormHeight,),
                          ],
                        ),)
                      ],
          ),
        ),
      ),
      )
    );
  }
}
