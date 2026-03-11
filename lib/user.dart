import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';

class AuthService extends ChangeNotifier {
  



  Future<Map<String, dynamic>> login(String email, String password) async {
    var response = await post(
      Uri.parse("http://10.0.2.2/CafeAPI/Login.php"),
      body: {"email": email, "password": password},
    );

    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
  ) async {
    var response = await post(
      Uri.parse("http://10.0.2.2/CafeAPI/Register.php"),
      body: {"username": name, "email": email, "password": password},
    );

    return jsonDecode(response.body);
  }
}
