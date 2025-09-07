import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_in_hour_final/constants/colors.dart';
import 'package:hire_in_hour_final/constants/sizes.dart';
import 'package:hire_in_hour_final/screens/user_data_screen.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

class ApplicantsListDisplay extends StatelessWidget {
  late List<dynamic>? acceptedBy;

  ApplicantsListDisplay({Key? key, required this.acceptedBy}) : super(key: key);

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
              "Applicants",
              style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.bold, fontSize: 20.0),
            ),
          ),
          body: SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.all(tDefaultSize),
              child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: acceptedBy?.length,
                  itemBuilder: (context, index){
                    return Column(
                      children: [
                        InkWell(
                          onTap: (){
                            final email = acceptedBy![index];
                            Get.to(() => UserDataScreen(email: email));
                          },
                          child: ListTile(
                            iconColor: tBlueHomeColor,
                            tileColor: Colors.green.withOpacity(0.1),
                            leading: const Icon(LineAwesomeIcons.user_1),
                            title: Text("Email: ${acceptedBy![index]}", style: GoogleFonts.montserrat(),),
                            trailing: const Icon(LineAwesomeIcons.arrow_right),
                          ),
                        ),
                        const SizedBox(height: 10,)
                      ],
                    );
                  }),
            ),
          ),
        )
    );
  }
}
