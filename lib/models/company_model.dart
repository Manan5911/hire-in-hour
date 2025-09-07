import 'package:cloud_firestore/cloud_firestore.dart';

class CompanyModel{
  final String? id;
  final String companyName;
  final String companyEmail;
  final String contactName;
  final String contactEmail;
  final String companyPhoneNo;
  final String companyPassword;
  final String userType;

  const CompanyModel({
    this.id,
    required this.companyName,
    required this.companyEmail,
    required this.contactName,
    required this.contactEmail,
    required this.companyPhoneNo,
    required this.companyPassword,
    this.userType = 'company'
});

  toJson(){
    return {
      "CompanyName": companyName,
      "CompanyEmail": companyEmail,
      "ContactName": contactName,
      "ContactEmail": contactEmail,
      "CompanyPhoneNo": companyPhoneNo,
      "CompanyPassword": companyPassword,
      "UserType": userType
    };
  }


  factory CompanyModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document){
    final data = document.data()!;
    return CompanyModel(id: document.id, companyName: data["CompanyName"], companyEmail: data["CompanyEmail"], companyPassword: data["CompanyPassword"], companyPhoneNo: data["CompanyPhoneNo"], contactName: data["ContactName"], contactEmail: data["ContactEmail"]);
  }
}