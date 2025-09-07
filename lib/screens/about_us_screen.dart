import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:lottie/lottie.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    // return Scaffold(
    //   body: Container(
    //     height: double.infinity,
    //     width: double.infinity,
    //     child: FittedBox(fit: BoxFit.fill, child: Lottie.asset('assets/images/137379-gradient-background.json')),
    //   ),
    // );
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
            "About Us",
            style: GoogleFonts.montserrat(
                fontWeight: FontWeight.bold, fontSize: 20.0),
          ),
        ),
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("images/vivid-blurred-colorful-background.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 65, horizontal: 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "About Us",
                      style: GoogleFonts.montserrat(
                        color: Colors.black,
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                        "Hire in Hour, provides a range of services on an hourly basis to individuals and businesses. Our primary objective is to offer cost-effective solutions to our clients while providing high-quality services. We provide a variety of services, including administrative support, writing and editing, graphic design, web development, social media management, and more. \n\nOur team comprises experienced professionals who are passionate about providing exceptional services to our clients.Hourly Services offers its services on an hourly basis,which allows clients to utilize our services based on their specific needs and budget. Our pricing is based on the scope of work and the amount of time required to complete the project. We also offer customized packages to suit the needs and budgets of our clients.",
                    style: GoogleFonts.montserrat(
                      color: Colors.black,
                      fontSize: 16,
                      letterSpacing: 1.2,
                    ),)
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
