import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:traintracker/app/app.dart';

void main() {
  testWidgets('App starts on the search screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: TrainTrackerApp()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Suche'), findsWidgets);
  });
}
