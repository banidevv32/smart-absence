import 'package:flutter/material.dart';

enum AttendanceStatus {
  present,
  late,
  sick,
  absent
}

class AttendanceHistoryModel {
  final String studentName;
  final String studentClass;
  final String studentId;
  final String time;
  final AttendanceStatus status;
  final String? note;
  final String? imageUrl;

  AttendanceHistoryModel({
    required this.studentName,
    required this.studentClass,
    required this.studentId,
    required this.time,
    required this.status,
    this.note,
    this.imageUrl,
  });

  String get statusText {
    switch (status) {
      case AttendanceStatus.present:
        return 'Hadir';
      case AttendanceStatus.late:
        return 'Terlambat';
      case AttendanceStatus.sick:
        return 'Sakit';
      case AttendanceStatus.absent:
        return 'Alpha';
    }
  }

  Color get statusColor {
    switch (status) {
      case AttendanceStatus.present:
        return const Color(0xFF008000); // accentGreen
      case AttendanceStatus.late:
        return const Color(0xFFFFA500); // accentOrange
      case AttendanceStatus.sick:
        return const Color(0xFF0000FF); // accentBlue
      case AttendanceStatus.absent:
        return const Color(0xFFFF7F50); // accentCoral
    }
  }
}
