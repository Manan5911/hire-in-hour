import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:hire_in_hour_final/models/company_model.dart';
import 'package:hire_in_hour_final/models/user_model.dart';
import 'package:hire_in_hour_final/repository/authentication_repository/authentication_repository.dart';
import 'package:hire_in_hour_final/repository/authentication_repository/company_repository.dart';
import 'package:hire_in_hour_final/repository/authentication_repository/user_repository.dart';

class ProfileController extends GetxController{
  static ProfileController get instance => Get.find();

  final _authRepo = Get.put(AuthenticationRepository());
  final _userRepo = Get.put(UserRepository());
  final _companyRepo = Get.put(CompanyRepository());

  getUserData() {
    final email = _authRepo.firebaseUser.value?.email;
    if(email != null){
      return _userRepo.getUserDetails(email);
    } else {
      Get.snackbar("Error", "Please login to continue!");
    }
  }

  getUserDataViaEmail(String? email){
    if(email != null){
      return _userRepo.getUserDetails(email);
    } else {
      Get.snackbar("Error", "Please Login to continue!");
    }
  }

  Future<List<UserModel>> getAllUsers() async {
    return await _userRepo.allUsers();
  }

  updateRecord(UserModel user) async {
    await _userRepo.updateUserRecord(user);
  }

  updateCompanyRecord(CompanyModel company) async {
    await _companyRepo.updateCompanyRecord(company);
  }

  getCompanyData(){
    final email = _authRepo.firebaseUser.value?.email;
    if(email != null){
      return _companyRepo.getCompanyDetails(email);
    } else {
      Get.snackbar("Error", "Please login to continue!");
    }
  }

  Future<List<CompanyModel>> getAllCompanies() async {
    return await _companyRepo.allCompanies();
  }
}