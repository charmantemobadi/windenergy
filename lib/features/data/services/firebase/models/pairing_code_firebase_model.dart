import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:windenergy/features/domain/entities/pairing_code.dart';

class PairingCodeFirebaseModel extends PairingCode {
  const PairingCodeFirebaseModel({
    super.turbineId,
    super.codeHash,
    super.createdAt,
    super.expiresAt,
    super.status,
    super.validatedAt,
  });
factory PairingCodeFirebaseModel.fromMap({
    required Map<String, dynamic> map,
  }) {
    return PairingCodeFirebaseModel(
      turbineId: map['turbine_id'] as int,
      codeHash: map['code_hash'] as String,
      createdAt: (map['created_at'] as Timestamp?)?.toDate(),
      expiresAt: (map['expires_at'] as Timestamp?)?.toDate(),
      status: map['status'] == 'valid'
          ? PairingStatus.valid
          : PairingStatus.invalid,
      validatedAt: (map['validated_at'] as Timestamp?)?.toDate(),
    );
  }
}