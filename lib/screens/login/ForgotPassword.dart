import 'package:flutter/material.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPassword> {

  final newPasswordController = TextEditingController();
  bool obscureNewPassword = true;
  final confirmPasswordController = TextEditingController();
  bool obscureConfirmPassword = true;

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
                  _buildConfirmPasswordField(),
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
      "Forgot Password?",
      style: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        color: Colors.teal[700],
      ),
    );
  }



  Widget _buildNewPasswordField() {
    return TextField(
      controller: newPasswordController,
      obscureText: obscureNewPassword,
      decoration: InputDecoration(
        hintText: "Enter New Password",
        hintStyle: TextStyle(color: Colors.grey[500]),
        prefixIcon: Icon(Icons.lock, color: Colors.teal),
        suffixIcon: IconButton(
          icon: Icon(
            obscureNewPassword ? Icons.visibility_off : Icons.visibility,
            color: Colors.grey,
          ),
          onPressed: () {
            setState(() {
              obscureNewPassword = !obscureNewPassword;
            });
          },
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(50)),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
      ),
    );
  }

  Widget _buildConfirmPasswordField() {
    return TextField(
      controller: confirmPasswordController,
      obscureText: obscureConfirmPassword,
      decoration: InputDecoration(
        hintText: "Confirm Password",
        hintStyle: TextStyle(color: Colors.grey[500]),
        prefixIcon: Icon(Icons.lock, color: Colors.teal),
        suffixIcon: IconButton(
          icon: Icon(
            obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
            color: Colors.grey,
          ),
          onPressed: () {
            setState(() {
              obscureConfirmPassword = !obscureConfirmPassword;
            });
          },
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(50)),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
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
        "Reset Password",
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      ),
    );
  }
}
