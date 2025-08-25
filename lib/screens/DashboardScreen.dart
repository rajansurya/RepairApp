import 'package:flutter/material.dart';
import 'package:repair_project/screens/profile/ProfileTabNavigator.dart';
import 'package:repair_project/screens/search/SearchTabNavigator.dart';

import 'AppRoutes.dart';
import 'favorites/FavoritesTabNavigator.dart';
import 'home/HomeTabNavigator.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<StatefulWidget> createState() => DrawerWithTabs();
}

class DrawerWithTabs extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final List<String> _labels = [
    "Home",
    "Book Repair",
    "Track status",
    "Orders",
  ];

  final List<IconData> _icons = [
    Icons.home,
    Icons.build, // repair tool
    Icons.location_on_outlined,
    Icons.inventory_2_outlined,
  ];
  final List<String> _routes = [
    AppRoutes.home,
    AppRoutes.search,
    AppRoutes.favorites,
    AppRoutes.profile,
  ];
  final List<GlobalKey<NavigatorState>> _navigatorKeys = [
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
  ];

  /*final List<Widget> _tabs = const [
    HomeTabNavigator(), // Tab 0
    SearchTabNavigator(), // Tab 1
    FavoritesTabNavigator(), // Tab 2
    ProfileTabNavigator(), // Tab 3
  ];*/

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  Future<bool> _handleBackPressed() async {
    final currentNavigator = _navigatorKeys[_selectedIndex].currentState!;
    if (currentNavigator.canPop()) {
      currentNavigator.pop();
      return false; // don’t exit app
    }
    return true; // exit app if root
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
     canPop: false,
      onPopInvokedWithResult: (didPop,result) async {
        if (didPop) return;
        final shouldExit = await _handleBackPressed();
        if (shouldExit) {
          // Let system handle exit
          Navigator.of(context).maybePop();
        }
      },
      child: Scaffold(
        drawer: const AppDrawer(),
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          title: Text("Dashboard"),
          centerTitle: true,
          backgroundColor: Color(0xFF2D4B6E),
          titleTextStyle: TextStyle(color: Color(0xFFFFFFFF)),
        ),
        body: IndexedStack(index: _selectedIndex, children: [
          HomeTabNavigator(navigatorKey: _navigatorKeys[0]),
          SearchTabNavigator(navigatorKey: _navigatorKeys[1]),
          ProfileTabNavigator(navigatorKey: _navigatorKeys[2]),
          FavoritesTabNavigator(navigatorKey: _navigatorKeys[3],)
        ]
        ),

        /*// 👇 Body will be routed
        body: Navigator(
          key: GlobalKey<NavigatorState>(),
          onGenerateRoute: AppRoutes.generateRoute,
          initialRoute: AppRoutes.home,
        ),*/
        bottomNavigationBar: CustomBottomBar(
          selectedIndex: _selectedIndex,
          onItemTapped: _onItemTapped,
          labels: _labels,
          icons: _icons,
        ),
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      ),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              "Navigation Drawer",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Settings"),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text("About"),
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}

class CustomBottomBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;
  final List<String> labels;
  final List<IconData> icons;

  const CustomBottomBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
    required this.labels,
    required this.icons,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: onItemTapped,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        backgroundColor: Colors.transparent,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 12),
        items: List.generate(
          labels.length,
          (index) => BottomNavigationBarItem(
            icon: Icon(icons[index]),
            label: labels[index],
          ),
        ),
      ),
    );
  }
}
