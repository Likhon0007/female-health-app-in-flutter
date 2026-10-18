import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/cycle_model.dart';

class CycleService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  // ============================================================
  // GET CURRENT USER
  // ============================================================

  User? get currentUser {
    return _auth.currentUser;
  }

  // ============================================================
  // SAVE NEW CYCLE
  // ============================================================

  Future<void> saveCycle(
      CycleModel cycle,
      ) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception(
        'User is not logged in.',
      );
    }

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('cycles')
        .add({
      'startDate': Timestamp.fromDate(
        cycle.startDate,
      ),
      'endDate': Timestamp.fromDate(
        cycle.endDate,
      ),
      'cycleLength': cycle.cycleLength,
      'periodLength': cycle.periodLength,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // ============================================================
  // GET ALL CYCLES
  // ============================================================

  Stream<List<CycleModel>> getCycles() {
    final user = _auth.currentUser;

    if (user == null) {
      return Stream.value([]);
    }

    return _firestore
        .collection('users')
        .doc(user.uid)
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

  // ============================================================
  // GET SINGLE CYCLE
  // ============================================================

  Future<CycleModel?> getCycle(
      String cycleId,
      ) async {
    final user = _auth.currentUser;

    if (user == null) {
      return null;
    }

    final document = await _firestore
        .collection('users')
        .doc(user.uid)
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

  // ============================================================
  // UPDATE CYCLE
  // ============================================================

  Future<void> updateCycle(
      CycleModel cycle,
      ) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception(
        'User is not logged in.',
      );
    }

    if (cycle.id.isEmpty) {
      throw Exception(
        'Cycle ID is required to update a cycle.',
      );
    }

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('cycles')
        .doc(cycle.id)
        .update({
      'startDate': Timestamp.fromDate(
        cycle.startDate,
      ),
      'endDate': Timestamp.fromDate(
        cycle.endDate,
      ),
      'cycleLength': cycle.cycleLength,
      'periodLength': cycle.periodLength,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // ============================================================
  // DELETE ONE CYCLE
  // ============================================================

  Future<void> deleteCycle(
      String cycleId,
      ) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception(
        'User is not logged in.',
      );
    }

    if (cycleId.isEmpty) {
      throw Exception(
        'Cycle ID is required.',
      );
    }

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('cycles')
        .doc(cycleId)
        .delete();
  }

  // ============================================================
  // DELETE ALL CYCLES
  // ============================================================

  Future<void> deleteAllCycles() async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception(
        'User is not logged in.',
      );
    }

    final collectionRef = _firestore
        .collection('users')
        .doc(user.uid)
        .collection('cycles');

    final snapshot =
    await collectionRef.get();

    if (snapshot.docs.isEmpty) {
      return;
    }

    final batch = _firestore.batch();

    for (final document in snapshot.docs) {
      batch.delete(
        document.reference,
      );
    }

    await batch.commit();
  }

  // ============================================================
  // DELETE CURRENT MONTH ONLY
  // ============================================================

  Future<void> deleteCyclesForMonth(
      DateTime month,
      ) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception(
        'User is not logged in.',
      );
    }

    // First day of selected month.
    final monthStart = DateTime(
      month.year,
      month.month,
      1,
    );

    // First day of next month.
    final nextMonthStart = DateTime(
      month.year,
      month.month + 1,
      1,
    );

    final collectionRef = _firestore
        .collection('users')
        .doc(user.uid)
        .collection('cycles');

    final snapshot = await collectionRef
        .where(
      'startDate',
      isGreaterThanOrEqualTo:
      Timestamp.fromDate(
        monthStart,
      ),
    )
        .where(
      'startDate',
      isLessThan:
      Timestamp.fromDate(
        nextMonthStart,
      ),
    )
        .get();

    if (snapshot.docs.isEmpty) {
      return;
    }

    final batch = _firestore.batch();

    for (final document in snapshot.docs) {
      batch.delete(
        document.reference,
      );
    }

    await batch.commit();
  }

  // ============================================================
  // RESET ALL CYCLE DATA
  // ============================================================

  Future<void> resetCycleData() async {
    await deleteAllCycles();
  }

  // ============================================================
  // CHECK WHETHER USER HAS CYCLE DATA
  // ============================================================

  Future<bool> hasCycleData() async {
    final user = _auth.currentUser;

    if (user == null) {
      return false;
    }

    final snapshot = await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('cycles')
        .limit(1)
        .get();

    return snapshot.docs.isNotEmpty;
  }
}