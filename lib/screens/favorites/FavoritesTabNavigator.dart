import 'package:flutter/material.dart';

import 'FavoritesScreen.dart';

class FavoritesTabNavigator extends StatelessWidget {
  const FavoritesTabNavigator({super.key, required this.navigatorKey});

  final GlobalKey<NavigatorState> navigatorKey;

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      onGenerateRoute: (settings) {
        return MaterialPageRoute(builder: (_) => const FavoritesScreen());
      },
    );
  }
}
