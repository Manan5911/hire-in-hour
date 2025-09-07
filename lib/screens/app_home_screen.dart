import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:hire_in_hour_final/constants/colors.dart';
import 'package:hire_in_hour_final/constants/sizes.dart';
import 'package:hire_in_hour_final/controllers/campaign_controller.dart';
import 'package:hire_in_hour_final/controllers/profile_controller.dart';
import 'package:hire_in_hour_final/models/campaign_model.dart';
import 'package:hire_in_hour_final/models/user_model.dart';
import 'package:hire_in_hour_final/repository/authentication_repository/authentication_repository.dart';
import 'package:hire_in_hour_final/screens/about_us_screen.dart';
import 'package:hire_in_hour_final/screens/campaign_detail_screen.dart';
import 'package:hire_in_hour_final/screens/otp_sccreen.dart';
import 'package:hire_in_hour_final/screens/user_edit_profile_screen.dart';
import 'package:hire_in_hour_final/screens/user_profile_screen.dart';
import 'package:hire_in_hour_final/screens/welcome_screen.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';

class AppHomePage extends StatefulWidget {
  final String title;

  const AppHomePage({Key? key, required this.title}) : super(key: key);

  @override
  State<AppHomePage> createState() => _AppHomePageState();
}

class _AppHomePageState extends State<AppHomePage> {
  int _selectedTab = 0;
  late String title;

  List _pages = [
    const HomeScreenDisplay(),
    const AcceptedCampaignsDisplay(),
    const RejectedCampaignsDisplay(),
    const AppHomeProfileScreen()
  ];

  @override
  initState() {
    title = 'Ongoing Hourly';
  }

  _changeTab(int index) {
    setState(() {
      _selectedTab = index;
      switch (index) {
        case 0:
          {
            title = 'Ongoing Hourly';
          }
          break;
        case 1:
          {
            title = 'Accepted Work';
          }
          break;
        case 2:
          {
            title = 'Rejected Work';
          }
          break;
        case 3:
          {
            title = 'My Profile';
          }
          break;
      }
    });
  }

  GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        key: _scaffoldKey,
        extendBodyBehindAppBar: true,
        extendBody: true,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          iconTheme: IconThemeData(color: Colors.blue),
          title: Text(
            title,
            style: GoogleFonts.montserrat(),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: CircleAvatar(
                radius: 14,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.notifications,
                  color: Colors.blue,
                ),
              ),
            )
          ],
        ),
        drawer: Drawer(
          child: SingleChildScrollView(
            child: Container(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: 200,
                    padding: EdgeInsets.only(top: 20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                              child: Image.asset(
                                'assets/images/hire-in-hour-logo.png',
                              )),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.only(top: 15),
                    decoration: BoxDecoration(color: Colors.transparent),
                    child: Column(children: [
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            _selectedTab = 0;
                            _changeTab(_selectedTab);
                          },
                          child: Row(
                            children: [
                              Expanded(
                                  child: Image.asset(
                                "assets/images/home-icon.png",
                              )),
                              Expanded(
                                  flex: 3,
                                  child: Text(
                                    "Home",
                                    style: GoogleFonts.montserrat(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                  ))
                            ],
                          ),
                        ),
                      ),
                      Divider(),
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            _selectedTab = 1;
                            _changeTab(_selectedTab);
                          },
                          child: Row(
                            children: [
                              Expanded(
                                  child: Image.asset(
                                      "assets/images/accepted.png")),
                              Expanded(
                                  flex: 3,
                                  child: Text(
                                    "Accepted Work",
                                    style: GoogleFonts.montserrat(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                  ))
                            ],
                          ),
                        ),
                      ),
                      Divider(),
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            _selectedTab = 2;
                            _changeTab(_selectedTab);
                          },
                          child: Row(
                            children: [
                              Expanded(
                                  child: Image.asset(
                                      "assets/images/rejected.png")),
                              Expanded(
                                  flex: 3,
                                  child: Text(
                                    "Rejected Work",
                                    style: GoogleFonts.montserrat(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                  ))
                            ],
                          ),
                        ),
                      ),
                      Divider(),
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            Get.to(() => const AboutScreen());
                          },
                          child: Row(
                            children: [
                              Expanded(
                                  child: Image.asset(
                                      "assets/images/about-us.png")),
                              Expanded(
                                  flex: 3,
                                  child: Text(
                                    "About Us",
                                    style: GoogleFonts.montserrat(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                  ))
                            ],
                          ),
                        ),
                      ),
                      Divider(),
                      Container(
                        height: 340,
                        decoration: BoxDecoration(color: Colors.transparent),
                      )
                    ]),
                  )
                ],
              ),
            ),
          ),
        ),
        body: _pages[_selectedTab],
        bottomNavigationBar: Container(
          color: Colors.blue,
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
            child: GNav(
                selectedIndex: _selectedTab,
                onTabChange: (index) => _changeTab(index),
                backgroundColor: Colors.transparent,
                color: Colors.white,
                padding: EdgeInsets.all(16),
                tabBackgroundColor: Colors.white,
                gap: 8,
                tabs: const [
                  GButton(
                    icon: Icons.home,
                    text: "Home",
                  ),
                  GButton(icon: Icons.thumb_up, text: "Accepted"),
                  GButton(
                    icon: Icons.thumb_down,
                    text: "Rejected",
                  ),
                  GButton(
                    icon: Icons.person,
                    text: "Profile",
                  )
                ]),
          ),
        ),
      ),
    );
  }
}

