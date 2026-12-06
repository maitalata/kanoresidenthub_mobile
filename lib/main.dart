import 'package:flutter/material.dart';
import 'package:residenthubmobile/l10n/app_strings.dart';
import 'package:residenthubmobile/models/resident_models.dart';
import 'package:residenthubmobile/state/app_state.dart';

void main() {
  runApp(KanoResidentHubMobileApp(state: AppStateController()));
}

class KanoResidentHubMobileApp extends StatelessWidget {
  final AppStateController state;

  const KanoResidentHubMobileApp({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final strings = AppStrings(state.locale);
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: strings.appTitle,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF065F46),
              primary: const Color(0xFF065F46),
            ),
            scaffoldBackgroundColor: const Color(0xFFF8FAFC),
          ),
          home: state.isAuthenticated
              ? WardHeadHomeScreen(state: state, strings: strings)
              : MobileLoginScreen(state: state, strings: strings),
        );
      },
    );
  }
}

class MobileLoginScreen extends StatefulWidget {
  final AppStateController state;
  final AppStrings strings;

  const MobileLoginScreen({
    super.key,
    required this.state,
    required this.strings,
  });

  @override
  State<MobileLoginScreen> createState() => _MobileLoginScreenState();
}

class _MobileLoginScreenState extends State<MobileLoginScreen> {
  final _identifierController = TextEditingController(
    text: 'maiunguwa.jakara@kanoresidenthub.gov.ng',
  );
  final _passwordController = TextEditingController(text: 'password');
  final _deviceUuidController = TextEditingController(
    text: 'KANO-PILOT-DEV-0001',
  );
  bool _biometricConfirmed = true;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    _deviceUuidController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF064E3B),
        foregroundColor: Colors.white,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/kano_logo.png',
                  width: 30,
                  height: 30,
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => const Icon(
                    Icons.account_balance,
                    size: 22,
                    color: Color(0xFF064E3B),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                s.appTitle,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: widget.state.toggleLocale,
            icon: const Icon(Icons.language, color: Colors.white, size: 18),
            label: Text(
              widget.state.locale == 'en' ? 'HAUSA' : 'ENGLISH',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (widget.state.remoteWipeTriggered)
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.red.shade300),
                    ),
                    child: Text(
                      widget.state.statusMessage ?? '',
                      style: TextStyle(
                        color: Colors.red.shade900,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: Colors.grey.shade300),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: const Color(0xFF065F46).withValues(alpha: 0.25),
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  'assets/images/resident_hub_logo.png',
                                  fit: BoxFit.contain,
                                  errorBuilder: (_, _, _) => const Icon(
                                    Icons.verified_user,
                                    color: Color(0xFF065F46),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 46,
                              height: 46,
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                ),
                              ),
                              child: ClipOval(
                                child: Image.asset(
                                  'assets/images/kano_logo.png',
                                  fit: BoxFit.contain,
                                  errorBuilder: (_, _, _) => const Icon(
                                    Icons.shield,
                                    color: Color(0xFF065F46),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    s.signInTitle,
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    s.govSubtitle,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          key: const Key('login_identifier_field'),
                          controller: _identifierController,
                          decoration: InputDecoration(
                            labelText: s.identifierLabel,
                            border: const OutlineInputBorder(),
                            prefixIcon: const Icon(Icons.badge_outlined),
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextField(
                          key: const Key('login_password_field'),
                          controller: _passwordController,
                          obscureText: true,
                          decoration: InputDecoration(
                            labelText: s.passwordLabel,
                            border: const OutlineInputBorder(),
                            prefixIcon: const Icon(Icons.lock_outline),
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextField(
                          key: const Key('login_device_uuid_field'),
                          controller: _deviceUuidController,
                          decoration: InputDecoration(
                            labelText: s.deviceUuidLabel,
                            border: const OutlineInputBorder(),
                            prefixIcon: const Icon(Icons.phonelink_lock),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          value: _biometricConfirmed,
                          onChanged: (v) =>
                              setState(() => _biometricConfirmed = v),
                          title: Text(
                            s.biometricUnlock,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          secondary: const Icon(
                            Icons.fingerprint,
                            color: Color(0xFF065F46),
                          ),
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            key: const Key('login_submit_button'),
                            onPressed: () {
                              widget.state.signIn(
                                identifier: _identifierController.text,
                                password: _passwordController.text,
                                enteredDeviceUuid: _deviceUuidController.text,
                              );
                            },
                            icon: const Icon(Icons.login),
                            label: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: Text(
                                s.loginButton,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.teal.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    s.nonDiscriminationNotice,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.teal.shade900,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class WardHeadHomeScreen extends StatefulWidget {
  final AppStateController state;
  final AppStrings strings;

  const WardHeadHomeScreen({
    super.key,
    required this.state,
    required this.strings,
  });

  @override
  State<WardHeadHomeScreen> createState() => _WardHeadHomeScreenState();
}

class _WardHeadHomeScreenState extends State<WardHeadHomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    final state = widget.state;

    final tabs = [
      _DashboardView(
        state: state,
        strings: s,
        onStartRegistration: () => setState(() => _selectedIndex = 1),
      ),
      _SixStepRegistrationWizard(
        state: state,
        strings: s,
        onCompleted: () => setState(() => _selectedIndex = 2),
      ),
      _WardResidentsAndMovementView(state: state, strings: s),
      _TrainingAndSecurityView(state: state, strings: s),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF064E3B),
        foregroundColor: Colors.white,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(1.5),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/resident_hub_logo.png',
                  width: 32,
                  height: 32,
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => const Icon(
                    Icons.verified_user,
                    size: 20,
                    color: Color(0xFF064E3B),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    state.wardHeadName,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${state.assignedCommunityName} • ${state.assignedWardName} (${state.assignedLgaName})',
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 11, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Toggle Online / Offline Mode',
            onPressed: state.toggleOfflineSimulation,
            icon: Icon(
              state.isOfflineMode ? Icons.cloud_off : Icons.cloud_done,
              color: state.isOfflineMode
                  ? Colors.amber.shade300
                  : Colors.greenAccent,
            ),
          ),
          TextButton(
            onPressed: state.toggleLocale,
            child: Text(
              state.locale == 'en' ? 'HA' : 'EN',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Sign Out',
            onPressed: state.signOut,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: state.isOfflineMode
                ? Colors.amber.shade100
                : Colors.teal.shade50,
            child: Row(
              children: [
                Icon(
                  state.isOfflineMode ? Icons.wifi_off : Icons.lock,
                  size: 16,
                  color: state.isOfflineMode
                      ? Colors.amber.shade900
                      : Colors.teal.shade900,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    state.isOfflineMode
                        ? s.offlineModeBanner
                        : s.onlineModeBanner,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: state.isOfflineMode
                          ? Colors.amber.shade900
                          : Colors.teal.shade900,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (state.statusMessage != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: Colors.blueGrey.shade900,
              child: Text(
                state.statusMessage!,
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          Expanded(child: tabs[_selectedIndex]),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.dashboard_outlined),
            label: s.dashboardTab,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_add_alt_1),
            label: s.registerTab,
          ),
          NavigationDestination(
            icon: const Icon(Icons.groups_outlined),
            label: s.residentsTab,
          ),
          NavigationDestination(
            icon: const Icon(Icons.security_outlined),
            label: s.trainingTab,
          ),
        ],
      ),
    );
  }
}

class _DashboardView extends StatelessWidget {
  final AppStateController state;
  final AppStrings strings;
  final VoidCallback onStartRegistration;

  const _DashboardView({
    required this.state,
    required this.strings,
    required this.onStartRegistration,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: _MetricCard(
                title: strings.totalWardResidents,
                value: '${state.residents.length}',
                subtitle: state.assignedWardName,
                icon: Icons.people,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _MetricCard(
                title: strings.pendingOfflineSync,
                value: '${state.pendingSyncCount}',
                subtitle: 'Encrypted SQLCipher',
                icon: Icons.sync,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          key: const Key('start_new_registration_button'),
          onPressed: onStartRegistration,
          icon: const Icon(Icons.person_add),
          label: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Text(
              strings.isHausa
                  ? 'Yi Rijistar Sabon Mazauni (Matakai 6)'
                  : 'Register Newly Settled Resident (6-Step Flow)',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: state.isSyncing ? null : state.synchronizePendingRecords,
          icon: const Icon(Icons.cloud_upload_outlined),
          label: Text(strings.syncNowButton),
        ),
        const SizedBox(height: 20),
        Text(
          strings.isHausa
              ? 'Sabbin Mazauna da Aka Yi Rijista'
              : 'Recent Community Registrations',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...state.residents.map(
          (r) => Card(
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.grey.shade300),
            ),
            child: ListTile(
              title: Text(
                r.fullName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                '${r.systemReferenceNumber ?? r.offlineReferenceCode} • Origin: ${r.stateOfOrigin}\n${r.residentialAddress}',
              ),
              isThreeLine: true,
              trailing: Chip(
                label: Text(
                  r.isSynced ? 'SYNCED' : 'OFFLINE QUEUE',
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                backgroundColor: r.isSynced
                    ? Colors.teal.shade50
                    : Colors.amber.shade100,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;

  const _MetricCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF065F46)),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          Text(
            title,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
          Text(
            subtitle,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}

class _SixStepRegistrationWizard extends StatefulWidget {
  final AppStateController state;
  final AppStrings strings;
  final VoidCallback onCompleted;

  const _SixStepRegistrationWizard({
    required this.state,
    required this.strings,
    required this.onCompleted,
  });

  @override
  State<_SixStepRegistrationWizard> createState() =>
      _SixStepRegistrationWizardState();
}

class _SixStepRegistrationWizardState
    extends State<_SixStepRegistrationWizard> {
  int _currentStep = 0;

  final _fullNameCtrl = TextEditingController();
  final _dobCtrl = TextEditingController(text: '1992-05-14');
  String _sex = 'Male';
  final _phoneCtrl = TextEditingController();
  String _idType = 'NIN';
  final _idNumberCtrl = TextEditingController();
  final _stateOriginCtrl = TextEditingController(text: 'Katsina');
  final _lgaOriginCtrl = TextEditingController(text: 'Funtua');
  final _occupationCtrl = TextEditingController(text: 'Trader');
  final _prevStateCtrl = TextEditingController(text: 'Katsina');
  final _prevLgaCtrl = TextEditingController(text: 'Funtua');
  final _prevAddressCtrl = TextEditingController(text: 'Sabon Layi, Funtua');
  final _reasonCtrl = TextEditingController(text: 'Commerce & Trade');
  final _addressCtrl = TextEditingController();
  final _landlordNameCtrl = TextEditingController();
  final _landlordPhoneCtrl = TextEditingController();
  final _emergencyNameCtrl = TextEditingController();
  final _emergencyPhoneCtrl = TextEditingController();
  final _emergencyRelCtrl = TextEditingController(text: 'Brother');

  @override
  void dispose() {
    _fullNameCtrl.dispose();
    _dobCtrl.dispose();
    _phoneCtrl.dispose();
    _idNumberCtrl.dispose();
    _stateOriginCtrl.dispose();
    _lgaOriginCtrl.dispose();
    _occupationCtrl.dispose();
    _prevStateCtrl.dispose();
    _prevLgaCtrl.dispose();
    _prevAddressCtrl.dispose();
    _reasonCtrl.dispose();
    _addressCtrl.dispose();
    _landlordNameCtrl.dispose();
    _landlordPhoneCtrl.dispose();
    _emergencyNameCtrl.dispose();
    _emergencyPhoneCtrl.dispose();
    _emergencyRelCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    return Stepper(
      currentStep: _currentStep,
      onStepContinue: () {
        if (_currentStep < 3) {
          setState(() => _currentStep++);
        } else {
          if (_fullNameCtrl.text.trim().isEmpty ||
              _addressCtrl.text.trim().isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Full Name and Residential Address are required.'),
              ),
            );
            return;
          }
          widget.state.registerNewResident(
            fullName: _fullNameCtrl.text.trim(),
            dateOfBirth: _dobCtrl.text.trim(),
            sex: _sex,
            phoneNumber: _phoneCtrl.text.trim(),
            idType: _idType,
            idNumber: _idNumberCtrl.text.trim(),
            stateOfOrigin: _stateOriginCtrl.text.trim(),
            lgaOfOrigin: _lgaOriginCtrl.text.trim(),
            occupation: _occupationCtrl.text.trim(),
            previousState: _prevStateCtrl.text.trim(),
            previousLga: _prevLgaCtrl.text.trim(),
            previousAddress: _prevAddressCtrl.text.trim(),
            reasonForMoving: _reasonCtrl.text.trim(),
            residentialAddress: _addressCtrl.text.trim(),
            gpsLatitude: 11.9994,
            gpsLongitude: 8.5188,
            landlordName: _landlordNameCtrl.text.trim(),
            landlordPhone: _landlordPhoneCtrl.text.trim(),
            emergencyContactName: _emergencyNameCtrl.text.trim(),
            emergencyContactPhone: _emergencyPhoneCtrl.text.trim(),
            emergencyContactRelationship: _emergencyRelCtrl.text.trim(),
          );
          widget.onCompleted();
        }
      },
      onStepCancel: () {
        if (_currentStep > 0) {
          setState(() => _currentStep--);
        }
      },
      steps: [
        Step(
          title: Text(s.step1Title),
          isActive: _currentStep >= 0,
          content: Column(
            children: [
              DropdownButtonFormField<String>(
                initialValue: _idType,
                decoration: const InputDecoration(
                  labelText: 'Approved Identification Type',
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'NIN',
                    child: Text('National Identification Number (NIN)'),
                  ),
                  DropdownMenuItem(
                    value: 'VOTER_CARD',
                    child: Text('Permanent Voter Card (PVC)'),
                  ),
                  DropdownMenuItem(
                    value: 'PASSPORT',
                    child: Text('International Passport'),
                  ),
                ],
                onChanged: (v) => setState(() => _idType = v ?? 'NIN'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _idNumberCtrl,
                decoration: const InputDecoration(
                  labelText: 'Identification Number (Encrypted on Save)',
                ),
              ),
            ],
          ),
        ),
        Step(
          title: Text(s.step2Title),
          isActive: _currentStep >= 1,
          content: Column(
            children: [
              TextField(
                key: const Key('wizard_full_name_field'),
                controller: _fullNameCtrl,
                decoration: const InputDecoration(labelText: 'Full Name *'),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _dobCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Date of Birth (YYYY-MM-DD)',
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _sex,
                      decoration: const InputDecoration(labelText: 'Sex'),
                      items: const [
                        DropdownMenuItem(value: 'Male', child: Text('Male')),
                        DropdownMenuItem(
                          value: 'Female',
                          child: Text('Female'),
                        ),
                      ],
                      onChanged: (v) => setState(() => _sex = v ?? 'Male'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _phoneCtrl,
                decoration: const InputDecoration(
                  labelText: 'Telephone Number',
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _stateOriginCtrl,
                      decoration: const InputDecoration(
                        labelText: 'State of Origin',
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _occupationCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Occupation',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Step(
          title: Text(s.step3Title),
          isActive: _currentStep >= 2,
          content: Column(
            children: [
              TextField(
                key: const Key('wizard_address_field'),
                controller: _addressCtrl,
                decoration: const InputDecoration(
                  labelText:
                      'Current Residential Address / Identifiable Location *',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _prevAddressCtrl,
                decoration: const InputDecoration(
                  labelText: 'Previous Place of Residence',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _landlordNameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Name of Landlord / Property Owner',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _emergencyNameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Emergency Contact Name',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _emergencyPhoneCtrl,
                decoration: const InputDecoration(
                  labelText: 'Emergency Contact Phone',
                ),
              ),
            ],
          ),
        ),
        Step(
          title: Text(s.step4Title),
          isActive: _currentStep >= 3,
          content: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'GPS Coordinates locked (11.9994° N, 8.5188° E). Press Continue to generate a unique reference number and store encrypted record.',
            ),
          ),
        ),
      ],
    );
  }
}

class _WardResidentsAndMovementView extends StatelessWidget {
  final AppStateController state;
  final AppStrings strings;

  const _WardResidentsAndMovementView({
    required this.state,
    required this.strings,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: state.residents.length,
      itemBuilder: (context, index) {
        final r = state.residents[index];
        return Card(
          elevation: 0,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Colors.grey.shade300),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      r.fullName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      r.systemReferenceNumber ?? r.offlineReferenceCode,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF065F46),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Address: ${r.residentialAddress}\nOrigin: ${r.stateOfOrigin} • Status: ${r.residencyStatus}',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: OutlinedButton.icon(
                    onPressed: () => _showMovementDialog(context, r),
                    icon: const Icon(Icons.transfer_within_a_station, size: 16),
                    label: Text(
                      strings.isHausa
                          ? 'Sabunta Adireshi / Tashin Mazauni (Mataki 6)'
                          : 'Step 6: Update Residence / Log Movement',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showMovementDialog(BuildContext context, ResidentDraft resident) {
    final addressCtrl = TextEditingController(
      text: resident.residentialAddress,
    );
    final reasonCtrl = TextEditingController(text: 'Moved to new house');
    String moveType = 'internal_transfer';

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Step 6 Update: ${resident.fullName}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              initialValue: moveType,
              items: const [
                DropdownMenuItem(
                  value: 'internal_transfer',
                  child: Text('Changed Address Within Ward'),
                ),
                DropdownMenuItem(
                  value: 'inter_lga',
                  child: Text('Relocated to Another Kano LGA'),
                ),
                DropdownMenuItem(
                  value: 'departed_state',
                  child: Text('Departed Kano State'),
                ),
              ],
              onChanged: (v) => moveType = v ?? 'internal_transfer',
            ),
            const SizedBox(height: 10),
            TextField(
              controller: addressCtrl,
              decoration: const InputDecoration(
                labelText: 'New Address / Destination',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: reasonCtrl,
              decoration: const InputDecoration(labelText: 'Reason for Change'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              state.recordResidentMovement(
                resident: resident,
                movementType: moveType,
                newAddress: addressCtrl.text,
                destinationState: 'Kano',
                reason: reasonCtrl.text,
              );
              Navigator.pop(ctx);
            },
            child: const Text('Save Movement Update'),
          ),
        ],
      ),
    );
  }
}

class _TrainingAndSecurityView extends StatelessWidget {
  final AppStateController state;
  final AppStrings strings;

  const _TrainingAndSecurityView({required this.state, required this.strings});

  @override
  Widget build(BuildContext context) {
    final modules = [
      'Module 1: Use of the Standardized Mobile Device',
      'Module 2: Operation of the Registration Application',
      'Module 3: Identity Verification Procedures',
      'Module 4: Data Accuracy & Quality Control',
      'Module 5: Cybersecurity & Password Protection',
      'Module 6: Privacy & Resident Confidentiality (NDPA)',
      'Module 7: Reporting Lost Devices & Security Breaches',
      'Module 8: Proper Handling of Residents & Non-Discrimination',
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: Colors.red.shade50,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: Colors.red.shade200),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.reportLostDeviceTitle,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.red.shade900,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Per Section 8 & Module 7: Immediately alert the Control Centre if this device is compromised or stolen.',
                  style: TextStyle(fontSize: 12, color: Colors.red.shade800),
                ),
                const SizedBox(height: 12),
                FilledButton.tonalIcon(
                  onPressed: state.executeEmergencyLocalWipe,
                  icon: const Icon(Icons.warning_amber_rounded),
                  label: const Text(
                    'Trigger Emergency Device Lock & Local Wipe',
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Mandatory 8-Module Ward Head Training Guide (Section 15)',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...modules.map(
          (m) => ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.check_circle, color: Color(0xFF065F46)),
            title: Text(
              m,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
            subtitle: const Text(
              'Certified & Active',
              style: TextStyle(fontSize: 11),
            ),
          ),
        ),
      ],
    );
  }
}
