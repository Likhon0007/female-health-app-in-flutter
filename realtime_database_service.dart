import 'package:firebase_database/firebase_database.dart';

class RealtimeDatabaseService {
  static const String databaseUrl =
      'https://period-tracker-46138-default-rtdb.asia-southeast1.firebasedatabase.app/';

  final FirebaseDatabase _db = FirebaseDatabase.instanceFor(
    app: FirebaseDatabase.instance.app,
    databaseURL: databaseUrl,
  );

  FirebaseDatabase get db => _db;

  DatabaseReference ref([String? path]) {
    return _db.ref(path);
  }
}