class AppHomeProfileScreen extends StatelessWidget {
  const AppHomeProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    return Container(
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
                        height: 50,
                      ),
                      SizedBox(
                        width: 120,
                        height: 120,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Image.asset(
                              'assets/images/profile.png'),
                        ),
                      ),
                      const SizedBox(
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
                            onPressed: () =>
                                Get.to(() => const UpdateProfileScreen()),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                side: BorderSide.none,
                                shape: StadiumBorder()),
                            child: const Text("Edit Profile",
                                style: TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.white))),
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      const Divider(),
                      const SizedBox(
                        height: 10,
                      ),
                      ListTile(
                        onTap: () => Get.to(() => const UpdateProfileScreen()),
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              color: tAccentColor.withOpacity(0.1)),
                          child: Icon(
                            LineAwesomeIcons.alternate_pencil,
                            color: Colors.blue,
                          ),
                        ),
                        title: Text("Edit Profile",
                            style: TextStyle(
                                fontFamily: 'Montserrat',
                                color: Colors.black,
                                fontWeight: FontWeight.bold)),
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
                            color: Colors.blue,
                          ),
                        ),
                        title: Text("Logout",
                            style: TextStyle(
                                fontFamily: 'Montserrat',
                                color: Colors.black,
                                fontWeight: FontWeight.bold)),
                      ),
                      ListTile(
                        onTap: () {},
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              color: tAccentColor.withOpacity(0.1)),
                          child: Icon(
                            LineAwesomeIcons.connect_develop,
                            color: Colors.blue,
                          ),
                        ),
                        title: Text("Add Social Media",
                            style: TextStyle(
                                fontFamily: 'Montserrat',
                                color: Colors.black,
                                fontWeight: FontWeight.bold)),
                      ),
                      ListTile(
                        onTap: () {},
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              color: tAccentColor.withOpacity(0.1)),
                          child: Icon(
                            LineAwesomeIcons.money_check,
                            color: Colors.blue,
                          ),
                        ),
                        title: Text("Update Bank Details",
                            style: TextStyle(
                                fontFamily: 'Montserrat',
                                color: Colors.black,
                                fontWeight: FontWeight.bold)),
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
            }),
      ),
    );
  }
}

class HomeScreenDisplay extends StatefulWidget {
  const HomeScreenDisplay({
    super.key,
  });

  @override
  State<HomeScreenDisplay> createState() => _HomeScreenDisplayState();
}

