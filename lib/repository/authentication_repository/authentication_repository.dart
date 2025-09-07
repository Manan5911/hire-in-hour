import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:hire_in_hour_final/repository/authentication_repository/exceptions/signup_email_password_failure.dart';
import 'package:hire_in_hour_final/repository/authentication_repository/user_repository.dart';
import 'package:hire_in_hour_final/screens/about_us_screen.dart';
import 'package:hire_in_hour_final/screens/app_home_screen.dart';
import 'package:hire_in_hour_final/screens/brand_home_screen.dart';
import 'package:hire_in_hour_final/screens/middle_screen.dart';
import 'package:hire_in_hour_final/screens/otp_sccreen.dart';
import 'package:hire_in_hour_final/screens/splash_screen.dart';
import 'package:hire_in_hour_final/screens/user_profile_screen.dart';
import 'package:hire_in_hour_final/screens/welcome_screen.dart';

class AuthenticationRepository extends GetxController{
  static AuthenticationRepository get instance => Get.find();
  final _userRepo = Get.put(UserRepository());

  // Variables
  final _auth = FirebaseAuth.instance;
  late final Rx<User?> firebaseUser;

  @override
  void onReady(){
      Future.delayed(const Duration(seconds: 6));
      firebaseUser = Rx<User?>(_auth.currentUser);
      firebaseUser.bindStream(_auth.userChanges());
      ever(firebaseUser, _setInitialScreen);
  }

  _setInitialScreen(User? user){
    // print(firebaseUser.value);
    // final email = firebaseUser.value?.email;
    //
    // if(user == null){
    //   Get.offAll(()=> const WelcomeScreen());
    // }
    // else if (_userRepo.getUserType(email!).toString() == 'user'){
    //   Get.offAll(()=> const AppHomePage(title: ''));
    // }
    // else if(_userRepo.getUserType(email!).toString() == 'company'){
    //   Get.offAll(()=> const AboutScreen());
    // }

    Get.offAll(() => const WelcomeScreen());
  }

  Future<void> createUserWithEmailAndPassword(String email, String password) async{
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      firebaseUser.value != null ? Get.offAll(() => const AppHomePage(title: '')) : Get.to(() => const WelcomeScreen());
    } on FirebaseAuthException catch (e) {
      final ex = SignUpWithEmailAndPasswordFailure.code(e.code);
      print('FIREBASE AUTH EXCEPTION - ${ex.message}');
      Get.snackbar("Error", ex.message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withOpacity(0.1),
          colorText: Colors.red);
      throw ex;
    } catch(_){
      final ex = SignUpWithEmailAndPasswordFailure();
      print('FIREBASE AUTH EXCEPTION - ${ex.message}');
      Get.snackbar("Error", ex.message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withOpacity(0.1),
          colorText: Colors.red);
      throw ex;
    }
  }

  Future<void> createCompanyWithEmailAndPassword(String email, String password) async{
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      firebaseUser.value != null ? Get.offAll(() => const BrandHomeScreen(title: '')) : Get.to(() => const WelcomeScreen());
    } on FirebaseAuthException catch (e) {
      final ex = SignUpWithEmailAndPasswordFailure.code(e.code);
      print('FIREBASE AUTH EXCEPTION - ${ex.message}');
      Get.snackbar("Error", ex.message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withOpacity(0.1),
          colorText: Colors.red);
      throw ex;
    } catch(_){
      final ex = SignUpWithEmailAndPasswordFailure();
      print('FIREBASE AUTH EXCEPTION - ${ex.message}');
      Get.snackbar("Error", ex.message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withOpacity(0.1),
          colorText: Colors.red);
      throw ex;
    }
  }

  Future<void> loginUserWithEmailAndPassword(String email, String password) async{
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      Get.snackbar("Success", "Login Successfull!",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withOpacity(0.1),
          colorText: Colors.green);
    firebaseUser.value != null ? Get.offAll(() => const AppHomePage(title: '')) : Get.to(() => const WelcomeScreen());
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", "Login Failed!",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withOpacity(0.1),
          colorText: Colors.red);
    } catch(_){}
  }

  Future<void> loginCompanyWithEmailAndPassword(String email, String password) async{
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      Get.snackbar("Success", "Login Successfull!",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withOpacity(0.1),
          colorText: Colors.green);
      firebaseUser.value != null ? Get.offAll(() => const BrandHomeScreen(title: '')) : Get.to(() => const WelcomeScreen());
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", "Login Failed!",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withOpacity(0.1),
          colorText: Colors.red);
    } catch(_){}
  }

  Future<void> logout() async => await _auth.signOut();
}