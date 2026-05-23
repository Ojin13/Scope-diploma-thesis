import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope_design/scope_design.dart';

class TabbedScaffold extends StatelessWidget {
  const TabbedScaffold({required this.navigationShell, super.key});
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: AppNavigationBar(
        currentIndex: navigationShell.currentIndex,
        onDestinationSelected: _goBranch,
        destinations: const [
          NavigationDestination(
            label: 'Habits',
            icon: Icon(Icons.center_focus_strong),
          ),
          NavigationDestination(
            label: 'Lifegrid',
            icon: Icon(CupertinoIcons.calendar_today),
          ),
          NavigationDestination(label: 'Goals', icon: Icon(Icons.flag_rounded)),
          NavigationDestination(
            label: 'Home',
            icon: Icon(Icons.menu_rounded),
          ),
        ],
      ),
    );
  }

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      // If the user taps the currently selected tab, the navigation stack
      // should be popped to its root.
      initialLocation: index == navigationShell.currentIndex,
    );
  }
}
