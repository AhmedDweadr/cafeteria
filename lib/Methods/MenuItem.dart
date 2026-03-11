class MenuItem {
  final int? id;
  final String name;
  final String description;
  final double price;
  final String? category;
  final int? quantity;
  final int? Cid;
  MenuItem({
    this.id,
    required this.name,
    required this.description,
    required this.price,
    this.category,
    this.Cid,
    this.quantity,
  });
  
  // Factory لتحويل من JSON → Object
  factory MenuItem.fromJson(Map<String, dynamic> data) {
    int cid = int.parse(data["Cid"].toString());
    String category;
    if (cid == 1) {
      category = "main";
    } else if (cid == 2) {
      category = "snack";
    } else if (cid == 3) {
      category = "drink";
    } else {
      category = "Unknown";
    }
    return MenuItem(
      id: int.parse(data["Mid"].toString()),
      name: data["name"],
      description: data["description"],
      price: double.parse(data["price"].toString()),
      Cid: cid,
      category: category,
    );
  }

  factory MenuItem.orderfromJson(Map<String, dynamic> data) {
    return MenuItem(
      id: int.tryParse(data["Mid"].toString()) ?? 0,
      name: data["name"] ?? "",
      description: data["description"] ?? "",
      price: double.tryParse(data["price"].toString()) ?? 0.0,
      quantity: int.tryParse(data["quantity"].toString()) ?? 0,
      Cid: int.tryParse(data["cid"].toString()) ?? 0,
    );
  }

  // لتحويل من Object → JSON (لو محتاج تبعته للسيرفر)
  Map<String, String?> toJson() {
    final map = {
      "name": name,
      "description": description,
      "price": price.toString(),
      "category": category,
    };
    if (id != null) {
      map["id"] = id.toString();
    }
    return map;
  }
}
