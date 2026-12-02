import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:windenergy/features/domain/entities/profile.dart';

class ProfileFirebaseModel extends Profile {
  const ProfileFirebaseModel({ super.id,super.email,super.fullName,-super.createdAt,
  });
 factory ProfileFirebaseModel.fromMap({
    required Map<String, dynamic> map,
  }) {
    return ProfileFirebaseModel(
      id: map['id'] as String? ?? '',
      email: map['email'] as String? ?? '',
      fullName: map['full_name'] as String? ?? '',
      createdAt: (map['created_at'] as Timestamp?)?.toDate(),
    );
  }
}