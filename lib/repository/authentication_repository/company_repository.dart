import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hire_in_hour_final/models/company_model.dart';

class CompanyRepository extends GetxController{
  static CompanyRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  createCompany(CompanyModel company) async{
    await _db.collection("Companies").add(company.toJson())
        .whenComplete(() =>
        Get.snackbar("Success", "Your account has been created!",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green.withOpacity(0.1),
            colorText: Colors.green),
    )
        .catchError((error, stackTrace){
      Get.snackbar("Error", "Something went wrong. Try again!",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withOpacity(0.1),
          colorText: Colors.red);
      print(error.toString());
    });
  }

  Future<CompanyModel> getCompanyDetails (String email) async {
    final snapshot = await _db.collection("Companies").where("CompanyEmail", isEqualTo: email).get();
    final companyData = snapshot.docs.map((e) => CompanyModel.fromSnapshot(e)).single;
    return companyData;
  }

  Future<List<CompanyModel>> allCompanies () async {
    final snapshot = await _db.collection("Companies").get();
    final companyData = snapshot.docs.map((e) => CompanyModel.fromSnapshot(e)).toList();
    return companyData;
  }

  Future<void> updateCompanyRecord(CompanyModel company) async {
    await _db.collection("Companies").doc(company.id).update(company.toJson())
        .whenComplete(() =>
        Get.snackbar("Success", "Updated Sucessfully!",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green.withOpacity(0.1),
            colorText: Colors.green),
    )
        .catchError((error, stackTrace){
      Get.snackbar("Error", "Something went wrong. Try again!",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withOpacity(0.1),
          colorText: Colors.red);
      print(error.toString());
    });
  }
}