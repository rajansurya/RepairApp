import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';

class VerifyOtp extends StatefulWidget {
  const VerifyOtp({super.key});

  @override
  State<VerifyOtp> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtp> {
  final emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeaderImage(),
            Padding(
              padding: const EdgeInsets.only(
                left: 16.0,
                right: 16.0,
                top: 70.0,
              ),
              child: Column(
                children: [
                  _buildTitle(),
                  const SizedBox(height: 20),
                  _buildSubTitle(),
                  const SizedBox(height: 20),
                  _buildOtpSection(),
                  const SizedBox(height: 20),
                  _buildResendOtp(),
                  const SizedBox(height: 20),
                  _buildChangePasswordButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderImage() {
    return SizedBox(
      width: double.infinity,
      child: Image.asset('assets/topheader.png', fit: BoxFit.cover),
    );
  }

  Widget _buildTitle() {
    return Text(
      "OTP Verification",
      style: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        color: Colors.teal[700],
      ),
    );
  }

  Widget _buildSubTitle() {
    return Text(
      "Please Enter Verification code sent to \nyour Email Id  abc@gmail.com",
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: const Color(0xFFA7A7A7),
      ),
      textAlign: TextAlign.center,
    );
  }


  Widget _buildOtpSection() {
    return OtpTextField(
      alignment: Alignment.center,
      fieldHeight: 50,
      fieldWidth: 50,
      numberOfFields: 5,
      borderColor: Color(0xFF512DA8),
      //set to true to show as box or false to show as dash
      showFieldAsBox: true,
      //runs when a code is typed in
      onCodeChanged: (String code) {
        //handle validation or checks here
      },
      //runs when every textfield is filled
      onSubmit: (String verificationCode) {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: Text("Verification Code"),
              content: Text('Code entered is $verificationCode'),
            );
          },
        );
      }, // end onSubmit
    );
  }

  Widget _buildResendOtp() {
    return Text(
      "Resend OTP",
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Color(0xFF468C91),
      ),
    );
  }

  Widget _buildChangePasswordButton() {
    return ElevatedButton(
      onPressed: () {
        // Handle login
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF2F4F6F),
        foregroundColor: Colors.grey[300],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
        shadowColor: Colors.orangeAccent,
        elevation: 20,
      ),
      child: const Text(
        "Verify",
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      ),
    );
  }
}
