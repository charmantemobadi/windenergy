import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:windenergy/features/data/services/db_service.dart';
import 'package:windenergy/features/data/services/firebase/models/pairing_code_firebase_model.dart';
import 'package:windenergy/features/data/services/firebase/models/profile_firebase_model.dart';
import 'package:windenergy/features/data/services/firebase/models/turbine_firebase_model.dart';

import 'package:windenergy/features/domain/entities/pairing_code.dart';
import 'package:windenergy/features/domain/entities/position.dart';
import 'package:windenergy/features/domain/entities/profile.dart';
import 'package:windenergy/features/domain/entities/turbine.dart';

import 'package:windenergy/utils/exceptions.dart';
import 'package:windenergy/utils/result.dart';

class FirebaseService extends DbService {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;

  FirebaseService({
    required this.firebaseAuth,
    required this.firestore,
  });
}