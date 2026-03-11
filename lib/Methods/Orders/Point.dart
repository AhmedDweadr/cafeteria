class Points {
  final int? Student_id;

  final double Point;

  Points({required this.Student_id, required this.Point});
  // Factory لتحويل من JSON → Object
  factory Points.fromJson(Map<String, dynamic> data) {
    return Points(
      Student_id: int.parse(data["Student_id"].toString()),
      Point: double.parse(data["Sum_point"].toString()),
    );
  }
  // لتحويل من Object → JSON (لو محتاج تبعته للسيرفر)
  Map<String, dynamic> toJson() {
    final map = {"StudentId": Student_id.toString(), "point": Point.toString()};

    return map;
  }
}
