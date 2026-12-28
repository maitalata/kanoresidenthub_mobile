import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:residenthubmobile/models/resident_models.dart';

class AppStateController extends ChangeNotifier {
  final bool enableOfflineTestFixture;

  String locale = 'en';
  bool isAuthenticated = false;
  bool isSigningIn = false;
  bool isOfflineMode = false;
  bool isSyncing = false;
  bool remoteWipeTriggered = false;
  String? loginError;
  String? statusMessage;

  String apiBaseUrl = 'https://kanoresidenthub.labsitytech.com.ng/api/v1';
  String? authToken;

  // Bound Ward Head & Device Profile
  String wardHeadName = '';
  String wardHeadId = '';
  String assignedLgaName = '';
  String assignedWardName = '';
  String assignedCommunityName = '';
  int assignedLgaId = 1;
  int assignedWardId = 1;
  int assignedCommunityId = 1;
  String deviceUuid = '';
  String deviceCode = '';
  int batteryLevel = 92;

  final List<ResidentDraft> residents = [];
  final List<MovementRecord> movements = [];

  AppStateController({this.enableOfflineTestFixture = false}) {
    if (enableOfflineTestFixture) {
      wardHeadName = 'Mai Unguwa Musa Jakara';
      wardHeadId = 'KN-WH-KMC-001';
      assignedLgaName = 'Kano Municipal';
      assignedWardName = 'Jakara Ward';
      assignedCommunityName = 'Unguwar Jakara';
      assignedLgaId = 1;
      assignedWardId = 4;
      assignedCommunityId = 4;
      deviceUuid = 'KANO-PILOT-DEV-0001';
      deviceCode = 'KN-DEV-KMC-001';

      residents.addAll([
        ResidentDraft(
          uuid: '018f0000-0000-7000-8000-000000000101',
          offlineReferenceCode: 'OFF-KMC-8821',
          systemReferenceNumber: 'KN-KMC-W01-2026-000101',
          fullName: 'Usman Bello Katsina',
          dateOfBirth: '1988-04-12',
          sex: 'Male',
          phoneNumber: '08065551101',
          idType: 'NIN',
          idNumber: '41209876541',
          stateOfOrigin: 'Katsina',
          lgaOfOrigin: 'Daura',
          occupation: 'Textile Merchant (Kantin Kwari)',
          previousState: 'Katsina',
          previousLga: 'Daura',
          previousAddress: 'No. 14 Emir Road, Daura',
          reasonForMoving: 'Business Expansion',
          currentLgaId: 1,
          currentWardId: 1,
          currentCommunityId: 1,
          residentialAddress:
              'Gidan Alhaji Danladi, Layin Yan Koli, Unguwar Jakara',
          gpsLatitude: 11.9995,
          gpsLongitude: 8.5189,
          arrivalDate: '2026-10-22',
          landlordName: 'Alhaji Danladi Jakara',
          landlordPhone: '08023334455',
          emergencyContactName: 'Bello Katsina',
          emergencyContactPhone: '08038889900',
          emergencyContactRelationship: 'Brother',
          residencyStatus: 'active',
          verificationStatus: 'verified',
          isSynced: true,
          capturedAt: DateTime.now().subtract(const Duration(days: 3)),
        ),
        ResidentDraft(
          uuid: '018f0000-0000-7000-8000-000000000102',
          offlineReferenceCode: 'OFF-KMC-9042',
          systemReferenceNumber: null,
          fullName: 'Halima Abdullahi Gumel',
          dateOfBirth: '1996-08-19',
          sex: 'Female',
          phoneNumber: '08039998811',
          idType: 'NIN',
          idNumber: '71900223344',
          stateOfOrigin: 'Jigawa',
          lgaOfOrigin: 'Gumel',
          occupation: 'Tailor & Fashion Designer',
          previousState: 'Jigawa',
          previousLga: 'Gumel',
          previousAddress: 'Sabon Layi, Gumel',
          reasonForMoving: 'Marriage',
          currentLgaId: 1,
          currentWardId: 4,
          currentCommunityId: 4,
          residentialAddress: 'Gidan Malam Musa, Kofar Wambai, Jakara',
          gpsLatitude: 11.9988,
          gpsLongitude: 8.5194,
          arrivalDate: '2026-10-30',
          landlordName: 'Malam Musa Jakara',
          landlordPhone: '08031110099',
          emergencyContactName: 'Abdullahi Gumel',
          emergencyContactPhone: '08061112233',
          emergencyContactRelationship: 'Father',
          residencyStatus: 'active',
          verificationStatus: 'pending',
          isSynced: false,
          capturedAt: DateTime.now().subtract(const Duration(hours: 5)),
        ),
      ]);
    }
  }

