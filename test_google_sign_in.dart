import 'package:google_sign_in/google_sign_in.dart';

void main() async {
  // In google_sign_in 7.0.0 and above, you must use .instance and .authenticate()
  final g = GoogleSignIn.instance;
  await g.initialize();
  await g.authenticate();
}