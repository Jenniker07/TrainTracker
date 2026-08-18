import 'package:go_router/go_router.dart';

import '../features/active_journey/presentation/active_journey_screen.dart';
import '../features/connection_detail/presentation/connection_detail_screen.dart';
import '../features/connection_list/presentation/connection_list_screen.dart';
import '../features/log_journey/presentation/log_journey_screen.dart';
import '../features/map/presentation/map_screen.dart';
import '../features/search/presentation/search_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/statistics/presentation/statistics_screen.dart';
import 'app_shell.dart';

final GoRouter router = GoRouter(
  initialLocation: '/search',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/search',
              builder: (context, state) => const SearchScreen(),
              routes: [
                GoRoute(
                  path: 'results',
                  builder: (context, state) => const ConnectionListScreen(),
                  routes: [
                    GoRoute(
                      path: 'detail/:connectionId',
                      builder: (context, state) =>
                          const ConnectionDetailScreen(),
                      routes: [
                        GoRoute(
                          path: 'active-journey',
                          builder: (context, state) =>
                              const ActiveJourneyScreen(),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/map',
              builder: (context, state) => const MapScreen(),
              routes: [
                GoRoute(
                  path: 'log-journey',
                  builder: (context, state) => const LogJourneyScreen(),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/statistics',
              builder: (context, state) => const StatisticsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/settings',
              builder: (context, state) => const SettingsScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
