class TimeEntry {
  final String id;
  final String projectId;
  final String taskId;
  final String project;
  final String task;
  final DateTime date;
  final double totalTime;
  final String notes;

  TimeEntry({
    required this.id,
    required this.projectId,
    required this.taskId,
    required this.project,
    required this.task,
    required this.date,
    required this.totalTime,
    required this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'projectId': projectId,
      'taskId': taskId,
      'project': project,
      'task': task,
      'date': date.toIso8601String(),
      'totalTime': totalTime,
      'notes': notes,
    };
  }

  factory TimeEntry.fromJson(Map<String, dynamic> json) {
    return TimeEntry(
      id: json['id'] ?? '',
      projectId: json['projectId'] ?? '',
      taskId: json['taskId'] ?? '',
      project: json['project'] ?? '',
      task: json['task'] ?? '',
      date: DateTime.parse(json['date'] ?? DateTime.now().toIso8601String()),
      totalTime: (json['totalTime'] ?? 0.0).toDouble(),
      notes: json['notes'] ?? '',
    );
  }

  @override
  String toString() => '$project - $task ($totalTime hours)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TimeEntry && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
