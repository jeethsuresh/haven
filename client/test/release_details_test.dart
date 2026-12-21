import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:haven/release_details.dart';

void main() {
  testWidgets('shows this build and preserves its release day offline', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 140,
            child: ReleaseDetails(version: '2.4.1', date: '2024-02-29'),
          ),
        ),
      ),
    );
    expect(find.text('2.4.1'), findsOneWidget);
    expect(find.text('Released Thursday, February 29, 2024'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('unstamped builds do not claim a release date', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ReleaseDetails(version: '', date: ''),
        ),
      ),
    );
    expect(find.text('Development build'), findsOneWidget);
    expect(find.text('Unreleased'), findsOneWidget);
  });
}
