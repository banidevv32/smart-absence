import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/session_controller.dart';
import '../../routes/app_pages.dart';

/// Example of how to use session management in your views
class SessionUsageExample extends StatelessWidget {
  const SessionUsageExample({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SessionController>(
      builder: (sessionController) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Session Management Example'),
            actions: [
              // Show user info in app bar
              if (sessionController.isLoggedIn.value)
                PopupMenuButton<String>(
                  onSelected: (value) {
                    switch (value) {
                      case 'profile':
                        Get.toNamed(Routes.profile);
                        break;
                      case 'logout':
                        sessionController.logout();
                        break;
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'profile',
                      child: Text('Profil'),
                    ),
                    const PopupMenuItem(
                      value: 'logout',
                      child: Text('Keluar'),
                    ),
                  ],
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CircleAvatar(
                      child: Text(
                        sessionController.currentUser.value?.name
                                .substring(0, 1)
                                .toUpperCase() ??
                            'U',
                      ),
                    ),
                  ),
                ),
            ],
          ),
          body: Column(
            children: [
              // Session Status Card
              Card(
                margin: const EdgeInsets.all(16),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Session Status',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Obx(() => Text(
                            'Logged In: ${sessionController.isLoggedIn.value ? "Yes" : "No"}',
                          )),
                      Obx(() => Text(
                            'User Role: ${sessionController.userRole.value}',
                          )),
                      Obx(() => Text(
                            'User Name: ${sessionController.currentUser.value?.name ?? "Not logged in"}',
                          )),
                    ],
                  ),
                ),
              ),

              // Role-based content
              Expanded(
                child: Obx(() {
                  if (!sessionController.isLoggedIn.value) {
                    return const Center(
                      child: Text('Please log in to see content'),
                    );
                  }

                  if (sessionController.isAdmin) {
                    return _buildAdminContent();
                  } else if (sessionController.isTeacher) {
                    return _buildTeacherContent();
                  } else {
                    return _buildStudentContent();
                  }
                }),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAdminContent() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.admin_panel_settings, size: 64, color: Colors.red),
          SizedBox(height: 16),
          Text(
            'Admin Dashboard',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text('You have admin privileges'),
        ],
      ),
    );
  }

  Widget _buildTeacherContent() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.school, size: 64, color: Colors.blue),
          SizedBox(height: 16),
          Text(
            'Teacher Dashboard',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text('You have teacher privileges'),
        ],
      ),
    );
  }

  Widget _buildStudentContent() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.person, size: 64, color: Colors.green),
          SizedBox(height: 16),
          Text(
            'Student Dashboard',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text('You have student privileges'),
        ],
      ),
    );
  }
}

/// Example of how to check session in any controller
class ExampleController extends GetxController {
  final SessionController _sessionController = Get.find<SessionController>();

  void checkUserPermissions() {
    if (_sessionController.isLoggedIn.value) {
      if (_sessionController.isAdmin) {
        // Admin-specific logic
        print('User is admin');
      } else if (_sessionController.isTeacher) {
        // Teacher-specific logic
        print('User is teacher');
      } else if (_sessionController.isStudent) {
        // Student-specific logic
        print('User is student');
      }
    } else {
      // User not logged in
      print('User not logged in');
    }
  }

  void performRoleBasedAction() {
    if (!_sessionController.isLoggedIn.value) {
      Get.snackbar('Error', 'Please log in first');
      return;
    }

    if (_sessionController.isAdmin) {
      // Admin can do anything
      Get.snackbar('Success', 'Admin action performed');
    } else if (_sessionController.isTeacher) {
      // Teacher can do teacher actions
      Get.snackbar('Success', 'Teacher action performed');
    } else {
      // Student has limited actions
      Get.snackbar('Info', 'Student action performed');
    }
  }
}