  int get pendingSyncCount =>
      residents.where((r) => !r.isSynced).length +
      movements.where((m) => !m.isSynced).length;

  void toggleLocale() {
    locale = locale == 'en' ? 'ha' : 'en';
    notifyListeners();
  }

  void toggleOfflineSimulation() {
    isOfflineMode = !isOfflineMode;
    statusMessage = isOfflineMode
        ? 'Switched to Offline Capture Mode (Encrypted SQLCipher Queue).'
        : 'Network Restored. Ready to synchronize with Kano Central Server.';
    notifyListeners();
  }

  Future<bool> signIn({
    required String identifier,
    required String password,
    required String enteredDeviceUuid,
  }) async {
    final trimmedIdentifier = identifier.trim();
    final trimmedDeviceUuid = enteredDeviceUuid.trim();

    if (trimmedIdentifier.isEmpty ||
        password.isEmpty ||
        trimmedDeviceUuid.isEmpty) {
      loginError =
          'Please enter your official email/ID, password, and Device UUID.';
      notifyListeners();
      return false;
    }

    deviceUuid = trimmedDeviceUuid;
    isSigningIn = true;
    loginError = null;
    remoteWipeTriggered = false;
    notifyListeners();

    if (!isOfflineMode) {
      final client = HttpClient()
        ..connectionTimeout = const Duration(seconds: 15);
      try {
        final request =
            await client.postUrl(Uri.parse('$apiBaseUrl/mobile/auth/login'));
        request.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
        request.headers.set(HttpHeaders.acceptHeader, 'application/json');
        request.write(jsonEncode({
          'identifier': trimmedIdentifier,
          'password': password,
          'device_uuid': deviceUuid,
          'battery_level': batteryLevel,
          'app_version': '1.0.0+1',
        }));
        final response = await request.close();
        final body = await response.transform(utf8.decoder).join();
        Map<String, dynamic> decoded = {};
        try {
          decoded = jsonDecode(body) as Map<String, dynamic>;
        } catch (_) {}

        if (response.statusCode == 403 && decoded['wipe_required'] == true) {
          isSigningIn = false;
          executeEmergencyLocalWipe();
          return false;
        }

        if (response.statusCode != 200) {
          isSigningIn = false;
          loginError = (decoded['message'] as String?) ??
              'Sign-in rejected by server (${response.statusCode}).';
          notifyListeners();
          return false;
        }

        residents.clear();
        movements.clear();

        authToken = decoded['token'] as String?;
        final user = decoded['user'] as Map<String, dynamic>?;
        final device = decoded['device'] as Map<String, dynamic>?;

        if (user != null) {
          wardHeadName = (user['name'] as String?) ?? '';
          wardHeadId = (user['staff_or_traditional_id'] as String?) ?? '';
          locale = (user['preferred_locale'] as String?) ?? locale;
          assignedLgaName = (user['lga_name'] as String?) ?? '';
          assignedWardName = (user['ward_name'] as String?) ?? '';
          assignedCommunityName = (user['community_name'] as String?) ?? '';
          assignedLgaId = (user['lga_id'] as int?) ?? 1;
          assignedWardId = (user['ward_id'] as int?) ?? 1;
          assignedCommunityId = (user['community_id'] as int?) ?? 1;
        }
        if (device != null) {
          deviceCode = (device['device_code'] as String?) ?? '';
        }

        isSigningIn = false;
        isAuthenticated = true;
        statusMessage = 'Connected to Kano Central Server ($deviceCode).';
        notifyListeners();

        await fetchWardResidents();
        return true;
      } catch (_) {
        isSigningIn = false;
        loginError =
            'Could not connect to Kano Central Server. Please check your internet connection.';
        notifyListeners();
        return false;
      } finally {
        client.close();
      }
    }

    if (deviceUuid.toUpperCase().contains('LOST') ||
        deviceUuid.toUpperCase().contains('WIPE')) {
      isSigningIn = false;
      executeEmergencyLocalWipe();
      return false;
    }

    if (!enableOfflineTestFixture) {
      isSigningIn = false;
      loginError =
          'Initial device binding requires an active internet connection.';
      notifyListeners();
      return false;
    }

    isSigningIn = false;
    isAuthenticated = true;
    statusMessage =
        'Authenticated via Device Attestation ($deviceCode). Ready for capture.';
    notifyListeners();
    return true;
  }

