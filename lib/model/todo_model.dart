class TodoModel {
  final int? id;
  final String title;
  final String description;
  final int minutes;
  final int seconds;
  final int remainingSeconds;
  final String status;

  TodoModel({
    this.id,
    required this.title,
    required this.description,
    required this.minutes,
    required this.seconds,
    required this.remainingSeconds,
    required this.status,
  });

  TodoModel copyWith({int? id, String? title, String? description, int? minutes, int? seconds, int? remainingSeconds, String? status}) {
    return TodoModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      minutes: minutes ?? this.minutes,
      seconds: seconds ?? this.seconds,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'minutes': minutes,
      'seconds': seconds,
      'remainingSeconds': remainingSeconds,
      'status': status,
    };
  }

  factory TodoModel.fromMap(Map<String, dynamic> map) {
    return TodoModel(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      minutes: map['minutes'],
      seconds: map['seconds'],
      remainingSeconds: map['remainingSeconds'],
      status: map['status'],
    );
  }
}
