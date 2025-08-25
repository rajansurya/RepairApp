import 'package:flutter/material.dart';

class HomeDetail extends StatelessWidget{
  const HomeDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: const Text(
          "🔍 Detail Page",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }

}