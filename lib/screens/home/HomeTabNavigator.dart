import 'package:flutter/material.dart';

import 'HomeDetail.dart';
import 'HomeScreen.dart';

class HomeTabNavigator extends StatelessWidget {
  const HomeTabNavigator({super.key, required this.navigatorKey});

  final GlobalKey<NavigatorState> navigatorKey;

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      onGenerateRoute: (settings) {
        if (settings.name == '/') {
          return MaterialPageRoute(builder: (_) => const HomeScreen());
        } else if (settings.name == '/detail') {
          return MaterialPageRoute(builder: (_) => const HomeDetail());
        }
        return null;
      },
    );
  }
}
