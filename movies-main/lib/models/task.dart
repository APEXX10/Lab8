// Task Model สำหรับเก็บข้อมูลแต่ละ Task (Movie)
class Task {
  final String id;
  String title; // ชื่อหนัง
  String description; // รายละเอียดหนัง
  String? imageUrl; // URL รูปโปสเตอร์
  bool isCompleted;
  final DateTime createdAt;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.imageUrl,
    this.isCompleted = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Factory constructor สำหรับสร้าง Task ใหม่พร้อม ID อัตโนมัติ
  factory Task.create({
    required String title,
    String description = '',
    String? imageUrl,
  }) {
    return Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      imageUrl: imageUrl,
    );
  }

  // สร้าง copy ของ Task พร้อมแก้ไขบางค่า
  Task copyWith({
    String? title,
    String? description,
    String? imageUrl,
    bool? isCompleted,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt,
    );
  }

  @override
  String toString() {
    return 'Task(id: $id, title: $title, imageUrl: $imageUrl)';
  }
}
