import 'dart:convert';
import 'package:goethe_teachers_mobile_app/utils/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/token.dart';

class AuthLocalTokenRepo {
  Future<void> saveTokens(Token token) async {
    SharedPreferences sharedPreference = await SharedPreferences.getInstance();
    await sharedPreference.setString(
        SharedPreferenceKey.TOKEN, jsonEncode(token.toJson()));
  }

  Future<Token?> getToken() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? string = sharedPreferences.getString(SharedPreferenceKey.TOKEN);
    if (string != null) {
      return Token.fromLocalStorage(jsonDecode(string));
    }
    return null;
  }
}
