# Session Management System

Sistem manajemen session yang komprehensif untuk mengatur status login dan role-based access control dalam aplikasi Smart Absence.

## Fitur Utama

- ✅ **Session Persistence**: Menyimpan data user dan status login menggunakan SharedPreferences
- ✅ **Role-based Navigation**: Navigasi otomatis berdasarkan role user (admin, teacher, student)
- ✅ **Authentication Middleware**: Middleware untuk melindungi route berdasarkan role
- ✅ **Session Controller**: Controller untuk mengelola state authentication
- ✅ **Auto-logout**: Logout otomatis jika session expired
- ✅ **Session Refresh**: Refresh session data secara real-time

## Struktur File

```
lib/
├── core/
│   ├── services/
│   │   └── session_service.dart          # Service untuk mengelola session data
│   ├── controllers/
│   │   └── session_controller.dart       # Controller untuk state management
│   ├── middleware/
│   │   └── auth_middleware.dart          # Middleware untuk role-based access
│   ├── bindings/
│   │   └── session_binding.dart         # Binding untuk dependency injection
│   └── examples/
│       └── session_usage_example.dart   # Contoh penggunaan
├── presenter/
│   ├── splash/
│   │   ├── views/splash_view.dart       # Splash screen dengan session check
│   │   └── bindings/splash_binding.dart
│   └── profile/
│       ├── views/profile_view.dart      # Profile view dengan logout
│       └── bindings/profile_binding.dart
└── routes/
    └── app_pages.dart                   # Route configuration dengan middleware
```

## Cara Penggunaan

### 1. Session Service

```dart
// Menggunakan SessionService untuk mengelola session
final sessionService = SessionService.instance;

// Simpan session setelah login
await sessionService.saveSession(user);

// Cek apakah user sudah login
final isLoggedIn = await sessionService.isLoggedIn();

// Ambil data user saat ini
final currentUser = await sessionService.getCurrentUser();

// Cek role user
final isAdmin = await sessionService.isAdmin();
final isTeacher = await sessionService.isTeacher();
final isStudent = await sessionService.isStudent();

// Clear session (logout)
await sessionService.clearSession();
```

### 2. Session Controller

```dart
// Menggunakan SessionController untuk state management
final sessionController = Get.find<SessionController>();

// Observable states
sessionController.isLoggedIn.value;      // bool
sessionController.currentUser.value;    // UserEntity?
sessionController.userRole.value;       // String
sessionController.isLoading.value;      // bool

// Methods
await sessionController.login(user);     // Login user
await sessionController.logout();        // Logout user
await sessionController.refreshSession(); // Refresh session

// Role checks
sessionController.isAdmin;              // bool
sessionController.isTeacher;           // bool
sessionController.isStudent;           // bool
sessionController.hasRole('admin');     // bool
```

### 3. Authentication Middleware

```dart
// Middleware untuk melindungi route
class MyPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(/* ... */);
  }
}

// Di app_pages.dart
GetPage(
  name: Routes.myPage,
  page: () => MyPage(),
  middlewares: [AuthenticatedMiddleware()], // Hanya user yang login
),

GetPage(
  name: Routes.adminPage,
  page: () => AdminPage(),
  middlewares: [AdminMiddleware()], // Hanya admin
),

GetPage(
  name: Routes.teacherPage,
  page: () => TeacherPage(),
  middlewares: [TeacherMiddleware()], // Hanya teacher
),
```

### 4. Role-based Navigation

```dart
// Navigasi otomatis berdasarkan role
void navigateBasedOnRole() {
  final sessionController = Get.find<SessionController>();
  
  if (sessionController.isAdmin) {
    Get.toNamed(Routes.superAdminMain);
  } else if (sessionController.isTeacher) {
    Get.toNamed(Routes.teacherMain);
  } else {
    Get.toNamed(Routes.main);
  }
}
```

### 5. Session Check di View

```dart
class MyView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SessionController>(
      builder: (sessionController) {
        if (sessionController.isLoading.value) {
          return const CircularProgressIndicator();
        }
        
        if (!sessionController.isLoggedIn.value) {
          return const LoginPrompt();
        }
        
        return _buildContent(sessionController);
      },
    );
  }
  
  Widget _buildContent(SessionController sessionController) {
    if (sessionController.isAdmin) {
      return AdminContent();
    } else if (sessionController.isTeacher) {
      return TeacherContent();
    } else {
      return StudentContent();
    }
  }
}
```

## User Roles

Sistem mendukung 3 role utama:

1. **Admin** (`admin`)
   - Akses penuh ke semua fitur
   - Dapat mengelola user dan sistem
   - Navigasi ke SuperAdminMain

2. **Teacher** (`teacher`)
   - Akses ke fitur mengajar
   - Dapat mengelola kelas dan jadwal
   - Navigasi ke TeacherMain

3. **Student** (`student` atau `user`)
   - Akses terbatas untuk siswa
   - Dapat melihat jadwal dan absensi
   - Navigasi ke Main

## Session Persistence

Session data disimpan menggunakan SharedPreferences dengan key:

- `is_logged_in`: Status login (boolean)
- `user_session`: Data user dalam format JSON
- `last_login`: Timestamp login terakhir

## Error Handling

Sistem menangani berbagai error scenario:

- Session data corrupted → Auto logout
- Network error → Retry mechanism
- Invalid user data → Clear session
- Session expired → Auto logout

## Security Features

- **Session Validation**: Validasi session data sebelum digunakan
- **Auto Logout**: Logout otomatis jika session expired
- **Role Verification**: Verifikasi role sebelum akses route
- **Data Encryption**: Session data disimpan dengan aman

## Testing

```dart
// Test session management
void testSessionManagement() async {
  final sessionService = SessionService.instance;
  
  // Test login
  await sessionService.saveSession(user);
  assert(await sessionService.isLoggedIn() == true);
  
  // Test role check
  assert(await sessionService.isAdmin() == true);
  
  // Test logout
  await sessionService.clearSession();
  assert(await sessionService.isLoggedIn() == false);
}
```

## Troubleshooting

### Session tidak tersimpan

- Pastikan SharedPreferences sudah di-initialize
- Cek error di console untuk detail

### Middleware tidak bekerja

- Pastikan SessionController sudah di-inject
- Cek route configuration di app_pages.dart

### Role check tidak akurat

- Pastikan user data sudah ter-update
- Cek session refresh mechanism

## Dependencies

Tambahkan dependency berikut ke `pubspec.yaml`:

```yaml
dependencies:
  shared_preferences: ^2.2.2
  get: ^4.6.6
```

## Best Practices

1. **Selalu check session status** sebelum melakukan operasi penting
2. **Gunakan middleware** untuk melindungi route yang memerlukan authentication
3. **Refresh session** secara berkala untuk memastikan data ter-update
4. **Handle error gracefully** dengan fallback ke login screen
5. **Clear session** saat logout untuk keamanan

## Contoh Implementasi Lengkap

Lihat file `lib/core/examples/session_usage_example.dart` untuk contoh implementasi lengkap dengan berbagai use case.
