import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/cycle_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  // =========================================================
  // USER PROFILE
  // =========================================================

  Future<void> createUserProfile({
    required String uid,
    required String name,
    required String email,
    required int age,
    required String gender,
    String? partnerType,
  }) async {
    await _firestore
        .collection('users')
        .doc(uid)
        .set(
      {
        'name': name,
        'email': email,
        'age': age,
        'gender': gender,
        'partnerType': partnerType,
        'profileCompleted': true,
        'createdAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
  }

  Future<DocumentSnapshot<Map<String, dynamic>>>
  getUserProfile(
      String uid,
      ) async {
    return await _firestore
        .collection('users')
        .doc(uid)
        .get();
  }

  // =========================================================
  // SAVE CYCLE
  // =========================================================

  Future<void> saveCycle({
    required String uid,
    required CycleModel cycle,
  }) async {
    // If cycle.id is empty, create a new document.
    if (cycle.id.isEmpty) {
      await _firestore
          .collection('users')
          .doc(uid)
          .collection('cycles')
          .add({
        ...cycle.toMap(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      return;
    }

    // If cycle.id exists, use that document ID.
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('cycles')
        .doc(cycle.id)
        .set(
      {
        ...cycle.toMap(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
  }

  // =========================================================
  // GET CYCLES
  // =========================================================

  Stream<List<CycleModel>> getCycles(
      String uid,
      ) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('cycles')
        .orderBy(
      'startDate',
      descending: true,
    )
        .snapshots()
        .map(
          (snapshot) {
        return snapshot.docs.map(
              (doc) {
            return CycleModel.fromMap(
              doc.data(),
              doc.id,
            );
          },
        ).toList();
      },
    );
  }

  // =========================================================
  // GET SINGLE CYCLE
  // =========================================================

  Future<CycleModel?> getCycle({
    required String uid,
    required String cycleId,
  }) async {
    final document = await _firestore
        .collection('users')
        .doc(uid)
        .collection('cycles')
        .doc(cycleId)
        .get();

    if (!document.exists) {
      return null;
    }

    final data = document.data();

    if (data == null) {
      return null;
    }

    return CycleModel.fromMap(
      data,
      document.id,
    );
  }

  // =========================================================
  // UPDATE CYCLE
  // =========================================================

  Future<void> updateCycle({
    required String uid,
    required CycleModel cycle,
  }) async {
    if (cycle.id.isEmpty) {
      throw Exception(
        'Cannot update a cycle without an ID.',
      );
    }

    await _firestore
        .collection('users')
        .doc(uid)
        .collection('cycles')
        .doc(cycle.id)
        .update({
      ...cycle.toMap(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // =========================================================
  // DELETE CYCLE
  // =========================================================

  Future<void> deleteCycle({
    required String uid,
    required String cycleId,
  }) async {
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('cycles')
        .doc(cycleId)
        .delete();
  }

  // =========================================================
  // DELETE ALL CYCLES
  // =========================================================

  Future<void> deleteAllCycles(
      String uid,
      ) async {
    final snapshot = await _firestore
        .collection('users')
        .doc(uid)
        .collection('cycles')
        .get();

    final batch = _firestore.batch();

    for (final document in snapshot.docs) {
      batch.delete(document.reference);
    }

    await batch.commit();
  }
}