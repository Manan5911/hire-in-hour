import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hire_in_hour_final/models/campaign_model.dart';

class CampaignRepository extends GetxController {
  static CampaignRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  createCampaign(CampaignModel campaign) async {
    await _db
        .collection("Campaigns")
        .add(campaign.toJson())
        .whenComplete(
          () => Get.snackbar("Success", "Your job has been created!",
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.green.withOpacity(0.1),
              colorText: Colors.green),
        )
        .catchError((error, stackTrace) {
      Get.snackbar("Error", "Something went wrong. Try again!",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withOpacity(0.1),
          colorText: Colors.red);
      print(error.toString());
    });
  }

  Future<List<CampaignModel>> allCampaigns() async {
    final snapshot = await _db.collection("Campaigns").get();
    final campaignData =
        snapshot.docs.map((e) => CampaignModel.fromSnapshot(e)).toList();
    return campaignData;
  }

  Future<List<CampaignModel>> companySpecificCampaigns(String email) async {
    final snapshot = await _db
        .collection("Campaigns")
        .where("CompanyEmail", isEqualTo: email)
        .get();
    final campaignData =
        snapshot.docs.map((e) => CampaignModel.fromSnapshot(e)).toList();
    return campaignData;
  }

  addApplicant(String? id, String email) async {
    DocumentReference ref = _db.collection("Campaigns").doc(id);
    ref
        .update({
          "AcceptedBy": FieldValue.arrayUnion([email])
        })
        .whenComplete(
          () => Get.snackbar("Success", "Accepted Successfully!",
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.green.withOpacity(0.1),
              colorText: Colors.green),
        )
        .catchError((error, stackTrace) {
          Get.snackbar("Error", "Something went wrong. Try again",
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.redAccent.withOpacity(0.1),
              colorText: Colors.red);
          print(error.toString());
        });
  }

  addRejection(String? id, String email) async {
    DocumentReference ref = _db.collection("Campaigns").doc(id);
    ref
        .update({
          "RejectedBy": FieldValue.arrayUnion([email])
        })
        .whenComplete(
          () => Get.snackbar("Success", "Rejected Successfully!",
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.green.withOpacity(0.1),
              colorText: Colors.green),
        )
        .catchError((error, stackTrace) {
          Get.snackbar("Error", "Something went wrong. Try again!",
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.redAccent.withOpacity(0.1),
              colorText: Colors.red);
          print(error.toString());
        });
  }

  Future<List<CampaignModel>> userAcceptedCampaigns(String email) async {
    final snapshot = await _db
        .collection("Campaigns")
        .where("AcceptedBy", arrayContains: email)
        .get();
    final campaignData =
        snapshot.docs.map((e) => CampaignModel.fromSnapshot(e)).toList();
    return campaignData;
  }

  Future<List<CampaignModel>> userRejectedCampaigns(String email) async {
    final snapshot = await _db
        .collection("Campaigns")
        .where("RejectedBy", arrayContains: email)
        .get();
    final campaignData =
        snapshot.docs.map((e) => CampaignModel.fromSnapshot(e)).toList();
    return campaignData;
  }

  Future<List<CampaignModel>> userFilteredCampaigns(String email, String str) async {
    final snapshot = await _db.collection("Campaigns").get();
    final campaignData =
        snapshot.docs.map((e) => CampaignModel.fromSnapshot(e)).toList();
    List<CampaignModel> finalList = [];
    for (int i = 0; i < campaignData.length; i++) {
      if (campaignData[i].acceptedBy.contains(email) ||
          campaignData[i].rejectedBy.contains(email)) {
        continue;
      } else {
        finalList.add(campaignData[i]);
      }
    }
    List<CampaignModel> resultList = [];
    for(int i = 0; i < finalList.length; i++){
      var searchString = finalList[i].concatenatedCategory.toString();
      if(searchString.contains(str)){
        resultList.add(finalList[i]);
      }
      else{
        continue;
      }
    }
    return resultList;
  }
}
