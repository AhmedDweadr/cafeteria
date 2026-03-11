import 'dart:convert';

import 'package:cafe/Methods/StaffItem.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Staff extends ChangeNotifier {
  List<StaffItem> StaffItems = [];

  Future<void> fetchStaff() async {
    final url = Uri.parse("http://10.0.2.2/CafeAPI/DisplayStaff.php");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["status"] == "success") {
        StaffItems =
            (data["data"] as List).map((item) => StaffItem.fromJson(item)).toList();
      }
    }

    

    notifyListeners();
  }

  

  Future<void> addStaffItemToDB(StaffItem item) async {
    final url = Uri.parse("http://10.0.2.2/CafeAPI/AddStaff.php");
    final response = await http.post(
      url,
      body: item.toJson(), // 👈 هنا بنبعت الـ Object كـ JSON
    );

     if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["status"] == "success") {

         await fetchStaff();
       
      }
    }
    notifyListeners();
  }
  


Future<void> DeleteStafftemFromDB(int id) async {
    final url = Uri.parse("http://10.0.2.2/CafeAPI/DeleteStaff.php");
    final response = await http.post(
      url,
      body: {"id":id.toString()},
    );

     if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["status"] == "success") {
        await fetchStaff();
      }
    }
    notifyListeners();
  }

    
  }

