import 'package:flutter/material.dart';
import 'package:bankit/colors.dart';
import 'package:bankit/views/achats_view/services_view.dart';
import 'package:bankit/views/home_view/home_view.dart';
import 'package:bankit/views/profile_view/profile_view.dart';
import 'package:bankit/views/magazins/atms_map_view.dart';
import 'package:bankit/widgets/navigation_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedBarIndex = 0;
  final List<Widget> _views = [
    const HomeView(),
    const ServicesView(),
    const AtmsMapView(),
    const ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _views[selectedBarIndex],
      bottomNavigationBar: SafeArea(
        child: AnimatedBottomBar(
          barItems: [
            BarItem(
              text: 'Home',
              iconData: Icons.account_balance_wallet_outlined,
              color: AppColors.navHome,
            ),
            BarItem(
              text: 'Services',
              iconData: Icons.grid_view_outlined,
              color: AppColors.navServices,
            ),
            BarItem(
              text: 'Map',
              iconData: Icons.map_outlined,
              color: AppColors.navMap,
            ),
            BarItem(
              text: 'Profile',
              iconData: Icons.person_outline,
              color: AppColors.navProfile,
            ),
          ],
          onBarTap: (index) {
            setState(() {
              selectedBarIndex = index;
            });
          },
        ),
      ),
    );
  }
}
