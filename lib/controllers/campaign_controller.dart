import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:hire_in_hour_final/models/campaign_model.dart';
import 'package:hire_in_hour_final/repository/authentication_repository/authentication_repository.dart';
import 'package:hire_in_hour_final/repository/authentication_repository/campaign_repository.dart';

class CampaignController extends GetxController{
  static CampaignController get instance => Get.find();

  final campaignRepo = Get.put(CampaignRepository());
  final _authRepo = Get.put(AuthenticationRepository());

  final position = TextEditingController();
  final askPrice = TextEditingController();
  final jobDescription = TextEditingController();
  final termsAndConditions = TextEditingController();

  Future<void> createCampaign (CampaignModel campaign) async {
    await campaignRepo.createCampaign(campaign);
  }

  Future<List<CampaignModel>> getAllCampaigns() async {
    return await campaignRepo.allCampaigns();
  }

  addApplicant(String? id){
    final email = _authRepo.firebaseUser.value?.email;
    if(email != null){
      return campaignRepo.addApplicant(id, email);
    } else {
      Get.snackbar("Error", "Please login to continue!");
    }
  }

  addRejection(String? id){
    final email = _authRepo.firebaseUser.value?.email;
    if(email != null){
      return campaignRepo.addRejection(id, email);
    } else {
      Get.snackbar("Error", "Please login to continue!");
    }
  }

  companySpecificCampaigns(){
    final email = _authRepo.firebaseUser.value?.email;
    if(email != null){
      return campaignRepo.companySpecificCampaigns(email);
    } else {
      Get.snackbar("Error", "Please login to continue!");
    }
  }

  userAcceptedCampaigns(){
    final email = _authRepo.firebaseUser.value?.email;
    if(email != null){
      return campaignRepo.userAcceptedCampaigns(email);
    } else {
      Get.snackbar("Error", "Please login to continue!");
    }
  }

  userRejectedCampaigns(){
    final email = _authRepo.firebaseUser.value?.email;
    if(email != null){
      return campaignRepo.userRejectedCampaigns(email);
    } else {
      Get.snackbar("Error", "Please login to continue!");
    }
  }

  userFilteredCampaigns(String str){
    final email = _authRepo.firebaseUser.value?.email;
    if(email != null){
      return campaignRepo.userFilteredCampaigns(email,str);
    } else {
      Get.snackbar("Error", "Please login to continue!");
    }
  }
}