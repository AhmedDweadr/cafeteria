import 'package:flutter/material.dart';

class Studentitem extends ChangeNotifier {
  final int? id;

   String? name;

  //foreign key from Order
  final String? email;

  

  Studentitem({this.id, this.name, this.email});
  // Factory لتحويل من JSON → Object
  factory Studentitem.fromJson(Map<String, dynamic> data) {
    return Studentitem(
      id: int.parse(data["Sid"].toString()),
      name:data["name"],
      email: data["email"]
    );
  }
  // لتحويل من Object → JSON (لو محتاج تبعته للسيرفر)
  Map<String, String?> toJson() {
    final map = {
      "name":name,
      "email":email,
          };
    
    return map;
  }

}

