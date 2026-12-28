import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:residenthubmobile/data/reference_data.dart';
import 'package:residenthubmobile/main.dart';
import 'package:residenthubmobile/state/app_state.dart';

void main() {
  testWidgets(
      'Ward Head can switch English/Hausa, sign in with bound device, and view offline queue',
      (WidgetTester tester) async {
    final state = AppStateController(enableOfflineTestFixture: true)
      ..isOfflineMode = true;

    await tester.pumpWidget(KanoResidentHubMobileApp(state: state));

    expect(find.textContaining('Ward Head / Data Officer Sign In'),
        findsOneWidget);

    // Switch to Hausa localization
    await tester.tap(find.text('HAUSA'));
    await tester.pump();
    expect(find.textContaining('Shigar Mai Unguwa'), findsOneWidget);

    // Enter credentials and sign in with bound device
    await tester.enterText(
      find.byKey(const Key('login_identifier_field')),
      'maiunguwa.jakara@kanoresidenthub.gov.ng',
    );
    await tester.enterText(
      find.byKey(const Key('login_password_field')),
      'password',
    );
    await tester.enterText(
      find.byKey(const Key('login_device_uuid_field')),
      'KANO-PILOT-DEV-0001',
    );
    await tester.tap(find.byKey(const Key('login_submit_button')));
    await tester.pumpAndSettle();

    // Verify Ward Head dashboard renders with resident count
    expect(find.textContaining('Mai Unguwa Musa Jakara'), findsOneWidget);
    expect(find.textContaining('Usman Bello Katsina'), findsOneWidget);
  });

  testWidgets(
      'Production state starts clean without demo residents and rejects empty or unverified offline sign-in',
      (WidgetTester tester) async {
    final state = AppStateController();

    expect(state.residents, isEmpty);
    expect(
        state.apiBaseUrl, 'https://kanoresidenthub.labsitytech.com.ng/api/v1');

    await tester.pumpWidget(KanoResidentHubMobileApp(state: state));

    // Empty submission shows validation error and remains unauthenticated
    await tester.tap(find.byKey(const Key('login_submit_button')));
    await tester.pumpAndSettle();

    expect(state.isAuthenticated, isFalse);
    expect(find.textContaining('Please enter your official email/ID'),
        findsOneWidget);

    // Offline sign-in without prior online binding is also rejected
    state.isOfflineMode = true;
    await tester.enterText(
      find.byKey(const Key('login_identifier_field')),
      'coordinator@kanoresidenthub.gov.ng',
    );
    await tester.enterText(
      find.byKey(const Key('login_password_field')),
      'password',
    );
    await tester.enterText(
      find.byKey(const Key('login_device_uuid_field')),
      'UNREGISTERED-DEV',
    );
    await tester.tap(find.byKey(const Key('login_submit_button')));
    await tester.pumpAndSettle();

    expect(state.isAuthenticated, isFalse);
    expect(find.textContaining('Initial device binding requires'),
        findsOneWidget);
  });

  testWidgets(
      'Registration wizard starts with empty personal fields and provides Kano 44 LGAs, global countries, and exhaustive occupations',
      (WidgetTester tester) async {
    // Reference data assertions
    expect(ReferenceData.nigerianStates.length, 37);
    expect(ReferenceData.nigerianLgasByState['Kano']?.length, 44);
    expect(ReferenceData.nigerianLgasByState['Kano'], contains('Wudil'));
    expect(ReferenceData.countries,
        containsAll(['Nigeria', 'Niger Republic', 'Cameroon', 'Chad', 'Benin Republic', 'Ghana', 'Togo', 'Lebanon', 'China']));
    expect(ReferenceData.occupations.length, greaterThanOrEqualTo(80));

    final state = AppStateController(enableOfflineTestFixture: true)
      ..isOfflineMode = true;
    await tester.pumpWidget(KanoResidentHubMobileApp(state: state));

    await tester.enterText(
      find.byKey(const Key('login_identifier_field')),
      'maiunguwa.jakara@kanoresidenthub.gov.ng',
    );
    await tester.enterText(
      find.byKey(const Key('login_password_field')),
      'password',
    );
    await tester.enterText(
      find.byKey(const Key('login_device_uuid_field')),
      'KANO-PILOT-DEV-0001',
    );
    await tester.tap(find.byKey(const Key('login_submit_button')));
    await tester.pumpAndSettle();

    // Navigate to New Resident registration tab
    await tester.tap(find.byKey(const Key('start_new_registration_button')));
    await tester.pumpAndSettle();

    // Step 1 should not pre-fill ID number; select NIN & enter number
    final idField = tester.widget<TextField>(
        find.byKey(const Key('wizard_id_number_field')));
    expect(idField.controller?.text, isEmpty);

    await tester.tap(find.byKey(const Key('wizard_id_type_field')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('National Identification Number (NIN)').last);
    await tester.pumpAndSettle();
    await tester.enterText(
        find.byKey(const Key('wizard_id_number_field')), '12345678901');

    // Move to Step 2
    await tester.tap(find.text('Continue').first);
    await tester.pumpAndSettle();

    // Verify DOB and Full Name are completely empty (not pre-entered)
    final dobField =
        tester.widget<TextField>(find.byKey(const Key('wizard_dob_field')));
    final nameField = tester
        .widget<TextField>(find.byKey(const Key('wizard_full_name_field')));
    expect(dobField.controller?.text, isEmpty);
    expect(nameField.controller?.text, isEmpty);
    expect(find.text('Katsina'), findsNothing);
    expect(find.text('Trader'), findsNothing);
    expect(find.text('1992-05-14'), findsNothing);
  });
}
