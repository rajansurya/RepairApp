import 'package:flutter/material.dart';

import 'ProfileScreen.dart';

class ProfileTabNavigator extends StatelessWidget {
  const ProfileTabNavigator({super.key, required this.navigatorKey});

  final GlobalKey<NavigatorState> navigatorKey;

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      onGenerateRoute: (settings) {
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      },
    );
  }
}
