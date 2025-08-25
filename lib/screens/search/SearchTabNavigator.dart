import 'package:flutter/material.dart';

import 'SearchScreen.dart';

class SearchTabNavigator extends StatelessWidget {
  const SearchTabNavigator({super.key, required this.navigatorKey});

  final GlobalKey<NavigatorState> navigatorKey;

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      onGenerateRoute: (settings) {
        if (settings.name == '/') {
          return MaterialPageRoute(builder: (_) => const SearchScreen());
        } else if (settings.name == '/filter') {
          return MaterialPageRoute(builder: (_) => const SearchScreen());
        }
        return null;
      },
    );
  }
}
