class Task {
  final int? id;
  final String title;
  final String? description;
  final bool isCompleted;
  final DateTime createdAt;
  final String priority; // 'low' | 'medium' | 'high'

  const Task({
    this.id,
    required this.title,
    this.description,
    this.isCompleted = false,
    required this.createdAt,
    this.priority = 'medium',
  });

  Task copyWith({
    int? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? createdAt,
    String? priority,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      priority: priority ?? this.priority,
    );
  }

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'title': title,
        'description': description ?? '',
        'isCompleted': isCompleted ? 1 : 0,
        'createdAt': createdAt.toIso8601String(),
        'priority': priority,
      };

  factory Task.fromMap(Map<String, dynamic> map) => Task(
        id: map['id'] as int?,
        title: map['title'] as String,
        description: (map['description'] as String).isEmpty
            ? null
            : map['description'] as String,
        isCompleted: (map['isCompleted'] as int) == 1,
        createdAt: DateTime.parse(map['createdAt'] as String),
        priority: map['priority'] as String? ?? 'medium',
      );

  // Mapping depuis l'API JSONPlaceholder (/todos)
  factory Task.fromJson(Map<String, dynamic> json) => Task(
        id: json['id'] as int?,
        title: json['title'] as String,
        description: null,
        isCompleted: json['completed'] as bool? ?? false,
        createdAt: DateTime.now(),
        priority: 'medium',
      );
}
