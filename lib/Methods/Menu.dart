import 'dart:convert';

import 'package:cafe/Methods/MenuItem.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class Menu extends ChangeNotifier {
  List<MenuItem> menuItems = [];

  Future<void> fetchMenu() async {
    final url = Uri.parse("http://10.0.2.2/CafeAPI/DisplayMenu.php");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["status"] == "success") {
        // تحويل الـ List من JSON → Item
        menuItems =
            (data["data"] as List).map((item) => MenuItem.fromJson(item)).toList();
      }
    }
    notifyListeners();
  }

  Future<void> addMenuItemToDB(MenuItem item) async {
    final url = Uri.parse("http://10.0.2.2/CafeAPI/AddToMenu.php");

    final response = await http.post(
      url,
      body: item.toJson(), // 👈 هنا بنبعت الـ Object كـ JSON
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["status"] == "success") {
        await fetchMenu();
      }
    }

    notifyListeners();
  }

  Future<void> EditMenuItemToDB(MenuItem item) async {
    final url = Uri.parse("http://10.0.2.2/CafeAPI/EditMenu.php");
    final response = await http.post(url, body: item.toJson());

    print("Response: ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["status"] == "success") {
        await fetchMenu();
      }
    }
    notifyListeners();
  }

  Future<void> DeleteMenuItemFromDB(int id) async {
    final url = Uri.parse("http://10.0.2.2/CafeAPI/DeleteMenu.php");
    final response = await http.post(url, body: {"id": id.toString()});

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["status"] == "success") {
        await fetchMenu();
      }
    }
    notifyListeners();
  }
}
