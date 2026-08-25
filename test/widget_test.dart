import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:traintracker/app/app.dart';
import 'package:traintracker/core/settings/settings_providers.dart';

void main() {
  testWidgets('App starts on the search screen', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: const TrainTrackerApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Suche'), findsWidgets);
  });
}
