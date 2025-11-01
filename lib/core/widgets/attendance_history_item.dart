import 'package:flutter/material.dart';
import '../../presenter/attendance/models/attendance_history_model.dart';
import '../theme/app_colors.dart';

class AttendanceHistoryItem extends StatelessWidget {
  final AttendanceHistoryModel attendance;

  const AttendanceHistoryItem({
    Key? key,
    required this.attendance,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Student Image
          CircleAvatar(
            radius: 24,
            backgroundImage: NetworkImage(
              attendance.imageUrl ?? 'https://via.placeholder.com/100',
            ),
          ),
          const SizedBox(width: 12),
          
          // Student Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  attendance.studentName,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  '${attendance.studentClass} • ${attendance.studentId}',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  attendance.time,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[400],
                  ),
                ),
              ],
            ),
          ),

          // Status
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: attendance.statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  attendance.statusText,
                  style: TextStyle(
                    color: attendance.statusColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (attendance.note != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    attendance.note!,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[400],
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
