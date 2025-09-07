import 'package:cloud_firestore/cloud_firestore.dart';

class CampaignModel {
  final String? id;
  final String position;
  final String askPrice;
  final String jobDescription;
  final String termsAndConditions;
  final String companyId;
  final String companyName;
  final String companyEmail;
  List<dynamic> acceptedBy = [];
  List<dynamic> rejectedBy = [];
  final String selectedCategory;
  final String selectedSubCategory;
  final String concatenatedCategory;

  CampaignModel(
      {this.id,
      required this.position,
      required this.askPrice,
      required this.jobDescription,
      required this.termsAndConditions,
      required this.companyId,
      required this.companyName,
      required this.companyEmail,
      required this.acceptedBy,
      required this.rejectedBy,
      required this.selectedCategory,
      required this.selectedSubCategory,
      required this.concatenatedCategory});

  toJson() {
    return {
      "Position": position,
      "AskPrice": askPrice,
      "JobDescription": jobDescription,
      "Terms&Conditions": termsAndConditions,
      "CompanyID": companyId,
      "CompanyName": companyName,
      "CompanyEmail": companyEmail,
      "AcceptedBy": acceptedBy,
      "RejectedBy": rejectedBy,
      "SelectedCategory": selectedCategory,
      "SelectedSubCategory": selectedSubCategory,
      "ConcatenatedCategory": concatenatedCategory
    };
  }

  factory CampaignModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data()!;
    return CampaignModel(
        id: document.id,
        position: data["Position"],
        askPrice: data["AskPrice"],
        jobDescription: data["JobDescription"],
        termsAndConditions: data["Terms&Conditions"],
        companyId: data["CompanyID"],
        companyName: data["CompanyName"],
        companyEmail: data["CompanyEmail"],
        acceptedBy: data["AcceptedBy"],
        rejectedBy: data["RejectedBy"],
        selectedCategory: data["SelectedCategory"],
        selectedSubCategory: data["SelectedSubCategory"],
        concatenatedCategory: data["ConcatenatedCategory"]);
  }
}
