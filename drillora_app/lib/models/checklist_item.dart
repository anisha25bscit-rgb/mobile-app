class ChecklistItem {
  final String id;
  final String topicId;
  final String label;
  final bool isDone;

  const ChecklistItem({
    required this.id,
    required this.topicId,
    required this.label,
    this.isDone = false,
  });

  ChecklistItem copyWith({
    String? id,
    String? topicId,
    String? label,
    bool? isDone,
  }) {
    return ChecklistItem(
      id: id ?? this.id,
      topicId: topicId ?? this.topicId,
      label: label ?? this.label,
      isDone: isDone ?? this.isDone,
    );
  }

  factory ChecklistItem.fromJson(Map<String, dynamic> json) {
    return ChecklistItem(
      id: json['id'] as String,
      topicId: json['topicId'] as String,
      label: json['label'] as String,
      isDone: json['isDone'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'topicId': topicId,
      'label': label,
      'isDone': isDone,
    };
  }
}
