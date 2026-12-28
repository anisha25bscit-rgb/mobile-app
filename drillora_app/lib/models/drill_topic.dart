class DrillTopic {
  final String id;
  final String title;
  final String phase; // e.g., Before, During, After
  final String category;
  final String summary;
  final String explanation;
  final List<String> examples;
  final List<String> checklistSteps;
  final List<String> keyPoints;

  const DrillTopic({
    required this.id,
    required this.title,
    required this.phase,
    required this.category,
    required this.summary,
    required this.explanation,
    required this.examples,
    required this.checklistSteps,
    required this.keyPoints,
  });

  factory DrillTopic.fromJson(Map<String, dynamic> json) {
    return DrillTopic(
      id: json['id'] as String,
      title: json['title'] as String,
      phase: json['phase'] as String,
      category: json['category'] as String,
      summary: json['summary'] as String,
      explanation: json['explanation'] as String,
      examples: List<String>.from(json['examples'] as List),
      checklistSteps: List<String>.from(json['checklistSteps'] as List),
      keyPoints: List<String>.from(json['keyPoints'] as List),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'phase': phase,
      'category': category,
      'summary': summary,
      'explanation': explanation,
      'examples': examples,
      'checklistSteps': checklistSteps,
      'keyPoints': keyPoints,
    };
  }
}
