import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/super_admin_main_controller.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/menu_card.dart';
import '../../../core/widgets/stats_card.dart';
import '../../../core/widgets/system_status_card.dart';

class SuperAdminMainView extends GetView<SuperAdminMainController> {
  const SuperAdminMainView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(24),
              color: Colors.white,
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(
                      'https://storage.googleapis.com/uxpilot-auth.appspot.com/avatars/avatar-5.jpg',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Halo, Admin!',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const Text(
                          'Super Administrator',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Refresh Button
                  GestureDetector(
                    onTap: controller.refreshDashboard,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: AppColors.primary.withOpacity(0.3)),
                      ),
                      child: const Icon(
                        Icons.refresh,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  // Logout Button
                  GestureDetector(
                    onTap: _showLogoutDialog,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.red[50],
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.red[200]!),
                      ),
                      child: const Icon(
                        Icons.logout,
                        color: Colors.red,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  // Welcome Card
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.primary, Color(0xFF006666)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Dashboard Super Admin',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Kelola seluruh sistem absensi face recognition',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Obx(() => Text(
                                        'Hari ini: ${controller.currentDate}',
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      )),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(32),
                          ),
                          child: const Icon(
                            Icons.admin_panel_settings_rounded,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Quick Stats
                  Row(
                    children: [
                      Expanded(
                        child: Obx(() => StatsCard(
                              icon: Icons.people,
                              iconColor: AppColors.accentGreen,
                              value: controller.totalTeachers.toString(),
                              label: 'Total Guru',
                            )),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Obx(() => StatsCard(
                              icon: Icons.school,
                              iconColor: AppColors.accentBlue,
                              value: controller.totalStudents.toString(),
                              label: 'Total Siswa',
                            )),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Obx(() => StatsCard(
                              icon: Icons.camera_alt,
                              iconColor: AppColors.accentOrange,
                              value: controller.totalAugmentations.toString(),
                              label: 'Augmentasi',
                            )),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Main Menu
                  const Text(
                    'Menu Utama',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // MenuCard(
                  //   icon: Icons.school,
                  //   title: 'Seluruh Fitur Main Guru',
                  //   subtitle: 'Akses semua fitur guru dan kelola jadwal',
                  //   onTap: controller.navigateToTeacherFeatures,
                  //   currentClass: '45 guru aktif',
                  //   isPrimary: true,
                  // ),

                  const SizedBox(height: 16),

                  MenuCard(
                    icon: Icons.manage_accounts,
                    title: 'Kelola Akun Siswa Atau Guru',
                    subtitle: 'Tambah, edit, dan hapus akun pengguna',
                    onTap: controller.navigateToAccountManagement,
                  ),

                  const SizedBox(height: 16),

                  MenuCard(
                    icon: Icons.photo_library,
                    title: 'History Augmentasi Foto',
                    subtitle: 'Riwayat proses augmentasi data foto',
                    onTap: controller.navigateToPhotoAugmentation,
                  ),

                  const SizedBox(height: 24),

                  // System Overview
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     const Text(
                  //       'Ringkasan Sistem',
                  //       style: TextStyle(
                  //         fontSize: 18,
                  //         fontWeight: FontWeight.w600,
                  //         color: AppColors.textPrimary,
                  //       ),
                  //     ),
                  //     GestureDetector(
                  //       onTap: controller.refreshDashboard,
                  //       child: Container(
                  //         padding: const EdgeInsets.symmetric(
                  //             horizontal: 12, vertical: 6),
                  //         decoration: BoxDecoration(
                  //           color: AppColors.primary.withOpacity(0.1),
                  //           borderRadius: BorderRadius.circular(16),
                  //           border: Border.all(
                  //               color: AppColors.primary.withOpacity(0.3)),
                  //         ),
                  //         child: Row(
                  //           mainAxisSize: MainAxisSize.min,
                  //           children: [
                  //             const Icon(
                  //               Icons.refresh,
                  //               size: 16,
                  //               color: AppColors.primary,
                  //             ),
                  //             const SizedBox(width: 4),
                  //             const Text(
                  //               'Refresh',
                  //               style: TextStyle(
                  //                 fontSize: 12,
                  //                 color: AppColors.primary,
                  //                 fontWeight: FontWeight.w500,
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),

                  // const SizedBox(height: 16),

                  // Error Message Display
                  // Obx(() {
                  //   if (controller.errorMessage.value.isNotEmpty) {
                  //     return Container(
                  //       padding: const EdgeInsets.all(16),
                  //       margin: const EdgeInsets.only(bottom: 16),
                  //       decoration: BoxDecoration(
                  //         color: Colors.red[50],
                  //         borderRadius: BorderRadius.circular(8),
                  //         border: Border.all(color: Colors.red[200]!),
                  //       ),
                  //       child: Row(
                  //         children: [
                  //           Icon(Icons.error_outline, color: Colors.red[600]),
                  //           const SizedBox(width: 8),
                  //           Expanded(
                  //             child: Text(
                  //               controller.errorMessage.value,
                  //               style: TextStyle(color: Colors.red[600]),
                  //             ),
                  //           ),
                  //           GestureDetector(
                  //             onTap: () => controller.errorMessage.value = '',
                  //             child: Icon(Icons.close, color: Colors.red[600]),
                  //           ),
                  //         ],
                  //       ),
                  //     );
                  //   }
                  //   return const SizedBox.shrink();
                  // }),

                  // System Status Cards with Loading States
                  Obx(() {
                    if (controller.isLoading.value) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(32.0),
                          child: Column(
                            children: [
                              CircularProgressIndicator(),
                              SizedBox(height: 16),
                              Text('Memuat data sistem...'),
                            ],
                          ),
                        ),
                      );
                    }

                    return Column(
                      children: [
                        // Primary System Metrics
                        _buildSystemMetricsGrid(),

                        const SizedBox(height: 16),

                        // Performance Metrics
                        _buildPerformanceMetrics(),

                        const SizedBox(height: 16),

                        // User Activity Metrics
                        _buildUserActivityMetrics(),

                        const SizedBox(height: 16),

                        // Error Metrics
                        _buildErrorMetrics(),

                        const SizedBox(height: 16),

                        // System Health Status
                        // _buildSystemHealthStatus(),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSystemMetricsGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Metrik Utama Sistem',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: SystemStatusCard(
                icon: Icons.people,
                iconColor: AppColors.accentGreen,
                title: 'Total Guru',
                subtitle: 'Guru terdaftar',
                value: '${controller.totalTeachers.value}',
                status: 'Aktif',
                statusColor: AppColors.accentGreen,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SystemStatusCard(
                icon: Icons.school,
                iconColor: AppColors.accentBlue,
                title: 'Total Siswa',
                subtitle: 'Siswa terdaftar',
                value: '${controller.totalStudents.value}',
                status: 'Aktif',
                statusColor: AppColors.accentGreen,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: SystemStatusCard(
                icon: Icons.class_,
                iconColor: AppColors.accentOrange,
                title: 'Total Kelas',
                subtitle: 'Kelas tersedia',
                value: '${controller.totalClasses.value}',
                status: 'Berjalan',
                statusColor: AppColors.accentGreen,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SystemStatusCard(
                icon: Icons.book,
                iconColor: AppColors.primary,
                title: 'Total Mata Pelajaran',
                subtitle: 'Mata pelajaran',
                value: '${controller.totalSubjects.value}',
                status: 'Aktif',
                statusColor: AppColors.accentGreen,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: SystemStatusCard(
                icon: Icons.schedule,
                iconColor: AppColors.accentBlue,
                title: 'Jadwal Aktif',
                subtitle: 'Jadwal tersedia',
                value: '${controller.totalSchedules.value}',
                status: 'Berjalan',
                statusColor: AppColors.accentGreen,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SystemStatusCard(
                icon: Icons.camera_alt,
                iconColor: AppColors.accentOrange,
                title: 'Sesi Augmentasi',
                subtitle: 'Total augmentasi',
                value: '${controller.totalAugmentations.value}',
                status: 'Selesai',
                statusColor: AppColors.accentGreen,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPerformanceMetrics() {
    return Obx(() {
      final dashboardData = controller.dashboardData.value;
      if (dashboardData == null) return const SizedBox.shrink();

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Performa Sistem',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          SystemStatusCard(
            icon: Icons.check_circle,
            iconColor: AppColors.accentGreen,
            title: 'Tingkat Kehadiran',
            subtitle: 'Rata-rata kehadiran siswa',
            value:
                '${controller.attendancePercentage.value.toStringAsFixed(1)}%',
            status: controller.attendancePercentage.value > 80
                ? 'Baik'
                : 'Perlu Perhatian',
            statusColor: controller.attendancePercentage.value > 80
                ? AppColors.accentGreen
                : AppColors.accentOrange,
          ),
          const SizedBox(height: 12),
          SystemStatusCard(
            icon: Icons.dns_rounded,
            iconColor: AppColors.accentBlue,
            title: 'Uptime Server',
            subtitle: 'Ketersediaan sistem',
            value: '${controller.serverUptime.value.toStringAsFixed(1)}%',
            status:
                controller.serverUptime.value > 95 ? 'Online' : 'Maintenance',
            statusColor: controller.serverUptime.value > 95
                ? AppColors.accentGreen
                : AppColors.accentOrange,
          ),
          const SizedBox(height: 12),
          SystemStatusCard(
            icon: Icons.storage_rounded,
            iconColor: AppColors.accentOrange,
            title: 'Penggunaan Storage',
            subtitle: 'Kapasitas penyimpanan foto',
            value: '${controller.storageUsage.value.toStringAsFixed(1)}%',
            status: controller.storageUsage.value > 80 ? 'Penuh' : 'Normal',
            statusColor: controller.storageUsage.value > 80
                ? Colors.red
                : AppColors.accentGreen,
          ),
        ],
      );
    });
  }

  Widget _buildUserActivityMetrics() {
    return Obx(() {
      final dashboardData = controller.dashboardData.value;
      if (dashboardData == null) return const SizedBox.shrink();

      final userActivity = dashboardData.userActivityMetrics;
      final dailyActive = userActivity['daily_active_users'] ?? 0;
      final weeklyActive = userActivity['weekly_active_users'] ?? 0;
      final monthlyActive = userActivity['monthly_active_users'] ?? 0;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Aktivitas Pengguna',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: SystemStatusCard(
                  icon: Icons.today,
                  iconColor: AppColors.accentGreen,
                  title: 'Pengguna Harian',
                  subtitle: 'Aktif hari ini',
                  value: '$dailyActive',
                  status: 'Online',
                  statusColor: AppColors.accentGreen,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SystemStatusCard(
                  icon: Icons.date_range,
                  iconColor: AppColors.accentBlue,
                  title: 'Pengguna Mingguan',
                  subtitle: 'Aktif minggu ini',
                  value: '$weeklyActive',
                  status: 'Aktif',
                  statusColor: AppColors.accentGreen,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SystemStatusCard(
            icon: Icons.calendar_month,
            iconColor: AppColors.primary,
            title: 'Pengguna Bulanan',
            subtitle: 'Aktif bulan ini',
            value: '$monthlyActive',
            status: 'Total',
            statusColor: AppColors.accentGreen,
          ),
        ],
      );
    });
  }

  Widget _buildErrorMetrics() {
    return Obx(() {
      final dashboardData = controller.dashboardData.value;
      if (dashboardData == null) return const SizedBox.shrink();

      final errorMetrics = dashboardData.errorMetrics;
      final totalErrors = errorMetrics['total_errors'] ?? 0;
      final criticalErrors = errorMetrics['critical_errors'] ?? 0;
      final warningErrors = errorMetrics['warning_errors'] ?? 0;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Status Error Sistem',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: SystemStatusCard(
                  icon: Icons.error_outline,
                  iconColor:
                      criticalErrors > 0 ? Colors.red : AppColors.accentGreen,
                  title: 'Error Kritis',
                  subtitle: 'Error yang memerlukan perhatian',
                  value: '$criticalErrors',
                  status: criticalErrors > 0 ? 'Perhatian' : 'Aman',
                  statusColor:
                      criticalErrors > 0 ? Colors.red : AppColors.accentGreen,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SystemStatusCard(
                  icon: Icons.warning,
                  iconColor: warningErrors > 0
                      ? AppColors.accentOrange
                      : AppColors.accentGreen,
                  title: 'Warning',
                  subtitle: 'Peringatan sistem',
                  value: '$warningErrors',
                  status: warningErrors > 0 ? 'Ada Warning' : 'Normal',
                  statusColor: warningErrors > 0
                      ? AppColors.accentOrange
                      : AppColors.accentGreen,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SystemStatusCard(
            icon: Icons.bug_report,
            iconColor: totalErrors > 0
                ? AppColors.accentOrange
                : AppColors.accentGreen,
            title: 'Total Error',
            subtitle: 'Semua error sistem',
            value: '$totalErrors',
            status: totalErrors > 0 ? 'Ada Error' : 'Stabil',
            statusColor: totalErrors > 0
                ? AppColors.accentOrange
                : AppColors.accentGreen,
          ),
        ],
      );
    });
  }

  Widget _buildSystemHealthStatus() {
    return Obx(() {
      final healthStatus = controller.getSystemHealthStatus();
      final performanceMetrics = controller.getSystemPerformanceMetrics();
      final storageInfo = controller.getStorageInfo();
      final recentActivity = controller.getRecentActivity();

      Color statusColor;
      IconData statusIcon;
      String statusText;

      switch (healthStatus) {
        case 'Healthy':
          statusColor = AppColors.accentGreen;
          statusIcon = Icons.check_circle;
          statusText = 'Sistem Sehat';
          break;
        case 'Warning':
          statusColor = AppColors.accentOrange;
          statusIcon = Icons.warning;
          statusText = 'Perhatian';
          break;
        case 'Degraded':
          statusColor = AppColors.accentOrange;
          statusIcon = Icons.error_outline;
          statusText = 'Degradasi';
          break;
        case 'Critical':
          statusColor = Colors.red;
          statusIcon = Icons.error;
          statusText = 'Kritis';
          break;
        default:
          statusColor = Colors.grey;
          statusIcon = Icons.help_outline;
          statusText = 'Tidak Diketahui';
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Status Kesehatan Sistem',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: statusColor.withOpacity(0.3)),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 3,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(statusIcon, color: statusColor, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            statusText,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: statusColor,
                            ),
                          ),
                          const Text(
                            'Status keseluruhan sistem',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildMetricItem(
                        'Response Time',
                        '${performanceMetrics['response_time'] ?? 0}ms',
                        Icons.speed,
                        AppColors.accentBlue,
                      ),
                    ),
                    Expanded(
                      child: _buildMetricItem(
                        'CPU Usage',
                        '${performanceMetrics['cpu_usage'] ?? 0}%',
                        Icons.memory,
                        AppColors.accentOrange,
                      ),
                    ),
                    Expanded(
                      child: _buildMetricItem(
                        'Memory',
                        '${performanceMetrics['memory_usage'] ?? 0}%',
                        Icons.storage,
                        AppColors.accentGreen,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildMetricItem(
                        'Storage Used',
                        '${storageInfo['percentage']?.toStringAsFixed(1) ?? 0}%',
                        Icons.folder,
                        AppColors.primary,
                      ),
                    ),
                    Expanded(
                      child: _buildMetricItem(
                        'DB Connections',
                        '${performanceMetrics['database_connections'] ?? 0}',
                        Icons.link,
                        AppColors.accentBlue,
                      ),
                    ),
                    Expanded(
                      child: _buildMetricItem(
                        'Active Users',
                        '${recentActivity['active_users'] ?? 0}',
                        Icons.people,
                        AppColors.accentGreen,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    });
  }

  Widget _buildMetricItem(
      String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog() {
    Get.dialog(
      AlertDialog(
        title: const Text('Konfirmasi'),
        content: const Text('Apakah Anda yakin ingin keluar dari aplikasi?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              controller.logout();
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
  }
}
