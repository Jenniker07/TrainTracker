import 'package:flutter/material.dart';

import 'router.dart';
import 'theme.dart';

class TrainTrackerApp extends StatelessWidget {
  const TrainTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'TrainTracker',
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      themeMode: ThemeMode.dark,
      routerConfig: router,
    );
  }
}
