import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../theme/app_colors.dart';

class ScheduleListItem extends StatelessWidget {
  final String subject;
  final String className;
  final String room;
  final DateTime startTime;
  final DateTime endTime;
  final String status;
  final VoidCallback? onMoreTap;

  const ScheduleListItem({
    Key? key,
    required this.subject,
    required this.className,
    required this.room,
    required this.startTime,
    required this.endTime,
    required this.status,
    this.onMoreTap,
  }) : super(key: key);

  Color get statusColor {
    switch (status) {
      case 'ongoing':
        return AppColors.accentGreen;
      case 'upcoming':
        return AppColors.accentOrange;
      case 'scheduled':
        return AppColors.grey;
      default:
        return AppColors.accentBlue;
    }
  }

  String get statusText {
    switch (status) {
      case 'ongoing':
        return 'Sedang Berlangsung';
      case 'upcoming':
        return 'Mendatang';
      case 'scheduled':
        return 'Terjadwal';
      default:
        return status;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(
              color: statusColor,
              width: 4,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.book,
                  color: statusColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subject,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$className • $room',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      statusText,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: statusColor,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    DateFormat('HH:mm').format(startTime),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    DateFormat('HH:mm').format(endTime),
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.more_vert,
                      color: Colors.grey,
                    ),
                    onPressed: onMoreTap,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
