class Schedule {
  final String id;
  final String subject;
  final String className;
  final String room;
  final DateTime startTime;
  final DateTime endTime;
  final String status; // 'ongoing', 'upcoming', 'scheduled'

  Schedule({
    required this.id,
    required this.subject,
    required this.className,
    required this.room,
    required this.startTime,
    required this.endTime,
    required this.status,
  });

  factory Schedule.fromJson(Map<String, dynamic> json) {
    return Schedule(
      id: json['id'],
      subject: json['subject'],
      className: json['className'],
      room: json['room'],
      startTime: DateTime.parse(json['startTime']),
      endTime: DateTime.parse(json['endTime']),
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subject': subject,
      'className': className,
      'room': room,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'status': status,
    };
  }
}