class _HomeScreenDisplayState extends State<HomeScreenDisplay> {
  var isDataBeingFetched = false;
  String searchString = "";
  late Future<List<CampaignModel>> result;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final controller = Get.put(CampaignController());
    result = controller.userFilteredCampaigns(searchString);
    Timer(const Duration(seconds: 2), () {
      setState(() {
        isDataBeingFetched = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller1 = Get.put(CampaignController());
    return Container(
      child: Padding(
        padding: const EdgeInsets.only(
            left: 20.0, right: 20.0, top: 65.0, bottom: 35.0),
        child: Column(
          children: [
            CupertinoSearchTextField(
              backgroundColor: Colors.black,
              prefixIcon: Icon(
                CupertinoIcons.search,
                color: Colors.white,
              ),
              placeholderStyle: TextStyle(color: Colors.white),
              style: TextStyle(color: Colors.white),
              borderRadius: BorderRadius.all(Radius.circular(8.0)),
              onChanged: (value) {
                setState(() {
                  searchString = value.toLowerCase();
                  print(searchString);
                  result = controller1.userFilteredCampaigns(searchString);
                });
              },
            ),
            const SizedBox(
              height: 15,
            ),
            isDataBeingFetched == false
                ? const ShimmerLayout()
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(0),
                    child: Container(
                      height: 600,
                      padding: const EdgeInsets.all(0),
                      child: FutureBuilder<List<CampaignModel>>(
                        future: result,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.done) {
                            if (snapshot.hasData) {
                              if (snapshot.data!.isEmpty) {
                                return Center(
                                  child: SizedBox(
                                    width: 200,
                                    height: 200,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(100),
                                      child: Lottie.asset(
                                          'assets/images/94060-no-results-found.json'),
                                    ),
                                  ),
                                );
                              } else {
                                return ListView.builder(
                                    padding: const EdgeInsets.all(0),
                                    shrinkWrap: true,
                                    itemCount: snapshot.data!.length,
                                    itemBuilder: (context, index) {
                                      return Container(
                                        width: double.infinity,
                                        height: 300,
                                        child: Card(
                                            elevation: 10,
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15)),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                      color: Colors.green[700],
                                                      borderRadius:
                                                          BorderRadius.only(
                                                              topLeft: Radius
                                                                  .circular(15),
                                                              topRight: Radius
                                                                  .circular(
                                                                      15))),
                                                  height: 50,
                                                  child: Padding(
                                                    padding: const EdgeInsets
                                                            .symmetric(
                                                        horizontal: 12.0),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          "${snapshot.data![index].position}",
                                                          style: GoogleFonts
                                                              .montserrat(
                                                                  fontSize: 15,
                                                                  color: Colors
                                                                      .white,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400),
                                                        ),
                                                        Text(
                                                          "₹${snapshot.data![index].askPrice}/hour",
                                                          style: GoogleFonts
                                                              .montserrat(
                                                                  fontSize: 12,
                                                                  color: Colors
                                                                      .white,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400),
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 60,
                                                  child: Padding(
                                                    padding: const EdgeInsets
                                                            .symmetric(
                                                        vertical: 8.0,
                                                        horizontal: 12.0),
                                                    child: Center(
                                                      child: Text(
                                                        "We are seeking a talented ${snapshot.data![index].position} in per hour basis.",
                                                        style: GoogleFonts
                                                            .montserrat(
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                // Expanded(
                                                //   child: SingleChildScrollView(
                                                //     child: Container(
                                                //       width: double.infinity,
                                                //       child: Padding(
                                                //         padding:
                                                //         const EdgeInsets.only(
                                                //             top: 5.0,
                                                //             left: 12.0,
                                                //             bottom: 5.0,
                                                //             right: 12.0),
                                                //         child: Center(
                                                //           child: Text(
                                                //             "${snapshot.data![index].jobDescription}",
                                                //             style:
                                                //             GoogleFonts.poppins(
                                                //                 fontSize: 12,
                                                //                 color: Colors
                                                //                     .black),
                                                //           ),
                                                //         ),
                                                //       ),
                                                //     ),
                                                //   ),
                                                // ),
                                                SizedBox(
                                                  height: 70,
                                                ),
                                                Text(
                                                  "Terms & Conditions",
                                                  style: GoogleFonts.montserrat(
                                                      fontSize: 14,
                                                      fontStyle:
                                                          FontStyle.italic,
                                                      color: Colors.black,
                                                      decoration: TextDecoration
                                                          .underline),
                                                ),
                                                SizedBox(
                                                  height: 20,
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  child: Center(
                                                    child: Padding(
                                                      padding: const EdgeInsets
                                                              .symmetric(
                                                          horizontal: 10,
                                                          vertical: 10),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceAround,
                                                        children: [
                                                          ElevatedButton(
                                                              onPressed: () {
                                                                final id =
                                                                    snapshot
                                                                        .data![
                                                                            index]
                                                                        .id;
                                                                controller1
                                                                    .addRejection(
                                                                        id);
                                                              },
                                                              style: ElevatedButton.styleFrom(
                                                                  backgroundColor:
                                                                      Colors.red[
                                                                          700],
                                                                  shape: RoundedRectangleBorder(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              18.0))),
                                                              child: Text(
                                                                "Busy",
                                                                style: GoogleFonts.montserrat(
                                                                    color: Colors
                                                                        .white,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500),
                                                              )),
                                                          ElevatedButton(
                                                              onPressed: () {
                                                                final id =
                                                                    snapshot
                                                                        .data![
                                                                            index]
                                                                        .id;
                                                                controller1
                                                                    .addApplicant(
                                                                        id);
                                                              },
                                                              style: ElevatedButton.styleFrom(
                                                                  backgroundColor:
                                                                      Color(
                                                                          0xff08d34f),
                                                                  shape: RoundedRectangleBorder(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              18.0))),
                                                              child: Text(
                                                                "Allocate",
                                                                style: GoogleFonts.montserrat(
                                                                    color: Colors
                                                                        .white,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500),
                                                              )),
                                                          ElevatedButton(
                                                              onPressed: () {
                                                                final position =
                                                                    snapshot
                                                                        .data![
                                                                            index]
                                                                        .position;
                                                                final askPrice =
                                                                    snapshot
                                                                        .data![
                                                                            index]
                                                                        .askPrice;
                                                                final jobDescription =
                                                                    snapshot
                                                                        .data![
                                                                            index]
                                                                        .jobDescription;
                                                                final termsAndConditions =
                                                                    snapshot
                                                                        .data![
                                                                            index]
                                                                        .termsAndConditions;
                                                                final companyName =
                                                                    snapshot
                                                                        .data![
                                                                            index]
                                                                        .companyName;
                                                                final companyEmail =
                                                                    snapshot
                                                                        .data![
                                                                            index]
                                                                        .companyEmail;
                                                                final category =
                                                                    snapshot
                                                                        .data![
                                                                            index]
                                                                        .selectedCategory;
                                                                final subCategory =
                                                                    snapshot
                                                                        .data![
                                                                            index]
                                                                        .selectedSubCategory;
                                                                Get.to(() =>
                                                                    CampaignDetails(
                                                                      position:
                                                                          position,
                                                                      askPrice:
                                                                          askPrice,
                                                                      termsAndConditions:
                                                                          termsAndConditions,
                                                                      companyName:
                                                                          companyName,
                                                                      companyEmail:
                                                                          companyEmail,
                                                                      category:
                                                                          category,
                                                                      subCategory:
                                                                          subCategory,
                                                                      jobDescription:
                                                                          jobDescription,
                                                                    ));
                                                              },
                                                              style: ElevatedButton.styleFrom(
                                                                  backgroundColor:
                                                                      Color(
                                                                          0xFF0000de),
                                                                  shape: RoundedRectangleBorder(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              18.0))),
                                                              child: Text(
                                                                "More Details",
                                                                style: GoogleFonts.montserrat(
                                                                    color: Colors
                                                                        .white,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500),
                                                              )),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            )),
                                      );
                                    });
                              }
                            } else if (snapshot.hasError) {
                              return Center(
                                  child: Text(snapshot.error.toString()));
                            } else {
                              return const Center(
                                  child: Text("Something went wrong"));
                            }
                          } else {
                            return const ShimmerLayout();
                          }
                        },
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}

class ShimmerLayout extends StatefulWidget {
  const ShimmerLayout({Key? key}) : super(key: key);

  @override
  State<ShimmerLayout> createState() => _ShimmerLayoutState();
}

class _ShimmerLayoutState extends State<ShimmerLayout> {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.withOpacity(0.5),
      highlightColor: Colors.white,
      child: Container(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 600,
              width: 350,
              decoration: const BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.all(Radius.circular(10))),
            )
          ],
        ),
      ),
    );
  }
}

class AcceptedCampaignsDisplay extends StatefulWidget {
  const AcceptedCampaignsDisplay({Key? key}) : super(key: key);

  @override
  State<AcceptedCampaignsDisplay> createState() =>
      _AcceptedCampaignsDisplayState();
}

class _AcceptedCampaignsDisplayState extends State<AcceptedCampaignsDisplay> {
  var isDataBeingFetched = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(const Duration(seconds: 2), () {
      setState(() {
        isDataBeingFetched = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CampaignController());
    return Container(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 90.0),
        child: isDataBeingFetched == false
            ? const ShimmerLayout()
            : SingleChildScrollView(
                padding: const EdgeInsets.all(0),
                child: Container(
                  height: 600,
                  padding: const EdgeInsets.all(0),
                  child: FutureBuilder<List<CampaignModel>>(
                    future: controller.userAcceptedCampaigns(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done) {
                        if (snapshot.hasData) {
                          if (snapshot.data!.isEmpty) {
                            return Center(
                              child: SizedBox(
                                width: 200,
                                height: 200,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(100),
                                  child: Lottie.asset(
                                      'assets/images/94060-no-results-found.json'),
                                ),
                              ),
                            );
                          } else {
                            return ListView.builder(
                                padding: const EdgeInsets.all(0),
                                shrinkWrap: true,
                                itemCount: snapshot.data!.length,
                                itemBuilder: (context, index) {
                                  return Container(
                                    width: double.infinity,
                                    height: 300,
                                    child: Card(
                                        elevation: 10,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(15)),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                  color: Color(0xff08d34f),
                                                  borderRadius:
                                                      BorderRadius.only(
                                                          topLeft:
                                                              Radius.circular(
                                                                  15),
                                                          topRight:
                                                              Radius.circular(
                                                                  15))),
                                              height: 50,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 12.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      "${snapshot.data![index].position}",
                                                      style: GoogleFonts
                                                          .montserrat(
                                                              fontSize: 15,
                                                              color:
                                                                  Colors.white,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400),
                                                    ),
                                                    Text(
                                                      "₹${snapshot.data![index].askPrice}/hour",
                                                      style: GoogleFonts
                                                          .montserrat(
                                                              fontSize: 12,
                                                              color:
                                                                  Colors.white,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: double.infinity,
                                              height: 60,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 8.0,
                                                        horizontal: 12.0),
                                                child: Center(
                                                  child: Text(
                                                    "We are seeking a talented ${snapshot.data![index].position} in per hour basis.",
                                                    style:
                                                        GoogleFonts.montserrat(
                                                            fontSize: 14,
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w400),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            // Expanded(
                                            //   child: SingleChildScrollView(
                                            //     child: Container(
                                            //       width: double.infinity,
                                            //       child: Padding(
                                            //         padding:
                                            //             const EdgeInsets.only(
                                            //                 top: 5.0,
                                            //                 left: 12.0,
                                            //                 bottom: 5.0,
                                            //                 right: 12.0),
                                            //         child: Center(
                                            //           child: Text(
                                            //             "${snapshot.data![index].jobDescription}",
                                            //             style:
                                            //                 GoogleFonts.poppins(
                                            //                     fontSize: 12,
                                            //                     color: Colors
                                            //                         .black),
                                            //           ),
                                            //         ),
                                            //       ),
                                            //     ),
                                            //   ),
                                            // ),
                                            SizedBox(
                                              height: 70,
                                            ),
                                            Text(
                                              "Terms & Conditions",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 14,
                                                  fontStyle: FontStyle.italic,
                                                  color: Colors.black,
                                                  decoration:
                                                      TextDecoration.underline),
                                            ),
                                            SizedBox(
                                              height: 20,
                                            ),
                                            Container(
                                              width: double.infinity,
                                              child: Center(
                                                child: Padding(
                                                  padding: const EdgeInsets
                                                          .symmetric(
                                                      horizontal: 10,
                                                      vertical: 10),
                                                  child: ElevatedButton(
                                                      onPressed: () {
                                                        final position =
                                                            snapshot
                                                                .data![index]
                                                                .position;
                                                        final askPrice =
                                                            snapshot
                                                                .data![index]
                                                                .askPrice;
                                                        final termsAndConditions =
                                                            snapshot
                                                                .data![index]
                                                                .termsAndConditions;
                                                        final companyName =
                                                            snapshot
                                                                .data![index]
                                                                .companyName;
                                                        final companyEmail =
                                                            snapshot
                                                                .data![index]
                                                                .companyEmail;
                                                        final category = snapshot
                                                            .data![index]
                                                            .selectedCategory;
                                                        final subCategory = snapshot
                                                            .data![index]
                                                            .selectedSubCategory;
                                                        final jobDescription =
                                                            snapshot
                                                                .data![index]
                                                                .jobDescription;
                                                        Get.to(() =>
                                                            CampaignDetails(
                                                              position:
                                                                  position,
                                                              askPrice:
                                                                  askPrice,
                                                              termsAndConditions:
                                                                  termsAndConditions,
                                                              companyName:
                                                                  companyName,
                                                              companyEmail:
                                                                  companyEmail,
                                                              category:
                                                                  category,
                                                              subCategory:
                                                                  subCategory,
                                                              jobDescription:
                                                                  jobDescription,
                                                            ));
                                                      },
                                                      style: ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              Color(0xFF0000de),
                                                          shape: RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          18.0))),
                                                      child: Text(
                                                        "More Details",
                                                        style: GoogleFonts
                                                            .montserrat(
                                                                color: Colors
                                                                    .white,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500),
                                                      )),
                                                ),
                                              ),
                                            ),
                                          ],
                                        )),
                                  );
                                });
                          }
                        } else if (snapshot.hasError) {
                          return Center(child: Text(snapshot.error.toString()));
                        } else {
                          return const Center(
                              child: Text("Something went wrong"));
                        }
                      } else {
                        return const ShimmerLayout();
                      }
                    },
                  ),
                ),
              ),
      ),
    );
  }
}

