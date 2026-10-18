import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  Future<void> saveProfile({
    required int age,
    required String gender,
    String? partnerType,
  }) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception(
        'No authenticated user found.',
      );
    }

    // debugPrint('USER UID: ${user.uid}');
    // debugPrint('Starting Firestore write...');

    try {
      await _firestore
          .collection('users')
          .doc(user.uid)
          .set({
        'email': user.email,
        'age': age,
        'gender': gender,
        'partnerType': partnerType,
        'profileCompleted': true,
        'createdAt':
        FieldValue.serverTimestamp(),
      }).timeout(
        const Duration(seconds: 15),
      );

      // debugPrint('Firestore write successful!');
    } on FirebaseException catch (e) {
      // debugPrint('FIREBASE ERROR: ${e.code}');
      // debugPrint('FIREBASE MESSAGE: ${e.message}');

      throw Exception(
        'Firestore error: ${e.code}\n'
            '${e.message}',
      );
    } catch (e) {
      // debugPrint('GENERAL ERROR: $e');

      throw Exception(
        'Could not save profile: $e',
      );
    }
  }

  Future<bool> isProfileCompleted() async {
    final user = _auth.currentUser;

    if (user == null) {
      return false;
    }

    try {
      final document = await _firestore
          .collection('users')
          .doc(user.uid)
          .get()
          .timeout(
        const Duration(seconds: 10),
      );

      if (!document.exists) {
        return false;
      }

      final data = document.data();

      return data?['profileCompleted'] == true;
    } catch (e) {
      // debugPrint('Profile check error: $e');

      return false;
    }
  }

  Future<DocumentSnapshot<Map<String, dynamic>>>
  getProfile() async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception(
        'User is not logged in.',
      );
    }

    return await _firestore
        .collection('users')
        .doc(user.uid)
        .get()
        .timeout(
      const Duration(seconds: 10),
    );
  }
}