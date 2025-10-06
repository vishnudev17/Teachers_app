import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../utils/constants.dart';
import '../model/user.dart';

class AuthLocalUserRepo {
  Future<User?> getUser() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? string = sharedPreferences.getString(SharedPreferenceKey.USER);
    if (string != null) {
      return User.fromLocalStorage(jsonDecode(string));
    }

    return null;
  }

  Future<void> saveUserInfo(User user) async {
    SharedPreferences sharedPreference = await SharedPreferences.getInstance();
    await sharedPreference.setString(
        SharedPreferenceKey.USER, jsonEncode(user.toJson()));
  }

  Future<void> clearData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.clear();
  }
}
