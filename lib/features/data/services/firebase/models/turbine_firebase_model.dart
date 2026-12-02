import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:windenergy/features/data/services/firebase/models/position_firebase_model.dart';
import 'package:windenergy/features/domain/entities/turbine.dart';

class TurbineFirebaseModel extends Turbine {
  const TurbineFirebaseModel({
    super.id,
    super.customName,
    super.position,
    super.serialNumber,
    super.createdAt,
    super.status,
  });
  factory TurbineFirebaseModel.fromMap({
    required Map<String, dynamic> map,
  }) {
    return TurbineFirebaseModel(
      id: map["turbine_id"] as int,
      customName: map["custom_name"] as String,
      position: PositionFirebaseModel.fromMap(map: map),
      serialNumber: map["serial_number"] as String,
      createdAt: (map["created_at"] as Timestamp).toDate(),
      status: map["status"] == "active"
          ? TurbineStatus.active
          : TurbineStatus.inactive,
    );
  }
}