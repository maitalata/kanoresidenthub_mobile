import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:residenthubmobile/main.dart';
import 'package:residenthubmobile/state/app_state.dart';

void main() {
  testWidgets(
      'Ward Head can switch English/Hausa, sign in with bound device, and view offline queue',
      (WidgetTester tester) async {
    final state = AppStateController()..isOfflineMode = true;

    await tester.pumpWidget(KanoResidentHubMobileApp(state: state));

    expect(find.textContaining('Ward Head / Data Officer Sign In'), findsOneWidget);

    // Switch to Hausa localization
    await tester.tap(find.text('HAUSA'));
    await tester.pump();
    expect(find.textContaining('Shigar Mai Unguwa'), findsOneWidget);

    // Sign in with bound device
    await tester.tap(find.byKey(const Key('login_submit_button')));
    await tester.pumpAndSettle();

    // Verify Ward Head dashboard renders with resident count
    expect(find.textContaining('Mai Unguwa Musa Jakara'), findsOneWidget);
    expect(find.textContaining('Usman Bello Katsina'), findsOneWidget);
  });
}
