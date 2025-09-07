import 'dart:async';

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
import 'package:hire_in_hour_final/models/company_model.dart';
import 'package:hire_in_hour_final/repository/authentication_repository/authentication_repository.dart';
import 'package:hire_in_hour_final/repository/authentication_repository/company_repository.dart';
import 'package:hire_in_hour_final/screens/about_us_screen.dart';
import 'package:hire_in_hour_final/screens/app_home_screen.dart';
import 'package:hire_in_hour_final/screens/applicants_list_screen.dart';
import 'package:hire_in_hour_final/screens/brand_edit_profile_screen.dart';
import 'package:hire_in_hour_final/screens/campaign_detail_screen.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:snippet_coder_utils/FormHelper.dart';

class BrandHomeScreen extends StatefulWidget {
  final String title;

  const BrandHomeScreen({Key? key, required this.title}) : super(key: key);

  @override
  State<BrandHomeScreen> createState() => _BrandHomeScreenState();
}

class _BrandHomeScreenState extends State<BrandHomeScreen> {
  int _selectedTab = 0;
  late String title;

  List _pages = [BrandHome(), AddCampaignScreen(), BrandHomeProfileScreen()];

  @override
  void initState() {
    title = "My Jobs";
  }

  _changeTab(int index) {
    setState(() {
      _selectedTab = index;
      switch (index) {
        case 0:
          {
            title = 'My Jobs';
          }
          break;
        case 1:
          {
            title = 'Add Job';
          }
          break;
        case 2:
          {
            title = 'Profile';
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
                              'assets/images/hire-in-hour-logo.png')),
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
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Row(
                              children: [
                                Expanded(
                                    child: Icon(
                                  Icons.home,
                                  size: 20,
                                  color: Colors.blue,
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
                    ),
                    Divider(),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          _selectedTab = 1;
                          _changeTab(_selectedTab);
                        },
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Row(
                              children: [
                                Expanded(
                                    child: Icon(
                                  Icons.add_task,
                                  size: 20,
                                  color: Colors.blue,
                                )),
                                Expanded(
                                    flex: 3,
                                    child: Text(
                                      "Add Campaign",
                                      style: GoogleFonts.montserrat(
                                          color: Colors.black,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ))
                              ],
                            ),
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
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Row(
                            children: [
                              Expanded(
                                  child: Icon(
                                Icons.contacts,
                                size: 20,
                                color: Colors.blue,
                              )),
                              Expanded(
                                  flex: 3,
                                  child: Text(
                                    "Profile",
                                    style: GoogleFonts.montserrat(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                  ))
                            ],
                          ),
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
                        child: Padding(
                          padding: EdgeInsets.all(15.0),
                          child: Row(
                            children: [
                              Expanded(
                                  child: Icon(
                                Icons.info,
                                size: 20,
                                color: Colors.blue,
                              )),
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
                    ),
                    Divider(),
                    Container(
                      height: 420,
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
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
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
                GButton(
                  icon: Icons.add_task,
                  text: "Add Campaign",
                ),
                GButton(
                  icon: Icons.person,
                  text: "Profile",
                )
              ]),
        ),
      ),
    ));
  }
}

class BrandHome extends StatefulWidget {
  const BrandHome({Key? key}) : super(key: key);

  @override
  State<BrandHome> createState() => _BrandHomeState();
}

class _BrandHomeState extends State<BrandHome> {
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
        padding: const EdgeInsets.only(
            left: 20.0, right: 20.0, top: 90.0, bottom: 90.0),
        child: isDataBeingFetched == false
            ? const ShimmerLayout()
            : SingleChildScrollView(
                padding: const EdgeInsets.all(0),
                child: Container(
                  height: 600,
                  padding: const EdgeInsets.all(0),
                  child: FutureBuilder<List<CampaignModel>>(
                    future: controller.companySpecificCampaigns(),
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
                                                  color: Colors.green[700],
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
                                                      style:
                                                          GoogleFonts.montserrat(
                                                              fontSize: 15,
                                                              color:
                                                                  Colors.white,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400),
                                                    ),
                                                    Text(
                                                      "₹${snapshot.data![index].askPrice}/hour",
                                                      style:
                                                          GoogleFonts.montserrat(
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
                                                    style: GoogleFonts.montserrat(
                                                        fontSize: 14,
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w400),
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
                                              "No. of applicants:  ${snapshot.data![index].acceptedBy.length}",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 14,
                                                  fontStyle: FontStyle.italic,
                                                  fontWeight: FontWeight.bold,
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
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceAround,
                                                    children: [
                                                      ElevatedButton(
                                                          onPressed: () {
                                                            final acceptedBy =
                                                                snapshot
                                                                    .data![
                                                                        index]
                                                                    .acceptedBy;
                                                            Get.to(() =>
                                                                ApplicantsListDisplay(
                                                                    acceptedBy:
                                                                        acceptedBy));
                                                          },
                                                          style: ElevatedButton.styleFrom(
                                                              backgroundColor:
                                                                  Colors
                                                                      .red[700],
                                                              shape: RoundedRectangleBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              18.0))),
                                                          child: Text(
                                                            "See Applicants",
                                                            style: GoogleFonts
                                                                .montserrat(
                                                                    color: Colors
                                                                        .white, fontWeight: FontWeight.w500),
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
                                                            final jobDesction =
                                                                snapshot
                                                                    .data![
                                                                        index]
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
                                                                      jobDesction,
                                                                ));
                                                          },
                                                          style: ElevatedButton.styleFrom(
                                                              backgroundColor:
                                                                  Color(
                                                                      0xFF0000de),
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
                                                                        .white, fontWeight: FontWeight.w500),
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
                          return Center(child: Text(snapshot.error.toString()));
                        } else {
                          return const Center(
                              child: Text("Something went wrong"));
                        }
                      } else {
                        return ShimmerLayout();
                      }
                    },
                  ),
                ),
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

class BrandHomeProfileScreen extends StatelessWidget {
  const BrandHomeProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    return Container(
      child: Container(
        padding: const EdgeInsets.all(tDefaultSize),
        child: FutureBuilder(
            future: controller.getCompanyData(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                if (snapshot.hasData) {
                  CompanyModel companyData = snapshot.data as CompanyModel;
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
                        companyData.companyName,
                        style: GoogleFonts.montserrat(
                            fontWeight: FontWeight.bold, fontSize: 20.0),
                      ),
                      Text(
                        companyData.companyEmail,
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
                                Get.to(() => const BrandEditProfileScreen()),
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
                        onTap: () =>
                            Get.to(() => const BrandEditProfileScreen()),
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

class AddCampaignScreen extends StatefulWidget {
  const AddCampaignScreen({Key? key}) : super(key: key);

  @override
  State<AddCampaignScreen> createState() => _AddCampaignScreenState();
}

class _AddCampaignScreenState extends State<AddCampaignScreen> {
  List<dynamic> primaryCategories = [];
  List<dynamic> subCategoriesMasters = [];
  List<dynamic> subCategories = [];
  List<dynamic> result1 = [];
  List<dynamic> result2 = [];
  String? categoryId;
  String? subCategoryId;
  late String finalCategory;
  late String finalSubCategory;
  late String concatenatedString;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    this.primaryCategories.add({"id": 1, "name": "Website Development"});
    this.primaryCategories.add({"id": 2, "name": "Mobile App Development"});
    this.primaryCategories.add({"id": 3, "name": "Digital Marketing"});
    this.primaryCategories.add({"id": 4, "name": "CRM Support"});
    this.primaryCategories.add({"id": 5, "name": "Software Testing"});
    this.primaryCategories.add({"id": 6, "name": "Creative Services"});
    this.primaryCategories.add({"id": 7, "name": "Content Writing"});
    this.primaryCategories.add({"id": 8, "name": "Virtual Assistance"});
    this.primaryCategories.add({"id": 9, "name": "Professional Consulting"});

    this.subCategoriesMasters = [
      {"ID": 1, "Name": "Landing Page Design And Development", "ParentId": 1},
      {"ID": 2, "Name": "E-Commerce Website Development", "ParentId": 1},
      {"ID": 3, "Name": "Content Management System (CMS) Setup", "ParentId": 1},
      {"ID": 4, "Name": "Website Maintenance And Updates", "ParentId": 1},
      {"ID": 1, "Name": "Android App Development", "ParentId": 2},
      {"ID": 2, "Name": "iOS App Development", "ParentId": 2},
      {"ID": 3, "Name": "Cross-Platform App Development", "ParentId": 2},
      {"ID": 4, "Name": "App Testing And Quality Assurance", "ParentId": 2},
      {
        "ID": 5,
        "Name": "App Publishing in App Store & Playstore",
        "ParentId": 2
      },
      {"ID": 6, "Name": "App Maintenance And Updates", "ParentId": 2},
      {"ID": 1, "Name": "Email Marketing", "ParentId": 3},
      {"ID": 2, "Name": "Influencer Marketing", "ParentId": 3},
      {"ID": 3, "Name": "Affiliate Marketing", "ParentId": 3},
      {"ID": 4, "Name": "Search Engine Optimization (SEO)", "ParentId": 3},
      {"ID": 5, "Name": "Social Media Advertising", "ParentId": 3},
      {"ID": 6, "Name": "Paid Ads / Lead Generation", "ParentId": 3},
      {"ID": 1, "Name": "Zoho CRM Implementation", "ParentId": 4},
      {"ID": 2, "Name": "Zoho Integration & Maintenance", "ParentId": 4},
      {"ID": 3, "Name": "Salesforce CRM Implementation", "ParentId": 4},
      {"ID": 4, "Name": "Salesforce Integration & Maintenance", "ParentId": 4},
      {"ID": 1, "Name": "Product Prototype Testing", "ParentId": 5},
      {"ID": 2, "Name": "Manual Testing", "ParentId": 5},
      {"ID": 3, "Name": "UX UI Testing", "ParentId": 5},
      {"ID": 4, "Name": "Performance Testing", "ParentId": 5},
      {"ID": 1, "Name": "Graphic Design", "ParentId": 6},
      {"ID": 2, "Name": "Video Editing", "ParentId": 6},
      {"ID": 3, "Name": "Photography", "ParentId": 6},
      {"ID": 4, "Name": "Logo Design", "ParentId": 6},
      {"ID": 5, "Name": "Packaging Design", "ParentId": 6},
      {"ID": 1, "Name": "Blog Writing", "ParentId": 7},
      {"ID": 2, "Name": "Technical Writing", "ParentId": 7},
      {"ID": 3, "Name": "Ghostwriting", "ParentId": 7},
      {"ID": 4, "Name": "EBook Writing", "ParentId": 7},
      {"ID": 1, "Name": "Data Entry", "ParentId": 8},
      {"ID": 2, "Name": "Virtual Assistant", "ParentId": 8},
      {"ID": 3, "Name": "Book Keeping", "ParentId": 8},
      {"ID": 4, "Name": "Customer Support", "ParentId": 8},
      {"ID": 1, "Name": "Legal Consultation", "ParentId": 9},
      {"ID": 2, "Name": "Business Consulting", "ParentId": 9},
      {"ID": 3, "Name": "Financial Consulting", "ParentId": 9},
      {"ID": 4, "Name": "Marketing Strategy", "ParentId": 9},
      {"ID": 5, "Name": "Human Resource Consulting", "ParentId": 9},
    ];
  }

  static final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    final controller2 = Get.put(CampaignController());
    return Container(
      child: Container(
        padding: const EdgeInsets.only(
            top: tDefaultSize,
            left: tDefaultSize,
            right: tDefaultSize,
            bottom: 100),
        child: Expanded(
          child: SingleChildScrollView(
            child: Container(
              height: 900,
              child: Column(
                children: [
                  SizedBox(
                    height: 30,
                  ),
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Lottie.asset('assets/images/99826-add-added.json'),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Form(
                    key: _formKey,
                    child: FutureBuilder(
                      future: controller.getCompanyData(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.done) {
                          if (snapshot.hasData) {
                            CompanyModel companyData =
                                snapshot.data as CompanyModel;
                            return Column(
                              children: [
                                TextFormField(
                                  controller: controller2.position,
                                  decoration: InputDecoration(
                                    label: Text(
                                      "Position",
                                      style: GoogleFonts.montserrat(
                                          color: tSecondaryColor,
                                          fontWeight: FontWeight.bold
                                      ),
                                    ),
                                    hintText: "Enter position",
                                    hintStyle:
                                        TextStyle(color: tSecondaryColor),
                                    prefixIcon: Icon(
                                      Icons.work_history,
                                      color: Colors.blue,
                                    ),
                                    border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 2.0,
                                            color: tSecondaryColor)),
                                    labelStyle:
                                        TextStyle(color: tSecondaryColor),
                                    focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 2.0,
                                            color: tSecondaryColor)),
                                  ),
                                  style: GoogleFonts.montserrat(color: tSecondaryColor),
                                ),
                                const SizedBox(
                                  height: tFormHeight - 20,
                                ),
                                TextFormField(
                                  controller: controller2.askPrice,
                                  decoration: InputDecoration(
                                    label: Text(
                                      "Price Per Hour",
                                      style: GoogleFonts.montserrat(color: tSecondaryColor,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    hintText: "Enter offered price",
                                    hintStyle:
                                        TextStyle(color: tSecondaryColor),
                                    prefixIcon: Icon(
                                      Icons.monetization_on,
                                      color: Colors.blue,
                                    ),
                                    border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 2.0,
                                            color: tSecondaryColor)),
                                    labelStyle:
                                        TextStyle(color: tSecondaryColor),
                                    focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 2.0,
                                            color: tSecondaryColor)),
                                  ),
                                  style: GoogleFonts.montserrat(color: tSecondaryColor),
                                ),
                                const SizedBox(
                                  height: tFormHeight - 20,
                                ),
                                FormHelper.dropDownWidget(
                                    context,
                                    "Select a category",
                                    this.categoryId,
                                    this.primaryCategories, (onChangedVal) {
                                  this.categoryId = onChangedVal;
                                  print("Selected Category: $onChangedVal");
                                  this.result1 = this
                                      .primaryCategories
                                      .where((element) =>
                                          element["id"].toString() ==
                                          onChangedVal.toString())
                                      .toList();
                                  this.finalCategory =
                                      result1[0]["name"].toString();
                                  this.subCategories = this
                                      .subCategoriesMasters
                                      .where(
                                        (subCategoryItem) =>
                                            subCategoryItem["ParentId"]
                                                .toString() ==
                                            onChangedVal.toString(),
                                      )
                                      .toList();
                                  this.subCategoryId = null;
                                  setState(() {});
                                }, (onValidateVal) {
                                  if (onValidateVal == null) {
                                    return "Please select a category";
                                  }
                                  return null;
                                },
                                    borderColor: tSecondaryColor,
                                    borderWidth: 2.0,
                                    prefixIcon: Icon(Icons.category),
                                    prefixIconPaddingLeft: 6,
                                    showPrefixIcon: true,
                                    prefixIconColor: Colors.blue,
                                    paddingLeft: 0,
                                    paddingRight: 0,
                                    borderRadius: 5,
                                    borderFocusColor: tSecondaryColor,
                                    optionValue: "id",
                                    hintFontSize: 16,
                                    contentPadding: 20,
                                    optionLabel: "name"),
                                const SizedBox(
                                  height: tFormHeight - 20,
                                ),
                                FormHelper.dropDownWidget(
                                    context,
                                    "Select a sub-category",
                                    this.subCategoryId,
                                    this.subCategories, (onChangedVal) {
                                  this.subCategoryId = onChangedVal;
                                  print("Selected Sub-Category: $onChangedVal");
                                  this.result2 = this
                                      .subCategoriesMasters
                                      .where((subCategoryItem) =>
                                          subCategoryItem["ParentId"]
                                              .toString() ==
                                          this.categoryId.toString())
                                      .toList();
                                  this.result2 = this
                                      .result2
                                      .where((element) =>
                                          element["ID"].toString() ==
                                          this.subCategoryId.toString())
                                      .toList();
                                  this.finalSubCategory =
                                      result2[0]["Name"].toString();
                                  this.concatenatedString = this
                                          .finalCategory
                                          .toString()
                                          .toLowerCase() +
                                      " " +
                                      this
                                          .finalSubCategory
                                          .toString()
                                          .toLowerCase();
                                }, (onValidate) {
                                  return null;
                                },
                                    borderColor: tSecondaryColor,
                                    borderWidth: 2.0,
                                    prefixIcon: Icon(Icons.category),
                                    prefixIconPaddingLeft: 6,
                                    showPrefixIcon: true,
                                    prefixIconColor: Colors.blue,
                                    paddingLeft: 0,
                                    paddingRight: 0,
                                    borderRadius: 5,
                                    borderFocusColor: tSecondaryColor,
                                    optionValue: "ID",
                                    hintFontSize: 16,
                                    contentPadding: 20,
                                    optionLabel: "Name"),
                                const SizedBox(
                                  height: tFormHeight - 20,
                                ),
                                TextFormField(
                                  controller: controller2.jobDescription,
                                  decoration: InputDecoration(
                                    label: Text(
                                      "Job Description",
                                      style: GoogleFonts.montserrat(color: tSecondaryColor,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    hintText: "Enter job description",
                                    hintStyle:
                                        TextStyle(color: tSecondaryColor),
                                    prefixIcon: Icon(
                                      Icons.info,
                                      color: Colors.blue,
                                    ),
                                    border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 2.0,
                                            color: tSecondaryColor)),
                                    labelStyle:
                                        TextStyle(color: tSecondaryColor),
                                    focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 2.0,
                                            color: tSecondaryColor)),
                                  ),
                                  style: GoogleFonts.montserrat(color: tSecondaryColor),
                                ),
                                const SizedBox(
                                  height: tFormHeight - 20,
                                ),
                                TextFormField(
                                  controller: controller2.termsAndConditions,
                                  decoration: InputDecoration(
                                    label: Text(
                                      "Terms & Conditions",
                                      style: GoogleFonts.montserrat(color: tSecondaryColor,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    hintText: "Enter T&C",
                                    hintStyle:
                                        TextStyle(color: tSecondaryColor),
                                    prefixIcon: Icon(
                                      Icons.integration_instructions,
                                      color: Colors.blue,
                                    ),
                                    border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 2.0,
                                            color: tSecondaryColor)),
                                    labelStyle:
                                        TextStyle(color: tSecondaryColor),
                                    focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 2.0,
                                            color: tSecondaryColor)),
                                  ),
                                  style: GoogleFonts.montserrat(color: tSecondaryColor),
                                ),
                                const SizedBox(
                                  height: tFormHeight - 20,
                                ),
                                TextFormField(
                                  readOnly: true,
                                  initialValue: companyData.id,
                                  decoration: InputDecoration(
                                    label: Text(
                                      "Company ID",
                                      style: GoogleFonts.montserrat(color: tSecondaryColor,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    prefixIcon: Icon(
                                      Icons.code,
                                      color: Colors.blue,
                                    ),
                                    border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 2.0,
                                            color: tSecondaryColor)),
                                    labelStyle:
                                        TextStyle(color: tSecondaryColor),
                                    focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 2.0,
                                            color: tSecondaryColor)),
                                  ),
                                  style: GoogleFonts.montserrat(color: tSecondaryColor),
                                ),
                                const SizedBox(
                                  height: tFormHeight - 20,
                                ),
                                TextFormField(
                                  readOnly: true,
                                  initialValue: companyData.companyName,
                                  decoration: InputDecoration(
                                    label: Text(
                                      "Company Name",
                                      style: GoogleFonts.montserrat(color: tSecondaryColor,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    prefixIcon: Icon(
                                      Icons.work,
                                      color: Colors.blue,
                                    ),
                                    border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 2.0,
                                            color: tSecondaryColor)),
                                    labelStyle:
                                        TextStyle(color: tSecondaryColor),
                                    focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 2.0,
                                            color: tSecondaryColor)),
                                  ),
                                  style: GoogleFonts.montserrat(color: tSecondaryColor),
                                ),
                                const SizedBox(
                                  height: tFormHeight - 20,
                                ),
                                TextFormField(
                                  readOnly: true,
                                  initialValue: companyData.companyEmail,
                                  decoration: InputDecoration(
                                    label: Text(
                                      "Company E-mail ID",
                                      style: GoogleFonts.montserrat(color: tSecondaryColor,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    prefixIcon: Icon(
                                      Icons.email,
                                      color: Colors.blue,
                                    ),
                                    border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 2.0,
                                            color: tSecondaryColor)),
                                    labelStyle:
                                        TextStyle(color: tSecondaryColor),
                                    focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 2.0,
                                            color: tSecondaryColor)),
                                  ),
                                  style: GoogleFonts.montserrat(color: tSecondaryColor),
                                ),
                                const SizedBox(
                                  height: tFormHeight,
                                ),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      if (_formKey.currentState!.validate()) {
                                        final campaign = CampaignModel(
                                            position: controller2.position.text
                                                .trim(),
                                            askPrice: controller2.askPrice.text
                                                .trim(),
                                            jobDescription: controller2
                                                .jobDescription.text
                                                .trim(),
                                            termsAndConditions: controller2
                                                .termsAndConditions.text
                                                .trim(),
                                            companyId:
                                                companyData.id.toString(),
                                            companyName:
                                                companyData.companyName,
                                            companyEmail:
                                                companyData.companyEmail,
                                            acceptedBy: [],
                                            rejectedBy: [],
                                            selectedCategory:
                                                this.finalCategory,
                                            selectedSubCategory:
                                                this.finalSubCategory,
                                            concatenatedCategory:
                                                this.concatenatedString);
                                        CampaignController.instance
                                            .createCampaign(campaign);
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue,
                                        side: BorderSide.none,
                                        shape: StadiumBorder()),
                                    child: const Text(
                                      "Add Job",
                                      style: TextStyle(
                                          fontFamily: 'Montserrat',
                                          color: Colors.white),
                                    ),
                                  ),
                                )
                              ],
                            );
                          } else if (snapshot.hasError) {
                            return Center(
                                child: Text(snapshot.error.toString()));
                          } else {
                            return const Center(
                                child: Text("Something went wrong"));
                          }
                        } else {
                          return Center(child: CircularProgressIndicator());
                        }
                      },
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
