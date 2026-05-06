import 'package:flutter_bloc_deep_dive/data/models/user_model.dart';

abstract class AuthService {
  LoggedInUser? get user;

  Future<bool> checkAndInitUser();
  Future<void> setUser(LoggedInUser user);
  Future<void> clear();
}