class RejectedCampaignsDisplay extends StatefulWidget {
  const RejectedCampaignsDisplay({Key? key}) : super(key: key);

  @override
  State<RejectedCampaignsDisplay> createState() =>
      _RejectedCampaignsDisplayState();
}

class _RejectedCampaignsDisplayState extends State<RejectedCampaignsDisplay> {
  var isDataBeingFetched = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(const Duration(seconds: 2), () {
      setState(() {
        isDataBeingFetched = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CampaignController());
    return Container(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 90.0),
        child: isDataBeingFetched == false
            ? const ShimmerLayout()
            : SingleChildScrollView(
                padding: const EdgeInsets.all(0),
                child: Container(
                  height: 600,
                  padding: const EdgeInsets.all(0),
                  child: FutureBuilder<List<CampaignModel>>(
                    future: controller.userRejectedCampaigns(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done) {
                        if (snapshot.hasData) {
                          if (snapshot.data!.isEmpty) {
                            return Center(
                              child: SizedBox(
                                width: 200,
                                height: 200,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(100),
                                  child: Lottie.asset(
                                      'assets/images/94060-no-results-found.json'),
                                ),
                              ),
                            );
                          } else {
                            return ListView.builder(
                                padding: const EdgeInsets.all(0),
                                shrinkWrap: true,
                                itemCount: snapshot.data!.length,
                                itemBuilder: (context, index) {
                                  return Container(
                                    width: double.infinity,
                                    height: 300,
                                    child: Card(
                                        elevation: 10,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(15)),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                  color: Color(0xff08d34f),
                                                  borderRadius:
                                                      BorderRadius.only(
                                                          topLeft:
                                                              Radius.circular(
                                                                  15),
                                                          topRight:
                                                              Radius.circular(
                                                                  15))),
                                              height: 50,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 12.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      "${snapshot.data![index].position}",
                                                      style: GoogleFonts
                                                          .montserrat(
                                                              fontSize: 15,
                                                              color:
                                                                  Colors.white,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400),
                                                    ),
                                                    Text(
                                                      "₹${snapshot.data![index].askPrice}/hour",
                                                      style: GoogleFonts
                                                          .montserrat(
                                                              fontSize: 12,
                                                              color:
                                                                  Colors.white,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: double.infinity,
                                              height: 60,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 8.0,
                                                        horizontal: 12.0),
                                                child: Center(
                                                  child: Text(
                                                    "We are seeking a talented ${snapshot.data![index].position} in per hour basis.",
                                                    style:
                                                        GoogleFonts.montserrat(
                                                            fontSize: 14,
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w400),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            // Expanded(
                                            //   child: SingleChildScrollView(
                                            //     child: Container(
                                            //       width: double.infinity,
                                            //       child: Padding(
                                            //         padding:
                                            //             const EdgeInsets.only(
                                            //                 top: 5.0,
                                            //                 left: 12.0,
                                            //                 bottom: 5.0,
                                            //                 right: 12.0),
                                            //         child: Center(
                                            //           child: Text(
                                            //             "${snapshot.data![index].jobDescription}",
                                            //             style:
                                            //                 GoogleFonts.poppins(
                                            //                     fontSize: 12,
                                            //                     color: Colors
                                            //                         .black),
                                            //           ),
                                            //         ),
                                            //       ),
                                            //     ),
                                            //   ),
                                            // ),
                                            SizedBox(
                                              height: 70,
                                            ),
                                            Text(
                                              "Terms & Conditions",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 14,
                                                  fontStyle: FontStyle.italic,
                                                  color: Colors.black,
                                                  decoration:
                                                      TextDecoration.underline),
                                            ),
                                            SizedBox(
                                              height: 20,
                                            ),
                                            Container(
                                              width: double.infinity,
                                              child: Center(
                                                child: Padding(
                                                  padding: const EdgeInsets
                                                          .symmetric(
                                                      horizontal: 10,
                                                      vertical: 10),
                                                  child: ElevatedButton(
                                                      onPressed: () {
                                                        final position =
                                                            snapshot
                                                                .data![index]
                                                                .position;
                                                        final askPrice =
                                                            snapshot
                                                                .data![index]
                                                                .askPrice;
                                                        final jobDescription =
                                                            snapshot
                                                                .data![index]
                                                                .jobDescription;
                                                        final termsAndConditions =
                                                            snapshot
                                                                .data![index]
                                                                .termsAndConditions;
                                                        final companyName =
                                                            snapshot
                                                                .data![index]
                                                                .companyName;
                                                        final companyEmail =
                                                            snapshot
                                                                .data![index]
                                                                .companyEmail;
                                                        final category = snapshot
                                                            .data![index]
                                                            .selectedCategory;
                                                        final subCategory = snapshot
                                                            .data![index]
                                                            .selectedSubCategory;
                                                        Get.to(() =>
                                                            CampaignDetails(
                                                              position:
                                                                  position,
                                                              askPrice:
                                                                  askPrice,
                                                              termsAndConditions:
                                                                  termsAndConditions,
                                                              companyName:
                                                                  companyName,
                                                              companyEmail:
                                                                  companyEmail,
                                                              category:
                                                                  category,
                                                              subCategory:
                                                                  subCategory,
                                                              jobDescription:
                                                                  jobDescription,
                                                            ));
                                                      },
                                                      style: ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              Color(0xFF0000de),
                                                          shape: RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          18.0))),
                                                      child: Text(
                                                        "More Details",
                                                        style: GoogleFonts
                                                            .montserrat(
                                                                color: Colors
                                                                    .white,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500),
                                                      )),
                                                ),
                                              ),
                                            ),
                                          ],
                                        )),
                                  );
                                });
                          }
                        } else if (snapshot.hasError) {
                          return Center(child: Text(snapshot.error.toString()));
                        } else {
                          return const Center(
                              child: Text("Something went wrong"));
                        }
                      } else {
                        return const ShimmerLayout();
                      }
                    },
                  ),
                ),
              ),
      ),
    );
  }
}
