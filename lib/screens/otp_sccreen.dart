import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_in_hour_final/constants/colors.dart';
import 'package:hire_in_hour_final/constants/sizes.dart';

class OTPScreen extends StatelessWidget {
  const OTPScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(tDefaultSize),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("CO\nDE", style: GoogleFonts.montserrat(
            fontWeight: FontWeight.bold,
            fontSize: 80.0,
        ),),
            Text("Verification".toUpperCase(), style: GoogleFonts.montserrat(
              fontWeight: FontWeight.bold,
              fontSize: 20.0
            )),
            const SizedBox(height: 40.0,),
            Text("Enter the verification code sent via support@dgtlmart.com", textAlign: TextAlign.center,style: GoogleFonts.montserrat(
              fontSize: 18.0,
            ),),
            const SizedBox(height: 20.0,),
            OtpTextField(
              numberOfFields: 6,
              fillColor: Colors.black.withOpacity(0.1),
              filled: true,
              onSubmit: (code){
                print("OTP is => ${code}");
              },
            ),
            const SizedBox(height: 20.0,),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: (){}, style: ElevatedButton.styleFrom(
                  backgroundColor: tSecondaryColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8.0)))),child: const Text("NEXT", style: TextStyle(fontFamily: 'Montserrat')),)
            )
          ],
        ),
      ),
    );
  }
}
