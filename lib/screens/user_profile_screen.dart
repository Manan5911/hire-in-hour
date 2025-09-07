import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_in_hour_final/constants/colors.dart';
import 'package:hire_in_hour_final/constants/sizes.dart';
import 'package:hire_in_hour_final/controllers/profile_controller.dart';
import 'package:hire_in_hour_final/models/user_model.dart';
import 'package:hire_in_hour_final/repository/authentication_repository/authentication_repository.dart';
import 'package:hire_in_hour_final/screens/user_edit_profile_screen.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:lottie/lottie.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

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
            onPressed: () {},
            icon: const Icon(LineAwesomeIcons.angle_left),
          ),
          title: Text(
            "Profile",
            style: GoogleFonts.montserrat(
                fontWeight: FontWeight.bold, fontSize: 20.0),
          ),
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(tDefaultSize),
            child: FutureBuilder(
              future: controller.getUserData(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done) {
                  if (snapshot.hasData) {
                    UserModel userData = snapshot.data as UserModel;
                    return Column(
                      children: [
                        SizedBox(
                          width: 120,
                          height: 120,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Lottie.asset(
                                'assets/images/48876-user-outlined.json'),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Text(
                          userData.fullName,
                          style: GoogleFonts.montserrat(
                              fontWeight: FontWeight.bold, fontSize: 20.0),
                        ),
                        Text(
                          userData.email,
                          style: GoogleFonts.montserrat(
                            fontSize: 18.0,
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        SizedBox(
                          width: 200,
                          child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: tSecondaryColor,
                                  side: BorderSide.none,
                                  shape: StadiumBorder()),
                              child: const Text("Edit Profile",
                                  style: TextStyle(
                                    fontFamily: 'Montserrat',
                                  ))),
                        ),
                        const SizedBox(
                          height: 30,
                        ),
                        const Divider(),
                        const SizedBox(
                          height: 10,
                        ),
                        ListTile(
                          onTap: () =>
                              Get.to(() => const UpdateProfileScreen()),
                          leading: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                color: tAccentColor.withOpacity(0.1)),
                            child: Icon(
                              LineAwesomeIcons.alternate_pencil,
                              color: tAccentColor,
                            ),
                          ),
                          title: Text("Edit Profile",
                              style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  color: Colors.black)),
                        ),
                        ListTile(
                          onTap: () {
                            AuthenticationRepository.instance.logout();
                          },
                          leading: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                color: tAccentColor.withOpacity(0.1)),
                            child: Icon(
                              LineAwesomeIcons.alternate_sign_out,
                              color: tAccentColor,
                            ),
                          ),
                          title: Text("Logout",
                              style: TextStyle(
                                  fontFamily: 'Montserrat', color: Colors.red)),
                        ),
                      ],
                    );
                  } else if (snapshot.hasError) {
                    return Center(child: Text(snapshot.error.toString()));
                  } else {
                    return const Center(child: Text("Something went wrong"));
                  }
                } else {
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
