import 'package:flutter/material.dart';

class HomeDetail extends StatelessWidget {
  const HomeDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Navigator.of(context).canPop()
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.of(context).pop(),
              )
            : null,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text("Detail "),
        centerTitle: true,
        backgroundColor: Color(0xFF2D4B6E),
        titleTextStyle: TextStyle(color: Color(0xFFFFFFFF)),
      ),
      body: Container(
        child: const Text("🔍 Detail Page", style: TextStyle(fontSize: 22)),
      ),
    );
  }
}
