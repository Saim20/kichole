import 'package:flutter/material.dart';
import 'package:kichole/services/database_services.dart';

class AuthProvider with ChangeNotifier {
  DatabaseServices db = DatabaseServices();

  AuthProvider({required DatabaseServices databaseServices});
}
