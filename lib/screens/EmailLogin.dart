import 'package:flutter/material.dart';

class EmailLogin extends StatefulWidget {
  const EmailLogin({super.key});

  @override
  State<EmailLogin> createState() => _EmailLoginScreenState();
}

class _EmailLoginScreenState extends State<EmailLogin> {

  final emailController = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeaderImage(),
            Padding(
              padding: const EdgeInsets.only(left: 16.0,right: 16.0,top: 70.0),
              child: Column(
                children: [
                  _buildTitle(),

                  const SizedBox(height: 20),
                  _buildNewPasswordField(),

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
      "Enter Your Email Id",
      style: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        color: Colors.teal[700],
      ),
    );
  }



  Widget _buildNewPasswordField() {
    return TextField(
      controller: emailController,
      decoration: InputDecoration(
        hintText: "Enter Your Email",
        hintStyle: TextStyle(color: Colors.grey[500]),
        suffixIcon: IconButton(
          icon: Icon(
           Icons.email,
          ), onPressed: () {  },
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(50)),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 14,horizontal: 10),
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
        "Send OTP",
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      ),
    );
  }
}
