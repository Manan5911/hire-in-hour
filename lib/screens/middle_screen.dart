import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hire_in_hour_final/constants/colors.dart';
import 'package:hire_in_hour_final/constants/sizes.dart';
import 'package:hire_in_hour_final/controllers/profile_controller.dart';
import 'package:hire_in_hour_final/models/user_model.dart';
import 'package:hire_in_hour_final/screens/about_us_screen.dart';
import 'package:hire_in_hour_final/screens/app_home_screen.dart';

class MiddleScreen extends StatefulWidget {
  const MiddleScreen({Key? key}) : super(key: key);

  @override
  State<MiddleScreen> createState() => _MiddleScreenState();
}

class _MiddleScreenState extends State<MiddleScreen> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    return SafeArea(
        child: Scaffold(body: Center(child: CircularProgressIndicator())));
  }
}
