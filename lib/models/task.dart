class Task {
  final int id;
  final String title;
  final String description;
  final DateTime createdAt;
  final bool isCompleted;
  final String imageUrl;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.isCompleted,
    required this.imageUrl,
  });

  Task copyWith({
    int? id,
    String? title,
    String? description,
    DateTime? createdAt,
    bool? isCompleted,
    String? imageUrl,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      isCompleted: isCompleted ?? this.isCompleted,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
