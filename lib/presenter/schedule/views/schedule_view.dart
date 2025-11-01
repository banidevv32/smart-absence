import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/schedule_list_item.dart';
import '../../../core/widgets/schedule_stats_card.dart';
import '../controllers/schedule_controller.dart';

class ScheduleView extends GetView<ScheduleController> {
  const ScheduleView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.grey),
          onPressed: () => Get.back(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Kelola Jadwal',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'Atur jadwal mata pelajaran',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add, color: AppColors.primary),
            ),
            onPressed: () {
              // TODO: Implement add schedule
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Filter Tabs
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Obx(() => Row(
                  children: [
                    _buildFilterTab('all', 'Semua'),
                    const SizedBox(width: 8),
                    _buildFilterTab('today', 'Hari Ini'),
                    const SizedBox(width: 8),
                    _buildFilterTab('week', 'Minggu Ini'),
                    const SizedBox(width: 8),
                    _buildFilterTab('month', 'Bulan Ini'),
                  ],
                )),
              ),

              const SizedBox(height: 24),

              // Stats Cards
              Obx(() => Row(
                children: [
                  Expanded(
                    child: ScheduleStatsCard(
                      icon: Icons.calendar_today,
                      color: AppColors.primary,
                      value: controller.totalSchedules.toString(),
                      label: 'Total Jadwal',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ScheduleStatsCard(
                      icon: Icons.play_circle,
                      color: AppColors.accentGreen,
                      value: controller.todaySchedules.toString(),
                      label: 'Hari Ini',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ScheduleStatsCard(
                      icon: Icons.access_time,
                      color: AppColors.accentOrange,
                      value: controller.upcomingSchedules.toString(),
                      label: 'Mendatang',
                    ),
                  ),
                ],
              )),

              const SizedBox(height: 24),

              // Schedule List Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Jadwal Mata Pelajaran',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // TODO: Implement view all
                    },
                    child: const Text(
                      'Lihat Semua',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Schedule List
              Obx(() {
                final schedules = controller.filteredSchedules;
                if (schedules.isEmpty) {
                  return const Center(
                    child: Text('Tidak ada jadwal'),
                  );
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: schedules.length,
                  itemBuilder: (context, index) {
                    final schedule = schedules[index];
                    final isFirstOfDay = index == 0 || 
                      !isSameDay(
                        DateTime.parse(schedules[index - 1].startTime),
                        DateTime.parse(schedule.startTime),
                      );

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (isFirstOfDay) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Text(
                              _formatScheduleDate(DateTime.parse(schedule.startTime)),
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ],
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: ScheduleListItem(
                            subject: schedule.subjectId,
                            className: schedule.classId,
                            room: schedule.room,
                            startTime: DateTime.parse(schedule.startTime),
                            endTime: DateTime.parse(schedule.endTime),
                            status: schedule.type,
                            onMoreTap: () {
                              
                            },
                          ),
                        ),
                      ],
                    );
                  },
                );
              }),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
        onPressed: () {
          // TODO: Implement add schedule
        },
      ),
    );
  }

  Widget _buildFilterTab(String value, String label) {
    return Obx(() => GestureDetector(
      onTap: () => controller.setFilter(value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: controller.selectedFilter.value == value
              ? AppColors.primary
              : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: controller.selectedFilter.value == value
                ? AppColors.primary
                : Colors.grey[300]!,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: controller.selectedFilter.value == value
                ? Colors.white
                : Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    ));
  }

  String _formatScheduleDate(DateTime date) {
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);

    if (isSameDay(date, now)) {
      return 'Hari Ini - ${DateFormat('EEEE, d MMMM y', 'id_ID').format(date)}';
    } else if (isSameDay(date, tomorrow)) {
      return 'Besok - ${DateFormat('EEEE, d MMMM y', 'id_ID').format(date)}';
    } else {
      return DateFormat('EEEE, d MMMM y', 'id_ID').format(date);
    }
  }

  bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
