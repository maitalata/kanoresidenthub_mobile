class ResidentDraft {
  final String uuid;
  final String offlineReferenceCode;
  String? systemReferenceNumber;
  final String fullName;
  final String dateOfBirth;
  final String sex;
  final String phoneNumber;
  final String idType;
  final String idNumber;
  final String nationality;
  final String stateOfOrigin;
  final String lgaOfOrigin;
  final String occupation;
  final String accommodationType;
  final String previousState;
  final String previousLga;
  final String previousAddress;
  final String reasonForMoving;
  final int currentLgaId;
  final int currentWardId;
  final int currentCommunityId;
  String residentialAddress;
  final double gpsLatitude;
  final double gpsLongitude;
  final String arrivalDate;
  final String landlordName;
  final String landlordPhone;
  final String emergencyContactName;
  final String emergencyContactPhone;
  final String emergencyContactRelationship;
  String residencyStatus;
  String verificationStatus;
  bool isSynced;
  final DateTime capturedAt;

  ResidentDraft({
    required this.uuid,
    required this.offlineReferenceCode,
    this.systemReferenceNumber,
    required this.fullName,
    required this.dateOfBirth,
    required this.sex,
    required this.phoneNumber,
    required this.idType,
    required this.idNumber,
    this.nationality = 'Nigeria',
    required this.stateOfOrigin,
    required this.lgaOfOrigin,
    required this.occupation,
    this.accommodationType = 'rented',
    required this.previousState,
    required this.previousLga,
    required this.previousAddress,
    required this.reasonForMoving,
    required this.currentLgaId,
    required this.currentWardId,
    required this.currentCommunityId,
    required this.residentialAddress,
    required this.gpsLatitude,
    required this.gpsLongitude,
    required this.arrivalDate,
    required this.landlordName,
    required this.landlordPhone,
    required this.emergencyContactName,
    required this.emergencyContactPhone,
    required this.emergencyContactRelationship,
    this.residencyStatus = 'active',
    this.verificationStatus = 'pending',
    this.isSynced = false,
    required this.capturedAt,
  });

  factory ResidentDraft.fromApiJson(Map<String, dynamic> json) {
    final capturedRaw = json['captured_at'] as String?;
    return ResidentDraft(
      uuid: (json['uuid'] as String?) ?? '',
      offlineReferenceCode: (json['offline_reference_code'] as String?) ??
          (json['system_reference_number'] as String?) ??
          '',
      systemReferenceNumber: json['system_reference_number'] as String?,
      fullName: (json['full_name'] as String?) ?? '',
      dateOfBirth: (json['date_of_birth'] as String?) ?? '',
      sex: (json['sex'] as String?) ?? 'Male',
      phoneNumber: (json['phone_number'] as String?) ?? '',
      idType: (json['id_type'] as String?) ?? 'NIN',
      idNumber: (json['id_number_masked'] as String?) ?? '',
      nationality: (json['nationality'] as String?) ?? 'Nigeria',
      stateOfOrigin: (json['state_of_origin'] as String?) ?? '',
      lgaOfOrigin: (json['lga_of_origin'] as String?) ?? '',
      occupation: (json['occupation'] as String?) ?? '',
      accommodationType: (json['accommodation_type'] as String?) ?? 'rented',
      previousState: (json['previous_state'] as String?) ?? '',
      previousLga: (json['previous_lga'] as String?) ?? '',
      previousAddress: (json['previous_address'] as String?) ?? '',
      reasonForMoving: (json['reason_for_moving'] as String?) ?? '',
      currentLgaId: (json['current_lga_id'] as int?) ?? 1,
      currentWardId: (json['current_ward_id'] as int?) ?? 1,
      currentCommunityId: (json['current_community_id'] as int?) ?? 1,
      residentialAddress: (json['residential_address'] as String?) ?? '',
      gpsLatitude: double.tryParse('${json['gps_latitude'] ?? ''}') ?? 11.9994,
      gpsLongitude: double.tryParse('${json['gps_longitude'] ?? ''}') ?? 8.5188,
      arrivalDate: (json['arrival_date'] as String?) ?? '',
      landlordName: (json['landlord_name'] as String?) ?? '',
      landlordPhone: (json['landlord_phone'] as String?) ?? '',
      emergencyContactName: (json['emergency_contact_name'] as String?) ?? '',
      emergencyContactPhone: (json['emergency_contact_phone'] as String?) ?? '',
      emergencyContactRelationship:
          (json['emergency_contact_relationship'] as String?) ?? '',
      residencyStatus: (json['residency_status'] as String?) ?? 'active',
      verificationStatus: (json['verification_status'] as String?) ?? 'pending',
      isSynced: true,
      capturedAt: capturedRaw != null
          ? (DateTime.tryParse(capturedRaw) ?? DateTime.now())
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toSyncJson() {
    return {
      'uuid': uuid,
      'offline_reference_code': offlineReferenceCode,
      'full_name': fullName,
      'date_of_birth': dateOfBirth,
      'sex': sex,
      'phone_number': phoneNumber,
      'id_type': idType,
      'id_number': idNumber,
      'nationality': nationality,
      'state_of_origin': stateOfOrigin,
      'lga_of_origin': lgaOfOrigin,
      'occupation': occupation,
      'accommodation_type': accommodationType,
      'previous_state': previousState,
      'previous_lga': previousLga,
      'previous_address': previousAddress,
      'reason_for_moving': reasonForMoving,
      'current_lga_id': currentLgaId,
      'current_ward_id': currentWardId,
      'current_community_id': currentCommunityId,
      'residential_address': residentialAddress,
      'gps_latitude': gpsLatitude,
      'gps_longitude': gpsLongitude,
      'arrival_date': arrivalDate,
      'landlord_name': landlordName,
      'landlord_phone': landlordPhone,
      'emergency_contact_name': emergencyContactName,
      'emergency_contact_phone': emergencyContactPhone,
      'emergency_contact_relationship': emergencyContactRelationship,
      'captured_at': capturedAt.toIso8601String(),
    };
  }
}

class MovementRecord {
  final String uuid;
  final String residentUuid;
  final String residentName;
  final String movementType;
  final String toAddress;
  final String destinationState;
  final String movementDate;
  final String reason;
  bool isSynced;

  MovementRecord({
    required this.uuid,
    required this.residentUuid,
    required this.residentName,
    required this.movementType,
    required this.toAddress,
    required this.destinationState,
    required this.movementDate,
    required this.reason,
    this.isSynced = false,
  });

  Map<String, dynamic> toSyncJson() {
    return {
      'uuid': uuid,
      'resident_uuid': residentUuid,
      'movement_type': movementType,
      'to_address': toAddress,
      'destination_state': destinationState,
      'movement_date': movementDate,
      'reason': reason,
    };
  }
}

