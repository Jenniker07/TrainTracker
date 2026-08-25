import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/active_journey/application/active_journey_auto_completer.dart';
import '../features/active_journey/application/active_journey_providers.dart';
import 'app_colors.dart';

/// Bottom navigation shell for the five top-level pages (Suche, Aktive
/// Fahrt, Karte, Statistik, Einstellungen). Sub-pages like
/// Verbindungsliste and Verbindungsdetail are pushed on top and are not
/// part of this shell.
class AppShell extends ConsumerWidget {
  const AppShell({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    ref.watch(activeJourneyAutoCompleterProvider);
    final hasActiveJourney = ref.watch(
      activeJourneyProvider.select((async) => async.value != null),
    );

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
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.search),
                label: 'Suche',
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: hasActiveJourney,
                  smallSize: 8,
                  backgroundColor: const Color(0xFFD8232A),
                  child: const Icon(Icons.train),
                ),
                label: 'Aktive Fahrt',
              ),
              const NavigationDestination(icon: Icon(Icons.map), label: 'Karte'),
              const NavigationDestination(
                icon: Icon(Icons.bar_chart),
                label: 'Statistik',
              ),
              const NavigationDestination(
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
