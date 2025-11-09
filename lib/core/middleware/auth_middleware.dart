import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../controllers/session_controller.dart';
import '../../routes/app_pages.dart';

class AuthMiddleware extends GetMiddleware {
  final String? requiredRole;

  AuthMiddleware({this.requiredRole});

  @override
  RouteSettings? redirect(String? route) {
    try {
      final sessionController = Get.find<SessionController>();

      // If still loading, wait
      if (sessionController.isLoading.value) {
        return null;
      }

      // If not logged in, redirect to login
      if (!sessionController.isLoggedIn.value) {
        return const RouteSettings(name: Routes.login);
      }

      // If specific role required, check it
      if (requiredRole != null) {
        if (!sessionController.hasRole(requiredRole!)) {
          // Redirect to appropriate page based on user's actual role
          // Don't navigate directly from middleware to avoid infinite loop
          final targetRoute = sessionController.getRouteForCurrentRole();
          if (targetRoute != null && targetRoute != route) {
            return RouteSettings(name: targetRoute);
          }
        }
      }

      return null;
    } catch (e) {
      // If any error occurs, redirect to login
      return const RouteSettings(name: Routes.login);
    }
  }
}

/// Middleware for admin-only routes
class AdminMiddleware extends AuthMiddleware {
  AdminMiddleware() : super(requiredRole: 'admin');
}

/// Middleware for teacher-only routes
class TeacherMiddleware extends AuthMiddleware {
  TeacherMiddleware() : super(requiredRole: 'teacher');
}

/// Middleware for student-only routes
class StudentMiddleware extends AuthMiddleware {
  StudentMiddleware() : super(requiredRole: 'student');
}

/// Middleware for authenticated users (any role)
class AuthenticatedMiddleware extends AuthMiddleware {
  AuthenticatedMiddleware() : super();
}
