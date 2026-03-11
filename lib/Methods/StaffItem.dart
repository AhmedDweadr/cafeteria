class StaffItem {
  final int? id;
  final String name;
  final String email;
  final String role;

  StaffItem({
    this.id,
    required this.name,
    required this.email,
    required this.role,
  });
  // Factory لتحويل من JSON → Object
  factory StaffItem.fromJson(Map<String, dynamic> data) {
    return StaffItem(
      id: int.parse(data["staff_id"].toString()),
      name: data["name"],

      email: data["email"],
      role: data["role"],
    );
  }
  // لتحويل من Object → JSON (لو محتاج تبعته للسيرفر)
  Map<String, String> toJson() {
    final map = {"name": name, "email": email, "role": role};
    if (id != null) {
      map["Staff_id"] = id.toString();
    }
    return map;
  }
}
