import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hire_in_hour_final/models/company_model.dart';
import 'package:hire_in_hour_final/models/user_model.dart';
import 'package:hire_in_hour_final/repository/authentication_repository/authentication_repository.dart';
import 'package:hire_in_hour_final/repository/authentication_repository/company_repository.dart';
import 'package:hire_in_hour_final/repository/authentication_repository/user_repository.dart';
import 'package:hire_in_hour_final/screens/app_home_screen.dart';
import 'package:hire_in_hour_final/screens/brand_signup_screen.dart';
import 'package:hire_in_hour_final/screens/otp_sccreen.dart';

class SignUpController extends GetxController {
    static SignUpController get instance => Get.find();
    final userRepo = Get.put(UserRepository());
    final companyRepo = Get.put(CompanyRepository());

    final email = TextEditingController();
    final password = TextEditingController();
    final fullName = TextEditingController();
    final phoneNo = TextEditingController();

    final companyEmail = TextEditingController();
    final companyName = TextEditingController();
    final contactEmail = TextEditingController();
    final contactName = TextEditingController();
    final companyPassword = TextEditingController();
    final companyPhoneNo = TextEditingController();


    // this function will be called from frontend
    void loginUser(String email, String password){
        AuthenticationRepository.instance.loginUserWithEmailAndPassword(email, password);
    }

    void loginCompany(String email, String password){
        String desiredEmail = "admindgtlmart@gmail.com";
        String desiredPassword = "admin123";
        if(email == desiredEmail && password == desiredPassword){
            Get.snackbar("Success", "Login Successfull!",
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.green.withOpacity(0.1),
                colorText: Colors.green);
            Get.to(() => const BrandSignupScreen());
        } else {
            AuthenticationRepository.instance.loginCompanyWithEmailAndPassword(
                email, password);
        }
    }

    Future<void> createUser(UserModel user) async{
        await AuthenticationRepository.instance.createUserWithEmailAndPassword(user.email, user.password);
        await userRepo.createUser(user);
    }

    Future<void> createCompany(CompanyModel company) async{
        await AuthenticationRepository.instance.createCompanyWithEmailAndPassword(company.companyEmail, company.companyPassword);
        await companyRepo.createCompany(company);
    }
}