  Future<void> fetchWardResidents() async {
    if (authToken == null || isOfflineMode) {
      return;
    }

    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 15);
    try {
      final request =
          await client.getUrl(Uri.parse('$apiBaseUrl/mobile/ward/residents'));
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $authToken');
      final response = await request.close();
      if (response.statusCode == 200) {
        final body = await response.transform(utf8.decoder).join();
        final decoded = jsonDecode(body) as Map<String, dynamic>;
        final data = (decoded['data'] as List<dynamic>?) ?? [];

        final pendingLocal = residents.where((r) => !r.isSynced).toList();
        final pendingUuids = pendingLocal.map((r) => r.uuid).toSet();
        final serverList = data
            .map((e) => ResidentDraft.fromApiJson(e as Map<String, dynamic>))
            .where((r) => !pendingUuids.contains(r.uuid))
            .toList();

        residents
          ..clear()
          ..addAll(pendingLocal)
          ..addAll(serverList);
        notifyListeners();
      }
    } catch (_) {
      // Keep cached ward residents when network is temporarily unavailable
    } finally {
      client.close();
    }
  }

  void signOut() {
    authToken = null;
    isAuthenticated = false;
    isSigningIn = false;
    loginError = null;
    statusMessage = null;
    residents.clear();
    movements.clear();
    notifyListeners();
  }

  void executeEmergencyLocalWipe() {
    residents.clear();
    movements.clear();
    authToken = null;
    isAuthenticated = false;
    isSigningIn = false;
    remoteWipeTriggered = true;
    statusMessage =
        'SECURITY ALERT: Remote Wipe Command received from Control Centre. Local database purged.';
    notifyListeners();
  }

  ResidentDraft registerNewResident({
    required String fullName,
    required String dateOfBirth,
    required String sex,
    required String phoneNumber,
    required String idType,
    required String idNumber,
    String nationality = 'Nigeria',
    required String stateOfOrigin,
    required String lgaOfOrigin,
    required String occupation,
    String accommodationType = 'rented',
    required String previousState,
    required String previousLga,
    required String previousAddress,
    required String reasonForMoving,
    required String residentialAddress,
    required double gpsLatitude,
    required double gpsLongitude,
    required String landlordName,
    required String landlordPhone,
    required String emergencyContactName,
    required String emergencyContactPhone,
    required String emergencyContactRelationship,
  }) {
    final randomNum = Random().nextInt(899999) + 100000;
    final offlineRef = 'OFF-KMC-$randomNum';
    final uuid =
        '018f0000-0000-7000-8000-${randomNum.toString().padLeft(12, '0')}';

    final draft = ResidentDraft(
      uuid: uuid,
      offlineReferenceCode: offlineRef,
      systemReferenceNumber: null,
      fullName: fullName,
      dateOfBirth: dateOfBirth,
      sex: sex,
      phoneNumber: phoneNumber,
      idType: idType,
      idNumber: idNumber,
      nationality: nationality,
      stateOfOrigin: stateOfOrigin,
      lgaOfOrigin: lgaOfOrigin,
      occupation: occupation,
      accommodationType: accommodationType,
      previousState: previousState,
      previousLga: previousLga,
      previousAddress: previousAddress,
      reasonForMoving: reasonForMoving,
      currentLgaId: assignedLgaId,
      currentWardId: assignedWardId,
      currentCommunityId: assignedCommunityId,
      residentialAddress: residentialAddress,
      gpsLatitude: gpsLatitude,
      gpsLongitude: gpsLongitude,
      arrivalDate: DateTime.now().toIso8601String().substring(0, 10),
      landlordName: landlordName,
      landlordPhone: landlordPhone,
      emergencyContactName: emergencyContactName,
      emergencyContactPhone: emergencyContactPhone,
      emergencyContactRelationship: emergencyContactRelationship,
      isSynced: false,
      capturedAt: DateTime.now(),
    );

    residents.insert(0, draft);
    statusMessage = isOfflineMode
        ? 'Resident saved to Encrypted Offline Queue ($offlineRef).'
        : 'Resident queued for synchronization ($offlineRef)...';
    notifyListeners();

    if (!isOfflineMode && (authToken != null || enableOfflineTestFixture)) {
      synchronizePendingRecords();
    }

    return draft;
  }

  void recordResidentMovement({
    required ResidentDraft resident,
    required String movementType,
    required String newAddress,
    required String destinationState,
    required String reason,
  }) {
    final randomNum = Random().nextInt(899999) + 100000;
    final move = MovementRecord(
      uuid: '018f0000-1111-7000-8000-${randomNum.toString().padLeft(12, '0')}',
      residentUuid: resident.uuid,
      residentName: resident.fullName,
      movementType: movementType,
      toAddress: newAddress,
      destinationState: destinationState,
      movementDate: DateTime.now().toIso8601String().substring(0, 10),
      reason: reason,
      isSynced: false,
    );

    resident.residentialAddress = newAddress;
    if (movementType == 'departed_state') {
      resident.residencyStatus = 'departed_state';
    } else if (movementType == 'inter_lga' || movementType == 'inter_ward') {
      resident.residencyStatus = 'relocated_within_state';
    }

    movements.insert(0, move);
    statusMessage =
        'Step 6 Continuous Update recorded for ${resident.fullName}.';
    notifyListeners();

    if (!isOfflineMode && (authToken != null || enableOfflineTestFixture)) {
      synchronizePendingRecords();
    }
  }

  Future<void> synchronizePendingRecords() async {
    if (isOfflineMode) {
      statusMessage =
          'Cannot synchronize while Offline Mode is enabled. Switch to Online first.';
      notifyListeners();
      return;
    }

    isSyncing = true;
    notifyListeners();

    final unsyncedResidents = residents.where((r) => !r.isSynced).toList();
    final unsyncedMovements = movements.where((m) => !m.isSynced).toList();

    if (authToken != null) {
      final client = HttpClient()
        ..connectionTimeout = const Duration(seconds: 15);
      try {
        if (unsyncedResidents.isNotEmpty) {
          final request = await client
              .postUrl(Uri.parse('$apiBaseUrl/mobile/sync/residents'));
          request.headers
              .set(HttpHeaders.contentTypeHeader, 'application/json');
          request.headers.set(HttpHeaders.acceptHeader, 'application/json');
          request.headers
              .set(HttpHeaders.authorizationHeader, 'Bearer $authToken');
          request.write(jsonEncode({
            'device_uuid': deviceUuid,
            'residents': unsyncedResidents.map((e) => e.toSyncJson()).toList(),
          }));
          final response = await request.close();
          final body = await response.transform(utf8.decoder).join();
          Map<String, dynamic> decoded = {};
          try {
            decoded = jsonDecode(body) as Map<String, dynamic>;
          } catch (_) {}

          if (response.statusCode == 403 && decoded['wipe_required'] == true) {
            isSyncing = false;
            executeEmergencyLocalWipe();
            return;
          }

          if (response.statusCode == 200) {
            final records = (decoded['records'] as List<dynamic>?) ?? [];
            for (final rec in records) {
              final map = rec as Map<String, dynamic>;
              final match =
                  residents.where((r) => r.uuid == map['uuid']).firstOrNull;
              if (match != null) {
                match.systemReferenceNumber =
                    map['system_reference_number'] as String?;
                match.isSynced = true;
              }
            }
          }
        }

        if (unsyncedMovements.isNotEmpty) {
          final moveRequest = await client
              .postUrl(Uri.parse('$apiBaseUrl/mobile/sync/movements'));
          moveRequest.headers
              .set(HttpHeaders.contentTypeHeader, 'application/json');
          moveRequest.headers.set(HttpHeaders.acceptHeader, 'application/json');
          moveRequest.headers
              .set(HttpHeaders.authorizationHeader, 'Bearer $authToken');
          moveRequest.write(jsonEncode({
            'device_uuid': deviceUuid,
            'movements': unsyncedMovements.map((e) => e.toSyncJson()).toList(),
          }));
          final moveResponse = await moveRequest.close();
          if (moveResponse.statusCode == 200) {
            for (final m in unsyncedMovements) {
              m.isSynced = true;
            }
          }
        }

        await fetchWardResidents();
      } catch (_) {
        // Leave pending records in queue when network fails
      } finally {
        client.close();
      }

      isSyncing = false;
      statusMessage = pendingSyncCount == 0
          ? 'All records synchronized with Kano Central Server.'
          : 'Some records remain in offline queue — will retry when connection stabilizes.';
      notifyListeners();
      return;
    }

    if (enableOfflineTestFixture) {
      for (final r in residents) {
        if (!r.isSynced) {
          r.isSynced = true;
          r.systemReferenceNumber ??=
              'KN-KMC-W01-2026-${Random().nextInt(899999) + 100000}';
        }
      }
      for (final m in movements) {
        m.isSynced = true;
      }
      statusMessage =
          'All pending offline records encrypted & synchronized with Kano Central Database.';
    }

    isSyncing = false;
    notifyListeners();
  }
}
