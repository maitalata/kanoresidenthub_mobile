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
  final String stateOfOrigin;
  final String lgaOfOrigin;
  final String occupation;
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
    required this.stateOfOrigin,
    required this.lgaOfOrigin,
    required this.occupation,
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
      'state_of_origin': stateOfOrigin,
      'lga_of_origin': lgaOfOrigin,
      'occupation': occupation,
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

