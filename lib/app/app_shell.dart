import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app_colors.dart';

/// Bottom navigation shell for the four top-level pages
/// (Suche, Karte, Statistik, Einstellungen). Sub-pages like
/// Verbindungsliste, Verbindungsdetail, and Aktive Fahrt are
/// pushed on top and are not part of this shell.
class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: colors.surface,
          indicatorColor: colors.chip,
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) => TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w500,
              color: states.contains(WidgetState.selected)
                  ? colors.text
                  : colors.text3,
            ),
          ),
          iconTheme: WidgetStateProperty.resolveWith(
            (states) => IconThemeData(
              color: states.contains(WidgetState.selected)
                  ? colors.text
                  : colors.text3,
            ),
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: colors.line)),
          ),
          child: NavigationBar(
            elevation: 0,
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: (index) => navigationShell.goBranch(
              index,
              initialLocation: index == navigationShell.currentIndex,
            ),
            destinations: const [
              NavigationDestination(icon: Icon(Icons.search), label: 'Suche'),
              NavigationDestination(icon: Icon(Icons.map), label: 'Karte'),
              NavigationDestination(
                icon: Icon(Icons.bar_chart),
                label: 'Statistik',
              ),
              NavigationDestination(
                icon: Icon(Icons.settings),
                label: 'Einstellungen',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
