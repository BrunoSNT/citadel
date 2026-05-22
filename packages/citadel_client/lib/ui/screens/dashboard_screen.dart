import 'package:citadel_client/ui/widgets/fleet_view.dart';
import 'package:citadel_client/ui/widgets/station_view.dart';
import 'package:citadel_client/ui/widgets/tech_view.dart';
import 'package:flutter/material.dart';
import '../widgets/top_hud.dart';
import '../widgets/map_view.dart';
import '../widgets/right_panel.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Pass the tab index and a callback to change it
          TopHUD(
            currentIndex: _currentTabIndex,
            onTabChanged: (index) => setState(() => _currentTabIndex = index),
          ),
          Expanded(
            child: IndexedStack(
              index: _currentTabIndex,
              children: [
                _buildMainGameLayer(),
                // const StationView(),
                // const TechView(),
                const FleetView(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainGameLayer() {
    return Stack(
      children: [
        const MapView(),
        // const Positioned(top: 0, right: 0, bottom: 0, child: RightPanel()),
      ],
    );
  }
}
