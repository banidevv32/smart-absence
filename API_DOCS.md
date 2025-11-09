# REST API Documentation - Smart Absence Authentication

Dokumentasi ini menjelaskan spesifikasi REST API yang diperlukan untuk integrasi dengan aplikasi Smart Absence Flutter. API ini menggunakan standar REST dengan format JSON.

## Base URL

```
https://api.smartabsence.com/api/v1
```

**Catatan:** Ganti base URL ini sesuai dengan URL API backend Anda yang sebenarnya.

## Authentication

API menggunakan **Bearer Token** untuk autentikasi. Token harus dikirimkan di header setiap request yang memerlukan autentikasi.

```
Authorization: Bearer <token>
```

Token diperoleh dari response endpoint sign in atau register.

## Content Type

Semua request menggunakan `Content-Type: application/json` dan mengharapkan response dalam format JSON.

## Endpoint Overview

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/auth/signin` | Sign in dengan email dan password | No |
| POST | `/auth/register` | Registrasi user baru | No |
| POST | `/auth/face-recognition` | Sign in dengan face recognition | No |
| POST | `/auth/google` | Sign in/Register dengan Google OAuth | No |
| POST | `/auth/signout` | Sign out user | Yes |
| GET | `/auth/me` | Get current user info | Yes |
| GET | `/accounts` | Get all accounts | Yes |
| GET | `/accounts?type={type}` | Get accounts by type | Yes |
| GET | `/accounts?search={query}` | Search accounts | Yes |
| GET | `/accounts/{id}` | Get account by ID | Yes |
| POST | `/accounts` | Create new account | Yes |
| PUT | `/accounts/{id}` | Update account | Yes |
| DELETE | `/accounts/{id}` | Delete account | Yes |
| GET | `/accounts/stats` | Get account statistics | Yes |
| GET | `/classes` | Get all classes | Yes |
| GET | `/classes/academic-year?academic_year={year}` | Get classes by academic year | Yes |
| GET | `/classes/semester?semester={semester}` | Get classes by semester | Yes |
| GET | `/classes/{id}` | Get class by ID | Yes |
| POST | `/classes` | Create new class | Yes |
| PUT | `/classes/{id}` | Update class | Yes |
| DELETE | `/classes/{id}` | Delete class | Yes |
| POST | `/attendance` | Create attendance record | Yes |
| PUT | `/attendance/{id}` | Update attendance record | Yes |
| GET | `/attendance/{id}` | Get attendance by ID | Yes |
| GET | `/attendance/user` | Get attendance by user | Yes |
| GET | `/attendance/subject` | Get attendance by subject | Yes |
| GET | `/attendance/schedule` | Get attendance by schedule | Yes |
| GET | `/attendance/today` | Get today's attendance | Yes |
| GET | `/attendance/check-exists` | Check if attendance exists | Yes |
| POST | `/attendance/analytics/calculate` | Calculate user analytics | Yes |
| GET | `/attendance/analytics/user` | Get user analytics | Yes |
| GET | `/attendance/analytics/class` | Get class analytics | Yes |
| POST | `/attendance/reports/generate` | Generate attendance report | Yes |
| GET | `/attendance/reports/user` | Get user reports | Yes |
| GET | `/attendance/reports/{id}` | Get report by ID | Yes |
| DELETE | `/attendance/reports/{id}` | Delete report | Yes |
| POST | `/attendance/notifications` | Create notification | Yes |
| GET | `/attendance/notifications/user` | Get user notifications | Yes |
| PUT | `/attendance/notifications/mark-read` | Mark notification as read | Yes |
| PUT | `/attendance/notifications/mark-all-read` | Mark all notifications as read | Yes |
| GET | `/attendance/notifications/unread-count` | Get unread notification count | Yes |
| GET | `/schedule/analytics/user` | Get schedule analytics by user | Yes |
| GET | `/schedule/analytics/class` | Get schedule analytics by class | Yes |
| GET | `/schedule/analytics/subject` | Get schedule analytics by subject | Yes |
| GET | `/schedule/analytics/{id}` | Get schedule analytics by ID | Yes |
| POST | `/schedule/analytics/calculate` | Calculate schedule analytics | Yes |
| DELETE | `/schedule/analytics/{id}` | Delete schedule analytics | Yes |
| GET | `/schedule/reports/user` | Get schedule reports by user | Yes |
| GET | `/schedule/reports/{id}` | Get schedule report by ID | Yes |
| POST | `/schedule/reports/generate` | Generate schedule report | Yes |
| PUT | `/schedule/reports/{id}` | Update schedule report | Yes |
| DELETE | `/schedule/reports/{id}` | Delete schedule report | Yes |
| GET | `/schedule/utilization/room` | Get utilization by room | Yes |
| GET | `/schedule/utilization/day` | Get utilization by day | Yes |
| GET | `/schedule/utilization/time-slot` | Get utilization by time slot | Yes |
| POST | `/schedule/utilization/calculate` | Calculate utilization | Yes |
| GET | `/schedule/analytics/dashboard-stats` | Get dashboard stats | Yes |
| GET | `/schedule/analytics/class-performance` | Get class performance | Yes |
| GET | `/schedule/analytics/teacher-workload` | Get teacher workload | Yes |
| GET | `/schedule/analytics/room-efficiency` | Get room efficiency | Yes |
| GET | `/subjects` | Get all subjects | Yes |
| GET | `/subjects/teacher?teacher_id={id}` | Get subjects by teacher | Yes |
| GET | `/subjects/class?class_id={id}` | Get subjects by class | Yes |
| GET | `/subjects/{id}` | Get subject by ID | Yes |
| POST | `/subjects` | Create new subject | Yes |
| PUT | `/subjects/{id}` | Update subject | Yes |
| DELETE | `/subjects/{id}` | Delete subject | Yes |
| POST | `/subject/analytics/calculate` | Calculate subject analytics | Yes |
| GET | `/subject/analytics/date-range` | Get subject analytics by date range | Yes |
| GET | `/subject/analytics/class` | Get subject analytics by class | Yes |
| GET | `/subject/analytics/teacher` | Get subject analytics by teacher | Yes |
| GET | `/subject/analytics/dashboard-stats` | Get subject dashboard stats | Yes |
| GET | `/subject/analytics/performance-metrics` | Get subject performance metrics | Yes |
| POST | `/subject/analytics/batch` | Process batch subject analytics | Yes |
| GET | `/subject/analytics/export` | Export subject analytics data | Yes |
| POST | `/subject/reports/generate` | Generate subject report | Yes |
| GET | `/subject/reports/user` | Get subject reports by user | Yes |
| GET | `/subject/reports/{id}` | Get subject report by ID | Yes |
| DELETE | `/subject/reports/{id}` | Delete subject report | Yes |
| POST | `/subject/utilization/calculate` | Calculate subject utilization | Yes |
| GET | `/subject/utilization/date-range` | Get subject utilization by date range | Yes |
| GET | `/subject/utilization/class` | Get subject utilization by class | Yes |
| GET | `/subject/utilization/stats` | Get subject utilization stats | Yes |

---

## 1. Sign In dengan Email dan Password

Authenticate user menggunakan email dan password.

### Request

**Endpoint:** `POST /auth/signin`

**Headers:**

```
Content-Type: application/json
Accept: application/json
```

**Request Body:**

```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Sign in successful",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "507f1f77bcf86cd799439011",
    "email": "user@example.com",
    "name": "John Doe",
    "phone": "+6281234567890",
    "photo_url": "https://example.com/photo.jpg",
    "role": "user",
    "created_at": "2024-01-01T00:00:00.000Z",
    "updated_at": "2024-01-01T00:00:00.000Z"
  }
}
```

### Response Error (401 Unauthorized)

```json
{
  "success": false,
  "message": "Invalid email or password",
  "code": "invalid_email_or_password"
}
```

### Response Error (400 Bad Request)

```json
{
  "success": false,
  "message": "Validation error",
  "code": "validation_error",
  "errors": {
    "email": ["Email is required"],
    "password": ["Password is required"]
  }
}
```

---

## 2. Register User Baru

Mendaftarkan user baru dengan email dan password. Endpoint ini mendukung upload foto untuk face recognition.

### Request

**Endpoint:** `POST /auth/register`

**Headers (untuk JSON):**

```
Content-Type: application/json
Accept: application/json
```

**Headers (untuk upload foto):**

```
Content-Type: multipart/form-data
Accept: application/json
```

**Request Body (JSON - tanpa foto):**

```json
{
  "email": "newuser@example.com",
  "password": "securepassword123",
  "name": "Jane Doe",
  "phone": "+6281234567891"
}
```

**Request Body (Multipart Form Data - dengan foto):**

```
email: "newuser@example.com"
password: "securepassword123"
name: "Jane Doe"
phone: "+6281234567891"
photo: [binary file data]
```

**Field Descriptions:**
- `email` (string, required): Email user untuk login
- `password` (string, required): Password minimal 8 karakter
- `name` (string, required): Nama lengkap user
- `phone` (string, required): Nomor telepon user
- `photo` (file, required): Foto wajah user untuk face recognition. Format yang didukung: JPG, JPEG, PNG. Maksimal ukuran file: 5MB. Rekomendasi resolusi: 1024x1024px.

**Catatan:**
- Foto wajib diupload untuk keperluan face recognition saat absen
- Jika menggunakan multipart/form-data, semua field harus dikirim sebagai form field, dan foto dikirim sebagai file
- Jika tidak upload foto, endpoint tetap menerima request JSON, namun user tidak dapat menggunakan fitur face recognition

### Response Success (201 Created)

```json
{
  "success": true,
  "message": "Registration successful",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "507f1f77bcf86cd799439012",
    "email": "newuser@example.com",
    "name": "Jane Doe",
    "phone": "+6281234567891",
    "photo_url": "https://example.com/photos/profile_photo.jpg",
    "face_id": "face_1234567890abcdef",
    "role": "user",
    "created_at": "2024-01-01T00:00:00.000Z",
    "updated_at": "2024-01-01T00:00:00.000Z"
  }
}
```

**Response Fields:**
- `photo_url`: URL foto yang telah diupload dan diproses untuk face recognition
- `face_id`: ID face recognition yang dihasilkan dari foto yang diupload (jika foto tersedia)

### Response Error (409 Conflict)

```json
{
  "success": false,
  "message": "Email already registered",
  "code": "email_already_registered"
}
```

### Response Error (400 Bad Request)

```json
{
  "success": false,
  "message": "Validation error",
  "code": "validation_error",
  "errors": {
    "email": ["Email is invalid"],
    "password": ["Password must be at least 8 characters"],
    "name": ["Name is required"],
    "phone": ["Phone is required"],
    "photo": ["Photo is required for face recognition", "Invalid image format", "File size too large"]
  }
}
```

### Response Error (413 Payload Too Large)

```json
{
  "success": false,
  "message": "Photo file size exceeds maximum limit",
  "code": "file_too_large"
}
```

**Error Codes:**
- `validation_error`: Data yang dikirim tidak valid
- `file_too_large`: Ukuran file foto melebihi batas maksimal (5MB)
- `invalid_image_format`: Format file foto tidak didukung
- `face_detection_failed`: Wajah tidak terdeteksi pada foto yang diupload

---

## 3. Sign In dengan Face Recognition

Authenticate user menggunakan face ID yang sudah terdaftar.

### Request

**Endpoint:** `POST /auth/face-recognition`

**Headers:**

```
Content-Type: application/json
Accept: application/json
```

**Request Body:**

```json
{
  "face_id": "face_1234567890abcdef"
}
```

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Face recognition successful",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "507f1f77bcf86cd799439011",
    "email": "user@example.com",
    "name": "John Doe",
    "phone": "+6281234567890",
    "photo_url": "https://example.com/photo.jpg",
    "role": "user",
    "face_id": "face_1234567890abcdef",
    "created_at": "2024-01-01T00:00:00.000Z",
    "updated_at": "2024-01-01T00:00:00.000Z"
  }
}
```

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "User not found",
  "code": "user_not_found"
}
```

---

## 4. Sign In/Register dengan Google OAuth

Authenticate atau register user menggunakan Google OAuth.

### Request

**Endpoint:** `POST /auth/google`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <google_oauth_token>
```

**Request Body:**

```json
{
  "id_token": "google_id_token_here",
  "access_token": "google_access_token_here"
}
```

**Catatan:** Backend harus memvalidasi Google token dan mendapatkan user info dari Google API.

### Response Success (200 OK atau 201 Created)

```json
{
  "success": true,
  "message": "Google authentication successful",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "507f1f77bcf86cd799439013",
    "email": "user@gmail.com",
    "name": "Google User",
    "phone": "",
    "photo_url": "https://lh3.googleusercontent.com/...",
    "role": "user",
    "created_at": "2024-01-01T00:00:00.000Z",
    "updated_at": "2024-01-01T00:00:00.000Z"
  }
}
```

### Response Error (401 Unauthorized)

```json
{
  "success": false,
  "message": "Invalid Google token",
  "code": "invalid_google_token"
}
```

---

## 5. Sign Out

Sign out user dan invalidate token.

### Request

**Endpoint:** `POST /auth/signout`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Sign out successful"
}
```

### Response Error (401 Unauthorized)

```json
{
  "success": false,
  "message": "Unauthorized",
  "code": "unauthorized"
}
```

---

## 6. Get Current User

Mendapatkan informasi user yang sedang login.

### Request

**Endpoint:** `GET /auth/me`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

### Response Success (200 OK)

```json
{
  "success": true,
  "user": {
    "id": "507f1f77bcf86cd799439011",
    "email": "user@example.com",
    "name": "John Doe",
    "phone": "+6281234567890",
    "photo_url": "https://example.com/photo.jpg",
    "role": "user",
    "face_id": "face_1234567890abcdef",
    "created_at": "2024-01-01T00:00:00.000Z",
    "updated_at": "2024-01-01T00:00:00.000Z"
  }
}
```

### Response Error (401 Unauthorized)

```json
{
  "success": false,
  "message": "Unauthorized",
  "code": "unauthorized"
}
```

---

## 7. Get All Accounts

Mendapatkan daftar semua account yang aktif.

### Request

**Endpoint:** `GET /accounts`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters (Optional):**

- `type` (string, optional): Filter by account type (`teacher` atau `student`)
- `search` (string, optional): Search query untuk mencari account berdasarkan name, id, atau specialization

**Contoh dengan filter type:**

```
GET /accounts?type=teacher
```

**Contoh dengan search:**

```
GET /accounts?search=john
```

### Response Success (200 OK)

```json
{
  "success": true,
  "accounts": [
    {
      "id": "507f1f77bcf86cd799439011",
      "name": "John Doe",
      "role": "teacher",
      "type": "teacher",
      "status": "active",
      "image_url": "https://example.com/photo.jpg",
      "last_active": "2024-01-15T10:30:00.000Z",
      "specialization": "Mathematics",
      "email": "john@example.com",
      "phone": "+6281234567890",
      "created_at": "2024-01-01T00:00:00.000Z",
      "updated_at": "2024-01-15T10:30:00.000Z"
    },
    {
      "id": "507f1f77bcf86cd799439012",
      "name": "Jane Smith",
      "role": "student",
      "type": "student",
      "status": "active",
      "image_url": null,
      "last_active": "2024-01-14T15:20:00.000Z",
      "specialization": "10-A",
      "email": "jane@example.com",
      "phone": "+6281234567891",
      "created_at": "2024-01-02T00:00:00.000Z",
      "updated_at": "2024-01-14T15:20:00.000Z"
    }
  ]
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif:

```json
{
  "success": true,
  "data": [...]
}
```

### Response Error (401 Unauthorized)

```json
{
  "success": false,
  "message": "Unauthorized",
  "code": "unauthorized"
}
```

---

## 8. Get Account by ID

Mendapatkan informasi detail account berdasarkan ID.

### Request

**Endpoint:** `GET /accounts/{id}`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Account ID

### Response Success (200 OK)

```json
{
  "success": true,
  "account": {
    "id": "507f1f77bcf86cd799439011",
    "name": "John Doe",
    "role": "teacher",
    "type": "teacher",
    "status": "active",
    "image_url": "https://example.com/photo.jpg",
    "last_active": "2024-01-15T10:30:00.000Z",
    "specialization": "Mathematics",
    "email": "john@example.com",
    "phone": "+6281234567890",
    "created_at": "2024-01-01T00:00:00.000Z",
    "updated_at": "2024-01-15T10:30:00.000Z"
  }
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif:

```json
{
  "success": true,
  "data": {...}
}
```

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "Account not found",
  "code": "account_not_found"
}
```

---

## 9. Create Account

Membuat account baru.

### Request

**Endpoint:** `POST /accounts`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "name": "John Doe",
  "role": "teacher",
  "type": "teacher",
  "status": "active",
  "image_url": "https://example.com/photo.jpg",
  "last_active": "2024-01-15T10:30:00.000Z",
  "specialization": "Mathematics",
  "email": "john@example.com",
  "phone": "+6281234567890"
}
```

**Field Descriptions:**

- `name` (string, required): Nama account
- `role` (string, required): Role account (e.g., "teacher", "student")
- `type` (string, required): Type account (`teacher` atau `student`)
- `status` (string, required): Status account (`active` atau `inactive`)
- `image_url` (string, optional): URL foto profil
- `last_active` (string, ISO 8601, optional): Waktu terakhir aktif
- `specialization` (string, optional): Untuk teacher: subject, untuk student: class
- `email` (string, optional): Email account
- `phone` (string, optional): Nomor telepon

### Response Success (201 Created)

```json
{
  "success": true,
  "message": "Account created successfully",
  "account": {
    "id": "507f1f77bcf86cd799439011",
    "name": "John Doe",
    "role": "teacher",
    "type": "teacher",
    "status": "active",
    "image_url": "https://example.com/photo.jpg",
    "last_active": "2024-01-15T10:30:00.000Z",
    "specialization": "Mathematics",
    "email": "john@example.com",
    "phone": "+6281234567890",
    "created_at": "2024-01-15T10:30:00.000Z",
    "updated_at": "2024-01-15T10:30:00.000Z"
  }
}
```

### Response Error (400 Bad Request)

```json
{
  "success": false,
  "message": "Validation error",
  "code": "validation_error",
  "errors": {
    "name": ["Name is required"],
    "type": ["Type must be either 'teacher' or 'student'"],
    "status": ["Status must be either 'active' or 'inactive'"]
  }
}
```

### Response Error (409 Conflict)

```json
{
  "success": false,
  "message": "Account with this email already exists",
  "code": "email_already_exists"
}
```

---

## 10. Update Account

Memperbarui informasi account yang sudah ada.

### Request

**Endpoint:** `PUT /accounts/{id}`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Account ID

**Request Body:**

```json
{
  "name": "John Doe Updated",
  "specialization": "Physics",
  "email": "john.updated@example.com",
  "phone": "+6281234567899",
  "status": "active"
}
```

**Catatan:** Semua field dalam request body adalah optional. Hanya field yang dikirim yang akan diupdate.

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Account updated successfully",
  "account": {
    "id": "507f1f77bcf86cd799439011",
    "name": "John Doe Updated",
    "role": "teacher",
    "type": "teacher",
    "status": "active",
    "image_url": "https://example.com/photo.jpg",
    "last_active": "2024-01-15T10:30:00.000Z",
    "specialization": "Physics",
    "email": "john.updated@example.com",
    "phone": "+6281234567899",
    "created_at": "2024-01-01T00:00:00.000Z",
    "updated_at": "2024-01-15T11:00:00.000Z"
  }
}
```

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "Account not found",
  "code": "account_not_found"
}
```

### Response Error (400 Bad Request)

```json
{
  "success": false,
  "message": "Validation error",
  "code": "validation_error",
  "errors": {
    "email": ["Email is invalid"],
    "status": ["Status must be either 'active' or 'inactive'"]
  }
}
```

---

## 11. Delete Account

Menghapus account (soft delete dengan mengubah status menjadi inactive).

### Request

**Endpoint:** `DELETE /accounts/{id}`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Account ID

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Account deleted successfully"
}
```

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "Account not found",
  "code": "account_not_found"
}
```

**Catatan:** Implementasi backend bisa menggunakan soft delete (mengubah `status` menjadi `inactive` atau `is_active` menjadi `false`) atau hard delete. Disarankan menggunakan soft delete untuk menjaga data integrity.

---

## 12. Get Account Statistics

Mendapatkan statistik account (total teachers, students, active accounts, dll).

### Request

**Endpoint:** `GET /accounts/stats`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

### Response Success (200 OK)

```json
{
  "success": true,
  "stats": {
    "totalTeachers": 25,
    "totalStudents": 150,
    "totalActive": 175,
    "totalAccounts": 175
  }
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif:

```json
{
  "success": true,
  "data": {
    "totalTeachers": 25,
    "totalStudents": 150,
    "totalActive": 175,
    "totalAccounts": 175
  }
}
```

### Response Error (401 Unauthorized)

```json
{
  "success": false,
  "message": "Unauthorized",
  "code": "unauthorized"
}
```

---

## Class Management API Endpoints

Semua endpoint class management memerlukan autentikasi (Bearer Token).

---

## 13. Get All Classes

Mendapatkan daftar semua class yang aktif.

### Request

**Endpoint:** `GET /classes`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

### Response Success (200 OK)

```json
{
  "success": true,
  "classes": [
    {
      "id": "507f1f77bcf86cd799439011",
      "name": "10-A",
      "code": "10A-2024",
      "description": "Kelas 10-A Semester Ganjil 2024/2025",
      "academic_year": "2024/2025",
      "semester": "Ganjil",
      "max_students": 30,
      "is_active": true,
      "created_at": "2024-01-01T00:00:00.000Z",
      "updated_at": "2024-01-01T00:00:00.000Z"
    },
    {
      "id": "507f1f77bcf86cd799439012",
      "name": "10-B",
      "code": "10B-2024",
      "description": "Kelas 10-B Semester Ganjil 2024/2025",
      "academic_year": "2024/2025",
      "semester": "Ganjil",
      "max_students": 30,
      "is_active": true,
      "created_at": "2024-01-01T00:00:00.000Z",
      "updated_at": "2024-01-01T00:00:00.000Z"
    }
  ]
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif:

```json
{
  "success": true,
  "data": [...]
}
```

### Response Error (401 Unauthorized)

```json
{
  "success": false,
  "message": "Unauthorized",
  "code": "unauthorized"
}
```

---

## 14. Get Classes by Academic Year

Mendapatkan daftar class berdasarkan tahun akademik.

### Request

**Endpoint:** `GET /classes/academic-year`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `academic_year` (string, required): Tahun akademik (e.g., "2024/2025")

**Contoh:**

```
GET /classes/academic-year?academic_year=2024/2025
```

### Response Success (200 OK)

```json
{
  "success": true,
  "classes": [
    {
      "id": "507f1f77bcf86cd799439011",
      "name": "10-A",
      "code": "10A-2024",
      "description": "Kelas 10-A Semester Ganjil 2024/2025",
      "academic_year": "2024/2025",
      "semester": "Ganjil",
      "max_students": 30,
      "is_active": true,
      "created_at": "2024-01-01T00:00:00.000Z",
      "updated_at": "2024-01-01T00:00:00.000Z"
    }
  ]
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif.

### Response Error (401 Unauthorized)

```json
{
  "success": false,
  "message": "Unauthorized",
  "code": "unauthorized"
}
```

---

## 15. Get Classes by Semester

Mendapatkan daftar class berdasarkan semester.

### Request

**Endpoint:** `GET /classes/semester`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `semester` (string, required): Semester (e.g., "Ganjil", "Genap")

**Contoh:**

```
GET /classes/semester?semester=Ganjil
```

### Response Success (200 OK)

```json
{
  "success": true,
  "classes": [
    {
      "id": "507f1f77bcf86cd799439011",
      "name": "10-A",
      "code": "10A-2024",
      "description": "Kelas 10-A Semester Ganjil 2024/2025",
      "academic_year": "2024/2025",
      "semester": "Ganjil",
      "max_students": 30,
      "is_active": true,
      "created_at": "2024-01-01T00:00:00.000Z",
      "updated_at": "2024-01-01T00:00:00.000Z"
    }
  ]
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif.

### Response Error (401 Unauthorized)

```json
{
  "success": false,
  "message": "Unauthorized",
  "code": "unauthorized"
}
```

---

## 16. Get Class by ID

Mendapatkan informasi detail class berdasarkan ID.

### Request

**Endpoint:** `GET /classes/{id}`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Class ID

### Response Success (200 OK)

```json
{
  "success": true,
  "class": {
    "id": "507f1f77bcf86cd799439011",
    "name": "10-A",
    "code": "10A-2024",
    "description": "Kelas 10-A Semester Ganjil 2024/2025",
    "academic_year": "2024/2025",
    "semester": "Ganjil",
    "max_students": 30,
    "is_active": true,
    "created_at": "2024-01-01T00:00:00.000Z",
    "updated_at": "2024-01-01T00:00:00.000Z"
  }
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif:

```json
{
  "success": true,
  "data": {...}
}
```

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "Class not found",
  "code": "class_not_found"
}
```

---

## 17. Create Class

Membuat class baru.

### Request

**Endpoint:** `POST /classes`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "name": "10-A",
  "code": "10A-2024",
  "description": "Kelas 10-A Semester Ganjil 2024/2025",
  "academic_year": "2024/2025",
  "semester": "Ganjil",
  "max_students": 30
}
```

**Field Descriptions:**

- `name` (string, required): Nama class
- `code` (string, required): Kode class (harus unik)
- `description` (string, required): Deskripsi class
- `academic_year` (string, required): Tahun akademik
- `semester` (string, required): Semester (e.g., "Ganjil", "Genap")
- `max_students` (number, required): Maksimal jumlah siswa

### Response Success (201 Created)

```json
{
  "success": true,
  "message": "Class created successfully",
  "class": {
    "id": "507f1f77bcf86cd799439011",
    "name": "10-A",
    "code": "10A-2024",
    "description": "Kelas 10-A Semester Ganjil 2024/2025",
    "academic_year": "2024/2025",
    "semester": "Ganjil",
    "max_students": 30,
    "is_active": true,
    "created_at": "2024-01-15T10:30:00.000Z",
    "updated_at": "2024-01-15T10:30:00.000Z"
  }
}
```

### Response Error (400 Bad Request)

```json
{
  "success": false,
  "message": "Validation error",
  "code": "validation_error",
  "errors": {
    "name": ["Name is required"],
    "code": ["Code is required"],
    "academic_year": ["Academic year is required"],
    "semester": ["Semester is required"],
    "max_students": ["Max students must be a positive number"]
  }
}
```

### Response Error (409 Conflict)

```json
{
  "success": false,
  "message": "Class code already exists",
  "code": "class_code_already_exists"
}
```

---

## 18. Update Class

Memperbarui informasi class yang sudah ada.

### Request

**Endpoint:** `PUT /classes/{id}`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Class ID

**Request Body:**

```json
{
  "name": "10-A Updated",
  "description": "Updated description",
  "max_students": 35,
  "is_active": true
}
```

**Catatan:** Semua field dalam request body adalah optional. Hanya field yang dikirim yang akan diupdate.

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Class updated successfully",
  "class": {
    "id": "507f1f77bcf86cd799439011",
    "name": "10-A Updated",
    "code": "10A-2024",
    "description": "Updated description",
    "academic_year": "2024/2025",
    "semester": "Ganjil",
    "max_students": 35,
    "is_active": true,
    "created_at": "2024-01-01T00:00:00.000Z",
    "updated_at": "2024-01-15T11:00:00.000Z"
  }
}
```

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "Class not found",
  "code": "class_not_found"
}
```

### Response Error (400 Bad Request)

```json
{
  "success": false,
  "message": "Validation error",
  "code": "validation_error",
  "errors": {
    "max_students": ["Max students must be a positive number"],
    "is_active": ["Is active must be a boolean"]
  }
}
```

---

## 19. Delete Class

Menghapus class (soft delete dengan mengubah `is_active` menjadi `false`).

### Request

**Endpoint:** `DELETE /classes/{id}`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Class ID

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Class deleted successfully"
}
```

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "Class not found",
  "code": "class_not_found"
}
```

**Catatan:** Implementasi backend disarankan menggunakan soft delete (mengubah `is_active` menjadi `false`) untuk menjaga data integrity.

---

## Subject Management API Endpoints

Semua endpoint subject management memerlukan autentikasi (Bearer Token).

---

## 87. Get All Subjects

Mendapatkan daftar semua subject yang aktif.

### Request

**Endpoint:** `GET /subjects`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

### Response Success (200 OK)

```json
{
  "success": true,
  "subjects": [
    {
      "id": "507f1f77bcf86cd799439011",
      "name": "Mathematics",
      "code": "MATH-101",
      "description": "Basic Mathematics for Grade 10",
      "teacher_id": "507f1f77bcf86cd799439013",
      "class_id": "507f1f77bcf86cd799439014",
      "credits": 3,
      "semester": "Ganjil",
      "academic_year": "2024/2025",
      "is_active": true,
      "created_at": "2024-01-01T00:00:00.000Z",
      "updated_at": "2024-01-01T00:00:00.000Z"
    },
    {
      "id": "507f1f77bcf86cd799439012",
      "name": "Physics",
      "code": "PHY-101",
      "description": "Basic Physics for Grade 10",
      "teacher_id": "507f1f77bcf86cd799439015",
      "class_id": "507f1f77bcf86cd799439014",
      "credits": 3,
      "semester": "Ganjil",
      "academic_year": "2024/2025",
      "is_active": true,
      "created_at": "2024-01-01T00:00:00.000Z",
      "updated_at": "2024-01-01T00:00:00.000Z"
    }
  ]
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif:

```json
{
  "success": true,
  "data": [...]
}
```

### Response Error (401 Unauthorized)

```json
{
  "success": false,
  "message": "Unauthorized",
  "code": "unauthorized"
}
```

---

## 88. Get Subjects by Teacher

Mendapatkan daftar subject berdasarkan teacher ID.

### Request

**Endpoint:** `GET /subjects/teacher`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `teacher_id` (string, required): Teacher ID

**Contoh:**

```
GET /subjects/teacher?teacher_id=507f1f77bcf86cd799439013
```

### Response Success (200 OK)

```json
{
  "success": true,
  "subjects": [
    {
      "id": "507f1f77bcf86cd799439011",
      "name": "Mathematics",
      "code": "MATH-101",
      "description": "Basic Mathematics for Grade 10",
      "teacher_id": "507f1f77bcf86cd799439013",
      "class_id": "507f1f77bcf86cd799439014",
      "credits": 3,
      "semester": "Ganjil",
      "academic_year": "2024/2025",
      "is_active": true,
      "created_at": "2024-01-01T00:00:00.000Z",
      "updated_at": "2024-01-01T00:00:00.000Z"
    }
  ]
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif.

### Response Error (401 Unauthorized)

```json
{
  "success": false,
  "message": "Unauthorized",
  "code": "unauthorized"
}
```

---

## 89. Get Subjects by Class

Mendapatkan daftar subject berdasarkan class ID.

### Request

**Endpoint:** `GET /subjects/class`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `class_id` (string, required): Class ID

**Contoh:**

```
GET /subjects/class?class_id=507f1f77bcf86cd799439014
```

### Response Success (200 OK)

```json
{
  "success": true,
  "subjects": [
    {
      "id": "507f1f77bcf86cd799439011",
      "name": "Mathematics",
      "code": "MATH-101",
      "description": "Basic Mathematics for Grade 10",
      "teacher_id": "507f1f77bcf86cd799439013",
      "class_id": "507f1f77bcf86cd799439014",
      "credits": 3,
      "semester": "Ganjil",
      "academic_year": "2024/2025",
      "is_active": true,
      "created_at": "2024-01-01T00:00:00.000Z",
      "updated_at": "2024-01-01T00:00:00.000Z"
    }
  ]
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif.

### Response Error (401 Unauthorized)

```json
{
  "success": false,
  "message": "Unauthorized",
  "code": "unauthorized"
}
```

---

## 90. Get Subject by ID

Mendapatkan informasi detail subject berdasarkan ID.

### Request

**Endpoint:** `GET /subjects/{id}`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Subject ID

### Response Success (200 OK)

```json
{
  "success": true,
  "subject": {
    "id": "507f1f77bcf86cd799439011",
    "name": "Mathematics",
    "code": "MATH-101",
    "description": "Basic Mathematics for Grade 10",
    "teacher_id": "507f1f77bcf86cd799439013",
    "class_id": "507f1f77bcf86cd799439014",
    "credits": 3,
    "semester": "Ganjil",
    "academic_year": "2024/2025",
    "is_active": true,
    "created_at": "2024-01-01T00:00:00.000Z",
    "updated_at": "2024-01-01T00:00:00.000Z"
  }
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif:

```json
{
  "success": true,
  "data": {...}
}
```

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "Subject not found",
  "code": "subject_not_found"
}
```

---

## 91. Create Subject

Membuat subject baru.

### Request

**Endpoint:** `POST /subjects`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "name": "Mathematics",
  "code": "MATH-101",
  "description": "Basic Mathematics for Grade 10",
  "teacher_id": "507f1f77bcf86cd799439013",
  "class_id": "507f1f77bcf86cd799439014",
  "credits": 3,
  "semester": "Ganjil",
  "academic_year": "2024/2025"
}
```

**Field Descriptions:**

- `name` (string, required): Nama subject/mata pelajaran
- `code` (string, required): Kode subject (harus unik)
- `description` (string, required): Deskripsi subject
- `teacher_id` (string, required): ID teacher/guru
- `class_id` (string, required): ID class/kelas
- `credits` (number, required): Jumlah SKS/credits
- `semester` (string, required): Semester (e.g., "Ganjil", "Genap")
- `academic_year` (string, required): Tahun akademik (e.g., "2024/2025")

### Response Success (201 Created)

```json
{
  "success": true,
  "message": "Subject created successfully",
  "subject": {
    "id": "507f1f77bcf86cd799439011",
    "name": "Mathematics",
    "code": "MATH-101",
    "description": "Basic Mathematics for Grade 10",
    "teacher_id": "507f1f77bcf86cd799439013",
    "class_id": "507f1f77bcf86cd799439014",
    "credits": 3,
    "semester": "Ganjil",
    "academic_year": "2024/2025",
    "is_active": true,
    "created_at": "2024-01-15T10:30:00.000Z",
    "updated_at": "2024-01-15T10:30:00.000Z"
  }
}
```

### Response Error (400 Bad Request)

```json
{
  "success": false,
  "message": "Validation error",
  "code": "validation_error",
  "errors": {
    "name": ["Name is required"],
    "code": ["Code is required"],
    "teacher_id": ["Teacher ID is required"],
    "class_id": ["Class ID is required"],
    "credits": ["Credits must be a positive number"],
    "semester": ["Semester is required"],
    "academic_year": ["Academic year is required"]
  }
}
```

### Response Error (409 Conflict)

```json
{
  "success": false,
  "message": "Subject code already exists",
  "code": "subject_code_already_exists"
}
```

---

## 92. Update Subject

Memperbarui informasi subject yang sudah ada.

### Request

**Endpoint:** `PUT /subjects/{id}`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Subject ID

**Request Body:**

```json
{
  "name": "Advanced Mathematics",
  "description": "Updated description",
  "credits": 4,
  "is_active": true
}
```

**Catatan:** Semua field dalam request body adalah optional. Hanya field yang dikirim yang akan diupdate.

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Subject updated successfully",
  "subject": {
    "id": "507f1f77bcf86cd799439011",
    "name": "Advanced Mathematics",
    "code": "MATH-101",
    "description": "Updated description",
    "teacher_id": "507f1f77bcf86cd799439013",
    "class_id": "507f1f77bcf86cd799439014",
    "credits": 4,
    "semester": "Ganjil",
    "academic_year": "2024/2025",
    "is_active": true,
    "created_at": "2024-01-01T00:00:00.000Z",
    "updated_at": "2024-01-15T11:00:00.000Z"
  }
}
```

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "Subject not found",
  "code": "subject_not_found"
}
```

### Response Error (400 Bad Request)

```json
{
  "success": false,
  "message": "Validation error",
  "code": "validation_error",
  "errors": {
    "credits": ["Credits must be a positive number"],
    "is_active": ["Is active must be a boolean"]
  }
}
```

---

## 93. Delete Subject

Menghapus subject (soft delete dengan mengubah `is_active` menjadi `false`).

### Request

**Endpoint:** `DELETE /subjects/{id}`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Subject ID

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Subject deleted successfully"
}
```

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "Subject not found",
  "code": "subject_not_found"
}
```

**Catatan:** Implementasi backend disarankan menggunakan soft delete (mengubah `is_active` menjadi `false`) untuk menjaga data integrity.

---

## Subject Object Schema

```json
{
  "id": "string (required)",
  "name": "string (required)",
  "code": "string (required, unique)",
  "description": "string (required)",
  "teacher_id": "string (required)",
  "class_id": "string (required)",
  "credits": "number (required, positive integer)",
  "semester": "string (required, enum: 'Ganjil' | 'Genap')",
  "academic_year": "string (required, format: 'YYYY/YYYY')",
  "is_active": "boolean (required, default: true)",
  "created_at": "string (ISO 8601 datetime, required)",
  "updated_at": "string (ISO 8601 datetime, required)"
}
```

### Subject Semester Values

- `Ganjil` - Semester ganjil (semester 1)
- `Genap` - Semester genap (semester 2)

### Subject Status

- `is_active: true` - Subject aktif
- `is_active: false` - Subject tidak aktif (soft deleted)

---

## Notes untuk Backend Developer - Subject Management API

1. **Subject Management**:
   - Semua endpoint subject management memerlukan autentikasi (Bearer Token)
   - Endpoint `/subjects` mengembalikan hanya subject dengan `is_active: true` secara default
   - Endpoint `/subjects/teacher` dan `/subjects/class` mendukung query parameters untuk filtering
   - Response untuk list subjects bisa menggunakan format `subjects` atau `data` sebagai key untuk array
   - Response untuk single subject bisa menggunakan format `subject` atau `data` sebagai key untuk object
   - Delete subject disarankan menggunakan soft delete (mengubah `is_active` menjadi `false`) untuk menjaga data integrity
   - Subject code (`code` field) harus unik di seluruh sistem
   - Timestamps (`created_at`, `updated_at`) harus dalam format ISO 8601
   - Semester harus salah satu dari: "Ganjil" atau "Genap" (case-sensitive)
   - Academic year format disarankan: "YYYY/YYYY" (e.g., "2024/2025")
   - Credits harus berupa number positif (minimal 1)
   - Backend harus memvalidasi bahwa `teacher_id` dan `class_id` adalah ID yang valid dan ada di database
   - Sorting: Subjects harus di-sort berdasarkan `name` (ascending) secara default

2. **Error Handling**:
   - Semua error response harus mengikuti format standar dengan `success: false`, `message`, dan `code`
   - 404 Not Found untuk subject yang tidak ditemukan
   - 400 Bad Request untuk request yang tidak valid
   - 401 Unauthorized untuk request tanpa autentikasi atau token expired
   - 409 Conflict untuk subject code yang sudah ada

3. **Validation**:
   - Name: Required, minimum 3 karakter
   - Code: Required, harus unik, format alphanumeric dengan dash atau underscore (e.g., "MATH-101")
   - Description: Required, minimum 10 karakter
   - Teacher ID: Required, harus valid teacher ID
   - Class ID: Required, harus valid class ID
   - Credits: Required, integer positif (minimal 1, maksimal biasanya 6)
   - Semester: Required, harus "Ganjil" atau "Genap"
   - Academic Year: Required, format "YYYY/YYYY"

---

## Schedule Management API Endpoints

Semua endpoint schedule management memerlukan autentikasi (Bearer Token).

---

## 20. Get All Schedules

Mendapatkan daftar semua schedule yang aktif.

### Request

**Endpoint:** `GET /schedules`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

### Response Success (200 OK)

```json
{
  "success": true,
  "schedules": [
    {
      "id": "507f1f77bcf86cd799439011",
      "subject_id": "507f1f77bcf86cd799439012",
      "teacher_id": "507f1f77bcf86cd799439013",
      "class_id": "507f1f77bcf86cd799439014",
      "day_of_week": "monday",
      "start_time": "08:00",
      "end_time": "09:30",
      "room": "A-101",
      "type": "regular",
      "is_active": true,
      "created_at": "2024-01-01T00:00:00.000Z",
      "updated_at": "2024-01-01T00:00:00.000Z"
    }
  ]
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif:

```json
{
  "success": true,
  "data": [...]
}
```

### Response Error (401 Unauthorized)

```json
{
  "success": false,
  "message": "Unauthorized",
  "code": "unauthorized"
}
```

---

## 21. Get Schedules by Subject

Mendapatkan daftar schedule berdasarkan subject ID.

### Request

**Endpoint:** `GET /schedules/subject`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `subject_id` (string, required): Subject ID

**Contoh:**

```
GET /schedules/subject?subject_id=507f1f77bcf86cd799439012
```

### Response Success (200 OK)

```json
{
  "success": true,
  "schedules": [
    {
      "id": "507f1f77bcf86cd799439011",
      "subject_id": "507f1f77bcf86cd799439012",
      "teacher_id": "507f1f77bcf86cd799439013",
      "class_id": "507f1f77bcf86cd799439014",
      "day_of_week": "monday",
      "start_time": "08:00",
      "end_time": "09:30",
      "room": "A-101",
      "type": "regular",
      "is_active": true,
      "created_at": "2024-01-01T00:00:00.000Z",
      "updated_at": "2024-01-01T00:00:00.000Z"
    }
  ]
}
```

---

## 22. Get Schedules by Teacher

Mendapatkan daftar schedule berdasarkan teacher ID.

### Request

**Endpoint:** `GET /schedules/teacher`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `teacher_id` (string, required): Teacher ID

**Contoh:**

```
GET /schedules/teacher?teacher_id=507f1f77bcf86cd799439013
```

### Response Success (200 OK)

```json
{
  "success": true,
  "schedules": [...]
}
```

---

## 23. Get Schedules by Class

Mendapatkan daftar schedule berdasarkan class ID.

### Request

**Endpoint:** `GET /schedules/class`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `class_id` (string, required): Class ID

**Contoh:**

```
GET /schedules/class?class_id=507f1f77bcf86cd799439014
```

### Response Success (200 OK)

```json
{
  "success": true,
  "schedules": [...]
}
```

---

## 24. Get Schedules by Day

Mendapatkan daftar schedule berdasarkan hari dalam seminggu.

### Request

**Endpoint:** `GET /schedules/day`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `day_of_week` (string, required): Hari dalam seminggu (e.g., "monday", "tuesday", "wednesday", "thursday", "friday", "saturday", "sunday")

**Contoh:**

```
GET /schedules/day?day_of_week=monday
```

### Response Success (200 OK)

```json
{
  "success": true,
  "schedules": [...]
}
```

---

## 25. Get Today's Schedules

Mendapatkan daftar schedule untuk hari ini.

### Request

**Endpoint:** `GET /schedules/today`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

### Response Success (200 OK)

```json
{
  "success": true,
  "schedules": [
    {
      "id": "507f1f77bcf86cd799439011",
      "subject_id": "507f1f77bcf86cd799439012",
      "teacher_id": "507f1f77bcf86cd799439013",
      "class_id": "507f1f77bcf86cd799439014",
      "day_of_week": "monday",
      "start_time": "08:00",
      "end_time": "09:30",
      "room": "A-101",
      "type": "regular",
      "is_active": true,
      "created_at": "2024-01-01T00:00:00.000Z",
      "updated_at": "2024-01-01T00:00:00.000Z"
    }
  ]
}
```

---

## 26. Get Current Active Schedule

Mendapatkan schedule yang sedang aktif atau yang akan datang untuk user tertentu.

### Request

**Endpoint:** `GET /schedules/current-active`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID

**Contoh:**

```
GET /schedules/current-active?user_id=507f1f77bcf86cd799439011
```

### Response Success (200 OK)

```json
{
  "success": true,
  "schedule": {
    "schedule_id": "507f1f77bcf86cd799439011",
    "subject_id": "507f1f77bcf86cd799439012",
    "subject_name": "Mathematics",
    "subject_code": "MATH-101",
    "class_id": "507f1f77bcf86cd799439014",
    "class_name": "10-A",
    "class_code": "10A-2024",
    "teacher_id": "507f1f77bcf86cd799439013",
    "teacher_name": "John Doe",
    "day_of_week": "monday",
    "start_time": "08:00",
    "end_time": "09:30",
    "room": "A-101",
    "type": "regular",
    "is_currently_active": true,
    "status": "ongoing",
    "next_start_time": null,
    "next_end_time": null,
    "next_subject_name": null,
    "next_class_name": null,
    "next_room": null
  }
}
```

**Jika tidak ada schedule aktif, akan mengembalikan schedule berikutnya:**

```json
{
  "success": true,
  "schedule": {
    "schedule_id": "507f1f77bcf86cd799439015",
    "subject_id": "507f1f77bcf86cd799439016",
    "subject_name": "Physics",
    "subject_code": "PHY-101",
    "class_id": "507f1f77bcf86cd799439014",
    "class_name": "10-A",
    "class_code": "10A-2024",
    "teacher_id": "507f1f77bcf86cd799439017",
    "teacher_name": "Jane Smith",
    "day_of_week": "monday",
    "start_time": "10:00",
    "end_time": "11:30",
    "room": "B-202",
    "type": "regular",
    "is_currently_active": false,
    "status": "upcoming",
    "next_start_time": "2024-01-15T10:00:00.000Z",
    "next_end_time": "2024-01-15T11:30:00.000Z",
    "next_subject_name": "Physics",
    "next_class_name": "10-A",
    "next_room": "B-202"
  }
}
```

---

## 27. Get Schedule by ID

Mendapatkan informasi detail schedule berdasarkan ID.

### Request

**Endpoint:** `GET /schedules/{id}`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Schedule ID

### Response Success (200 OK)

```json
{
  "success": true,
  "schedule": {
    "id": "507f1f77bcf86cd799439011",
    "subject_id": "507f1f77bcf86cd799439012",
    "teacher_id": "507f1f77bcf86cd799439013",
    "class_id": "507f1f77bcf86cd799439014",
    "day_of_week": "monday",
    "start_time": "08:00",
    "end_time": "09:30",
    "room": "A-101",
    "type": "regular",
    "is_active": true,
    "created_at": "2024-01-01T00:00:00.000Z",
    "updated_at": "2024-01-01T00:00:00.000Z"
  }
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif:

```json
{
  "success": true,
  "data": {...}
}
```

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "Schedule not found",
  "code": "schedule_not_found"
}
```

---

## 28. Create Schedule

Membuat schedule baru.

### Request

**Endpoint:** `POST /schedules`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "subject_id": "507f1f77bcf86cd799439012",
  "teacher_id": "507f1f77bcf86cd799439013",
  "class_id": "507f1f77bcf86cd799439014",
  "day_of_week": "monday",
  "start_time": "08:00",
  "end_time": "09:30",
  "room": "A-101",
  "type": "regular"
}
```

**Field Descriptions:**

- `subject_id` (string, required): ID subject/mata pelajaran
- `teacher_id` (string, required): ID teacher/guru
- `class_id` (string, required): ID class/kelas
- `day_of_week` (string, required): Hari dalam seminggu (`monday`, `tuesday`, `wednesday`, `thursday`, `friday`, `saturday`, `sunday`)
- `start_time` (string, required): Waktu mulai (format: `HH:mm`, e.g., "08:00")
- `end_time` (string, required): Waktu selesai (format: `HH:mm`, e.g., "09:30")
- `room` (string, required): Ruangan
- `type` (string, required): Tipe schedule (`regular`, `lab`, `tutorial`, `exam`, dll)

### Response Success (201 Created)

```json
{
  "success": true,
  "message": "Schedule created successfully",
  "schedule": {
    "id": "507f1f77bcf86cd799439011",
    "subject_id": "507f1f77bcf86cd799439012",
    "teacher_id": "507f1f77bcf86cd799439013",
    "class_id": "507f1f77bcf86cd799439014",
    "day_of_week": "monday",
    "start_time": "08:00",
    "end_time": "09:30",
    "room": "A-101",
    "type": "regular",
    "is_active": true,
    "created_at": "2024-01-15T10:30:00.000Z",
    "updated_at": "2024-01-15T10:30:00.000Z"
  }
}
```

### Response Error (400 Bad Request)

```json
{
  "success": false,
  "message": "Validation error",
  "code": "validation_error",
  "errors": {
    "subject_id": ["Subject ID is required"],
    "teacher_id": ["Teacher ID is required"],
    "class_id": ["Class ID is required"],
    "day_of_week": ["Day of week is required"],
    "start_time": ["Start time is required"],
    "end_time": ["End time is required"],
    "room": ["Room is required"],
    "type": ["Type is required"]
  }
}
```

### Response Error (409 Conflict)

```json
{
  "success": false,
  "message": "Schedule conflict: overlapping time slots",
  "code": "schedule_conflict"
}
```

---

## 29. Update Schedule

Memperbarui informasi schedule yang sudah ada.

### Request

**Endpoint:** `PUT /schedules/{id}`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Schedule ID

**Request Body:**

```json
{
  "day_of_week": "tuesday",
  "start_time": "09:00",
  "end_time": "10:30",
  "room": "B-202",
  "is_active": true
}
```

**Catatan:** Semua field dalam request body adalah optional. Hanya field yang dikirim yang akan diupdate.

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Schedule updated successfully",
  "schedule": {
    "id": "507f1f77bcf86cd799439011",
    "subject_id": "507f1f77bcf86cd799439012",
    "teacher_id": "507f1f77bcf86cd799439013",
    "class_id": "507f1f77bcf86cd799439014",
    "day_of_week": "tuesday",
    "start_time": "09:00",
    "end_time": "10:30",
    "room": "B-202",
    "type": "regular",
    "is_active": true,
    "created_at": "2024-01-01T00:00:00.000Z",
    "updated_at": "2024-01-15T11:00:00.000Z"
  }
}
```

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "Schedule not found",
  "code": "schedule_not_found"
}
```

### Response Error (400 Bad Request)

```json
{
  "success": false,
  "message": "Validation error",
  "code": "validation_error",
  "errors": {
    "start_time": ["Start time must be before end time"],
    "day_of_week": ["Day of week must be a valid day"]
  }
}
```

---

## 30. Delete Schedule

Menghapus schedule (soft delete dengan mengubah `is_active` menjadi `false`).

### Request

**Endpoint:** `DELETE /schedules/{id}`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Schedule ID

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Schedule deleted successfully"
}
```

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "Schedule not found",
  "code": "schedule_not_found"
}
```

**Catatan:** Implementasi backend disarankan menggunakan soft delete (mengubah `is_active` menjadi `false`) untuk menjaga data integrity.

---

## Schedule Object Schema

```json
{
  "id": "string (required)",
  "subject_id": "string (required)",
  "teacher_id": "string (required)",
  "class_id": "string (required)",
  "day_of_week": "string (required, enum: 'monday' | 'tuesday' | 'wednesday' | 'thursday' | 'friday' | 'saturday' | 'sunday')",
  "start_time": "string (required, format: HH:mm)",
  "end_time": "string (required, format: HH:mm)",
  "room": "string (required)",
  "type": "string (required, enum: 'regular' | 'lab' | 'tutorial' | 'exam' | 'other')",
  "is_active": "boolean (required, default: true)",
  "created_at": "string (ISO 8601 datetime, required)",
  "updated_at": "string (ISO 8601 datetime, required)"
}
```

### Schedule Day of Week Values

- `monday` - Senin
- `tuesday` - Selasa
- `wednesday` - Rabu
- `thursday` - Kamis
- `friday` - Jumat
- `saturday` - Sabtu
- `sunday` - Minggu

### Schedule Type Values

- `regular` - Jadwal regular/kuliah biasa
- `lab` - Praktikum
- `tutorial` - Tutorial
- `exam` - Ujian
- `other` - Lainnya

### Schedule Status

- `is_active: true` - Schedule aktif
- `is_active: false` - Schedule tidak aktif (soft deleted)

---

## Notes untuk Backend Developer - Schedule Management API

1. **Schedule Management**:
   - Semua endpoint schedule management memerlukan autentikasi (Bearer Token)
   - Endpoint `/schedules` mengembalikan hanya schedule dengan `is_active: true` secara default
   - Endpoint `/schedules/subject`, `/schedules/teacher`, `/schedules/class`, dan `/schedules/day` mendukung query parameters untuk filtering
   - Response untuk list schedules bisa menggunakan format `schedules` atau `data` sebagai key untuk array
   - Response untuk single schedule bisa menggunakan format `schedule` atau `data` sebagai key untuk object
   - Delete schedule disarankan menggunakan soft delete (mengubah `is_active` menjadi `false`) untuk menjaga data integrity
   - Schedule ID harus unik di seluruh sistem
   - Timestamps (`created_at`, `updated_at`) harus dalam format ISO 8601
   - Day of week harus lowercase (e.g., "monday", "tuesday")
   - Time format untuk `start_time` dan `end_time` adalah `HH:mm` (24-hour format, e.g., "08:00", "14:30")
   - Type harus salah satu dari: "regular", "lab", "tutorial", "exam", atau "other"
   - Backend harus memvalidasi bahwa `start_time` < `end_time`
   - Backend harus memvalidasi tidak ada konflik schedule (overlapping time slots) untuk teacher, class, atau room yang sama pada hari yang sama
   - Endpoint `/schedules/today` harus mengembalikan schedule untuk hari ini berdasarkan server time
   - Endpoint `/schedules/current-active` harus:
     - Mengembalikan schedule yang sedang berlangsung (current time berada di antara start_time dan end_time) jika ada
     - Jika tidak ada, mengembalikan schedule berikutnya yang akan datang
     - Mengembalikan informasi lengkap termasuk subject name, class name, teacher name, dll
     - Status bisa: "ongoing", "upcoming", atau "no_schedule"
   - Sorting: Schedules harus di-sort berdasarkan `day_of_week` dan `start_time` (ascending)

2. **Schedule Conflict Detection**:
   - Backend harus mengecek konflik schedule saat create atau update
   - Konflik terjadi jika:
     - Teacher yang sama memiliki schedule pada waktu yang overlapping di hari yang sama
     - Class yang sama memiliki schedule pada waktu yang overlapping di hari yang sama
     - Room yang sama memiliki schedule pada waktu yang overlapping di hari yang sama
   - Jika terjadi konflik, return error 409 dengan message "Schedule conflict: overlapping time slots"

3. **Error Handling**:
   - Semua error response harus mengikuti format standar dengan `success: false`, `message`, dan `code`
   - 404 Not Found untuk schedule yang tidak ditemukan
   - 400 Bad Request untuk request yang tidak valid
   - 401 Unauthorized untuk request tanpa autentikasi atau token expired
   - 409 Conflict untuk schedule conflict

---

## 31. Create Attendance Record

Membuat record attendance baru.

### Request

**Endpoint:** `POST /attendance`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "user_id": "507f1f77bcf86cd799439011",
  "subject_id": "507f1f77bcf86cd799439012",
  "schedule_id": "507f1f77bcf86cd799439013",
  "latitude": -6.2088,
  "longitude": 106.8456,
  "face_id": "face_1234567890abcdef",
  "notes": "On time",
  "device_info": {
    "device_id": "device_123",
    "os": "Android",
    "version": "13"
  },
  "ip_address": "192.168.1.1",
  "location_accuracy": 10.5,
  "is_manual": false,
  "approved_by": "507f1f77bcf86cd799439014"
}
```

**Field Descriptions:**

- `user_id` (string, required): ID user yang melakukan attendance
- `subject_id` (string, required): ID subject/mata pelajaran
- `schedule_id` (string, required): ID schedule/jadwal
- `latitude` (number, required): Latitude lokasi check-in
- `longitude` (number, required): Longitude lokasi check-in
- `face_id` (string, optional): Face ID untuk face recognition
- `notes` (string, optional): Catatan tambahan
- `device_info` (object, optional): Informasi device yang digunakan
- `ip_address` (string, optional): IP address user
- `location_accuracy` (number, optional): Akurasi lokasi dalam meter
- `is_manual` (boolean, optional): Apakah attendance dibuat manual (default: false)
- `approved_by` (string, optional): ID user yang approve (untuk manual attendance)

### Response Success (201 Created)

```json
{
  "success": true,
  "message": "Attendance created successfully",
  "attendance": {
    "id": "507f1f77bcf86cd799439015",
    "user_id": "507f1f77bcf86cd799439011",
    "subject_id": "507f1f77bcf86cd799439012",
    "schedule_id": "507f1f77bcf86cd799439013",
    "check_in_time": "2024-01-15T08:00:00.000Z",
    "check_out_time": null,
    "latitude": -6.2088,
    "longitude": 106.8456,
    "status": "present",
    "notes": "On time",
    "face_id": "face_1234567890abcdef",
    "device_info": {
      "device_id": "device_123",
      "os": "Android",
      "version": "13"
    },
    "ip_address": "192.168.1.1",
    "location_accuracy": 10.5,
    "is_manual": false,
    "approved_by": null,
    "created_at": "2024-01-15T08:00:00.000Z",
    "updated_at": "2024-01-15T08:00:00.000Z"
  }
}
```

---

## 14. Update Attendance Record

Memperbarui record attendance yang sudah ada.

### Request

**Endpoint:** `PUT /attendance/{id}`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Attendance ID

**Request Body:**

```json
{
  "check_out_time": "2024-01-15T10:00:00.000Z",
  "status": "present",
  "notes": "Updated notes"
}
```

**Field Descriptions:**

- `check_out_time` (string, ISO 8601, optional): Waktu check-out
- `status` (string, optional): Status attendance (`present`, `late`, `absent`, `excused`)
- `notes` (string, optional): Catatan tambahan

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Attendance updated successfully",
  "attendance": {
    "id": "507f1f77bcf86cd799439015",
    "user_id": "507f1f77bcf86cd799439011",
    "subject_id": "507f1f77bcf86cd799439012",
    "schedule_id": "507f1f77bcf86cd799439013",
    "check_in_time": "2024-01-15T08:00:00.000Z",
    "check_out_time": "2024-01-15T10:00:00.000Z",
    "status": "present",
    "notes": "Updated notes",
    "created_at": "2024-01-15T08:00:00.000Z",
    "updated_at": "2024-01-15T10:05:00.000Z"
  }
}
```

---

## 15. Get Attendance by ID

Mendapatkan informasi detail attendance berdasarkan ID.

### Request

**Endpoint:** `GET /attendance/{id}`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Attendance ID

### Response Success (200 OK)

```json
{
  "success": true,
  "attendance": {
    "id": "507f1f77bcf86cd799439015",
    "user_id": "507f1f77bcf86cd799439011",
    "subject_id": "507f1f77bcf86cd799439012",
    "schedule_id": "507f1f77bcf86cd799439013",
    "check_in_time": "2024-01-15T08:00:00.000Z",
    "check_out_time": "2024-01-15T10:00:00.000Z",
    "latitude": -6.2088,
    "longitude": 106.8456,
    "status": "present",
    "notes": "On time",
    "face_id": "face_1234567890abcdef",
    "device_info": {},
    "ip_address": "192.168.1.1",
    "location_accuracy": 10.5,
    "is_manual": false,
    "approved_by": null,
    "created_at": "2024-01-15T08:00:00.000Z",
    "updated_at": "2024-01-15T10:00:00.000Z"
  }
}
```

---

## 16. Get Attendance by User

Mendapatkan daftar attendance berdasarkan user ID dengan optional date range filter.

### Request

**Endpoint:** `GET /attendance/user`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID
- `start_date` (string, ISO 8601, optional): Start date untuk filter
- `end_date` (string, ISO 8601, optional): End date untuk filter

**Contoh:**

```
GET /attendance/user?user_id=507f1f77bcf86cd799439011&start_date=2024-01-01T00:00:00.000Z&end_date=2024-01-31T23:59:59.000Z
```

### Response Success (200 OK)

```json
{
  "success": true,
  "attendances": [
    {
      "id": "507f1f77bcf86cd799439015",
      "user_id": "507f1f77bcf86cd799439011",
      "subject_id": "507f1f77bcf86cd799439012",
      "schedule_id": "507f1f77bcf86cd799439013",
      "check_in_time": "2024-01-15T08:00:00.000Z",
      "check_out_time": null,
      "status": "present",
      "created_at": "2024-01-15T08:00:00.000Z",
      "updated_at": "2024-01-15T08:00:00.000Z"
    }
  ]
}
```

---

## 17. Get Attendance by Subject

Mendapatkan daftar attendance berdasarkan subject ID dengan optional date range filter.

### Request

**Endpoint:** `GET /attendance/subject`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `subject_id` (string, required): Subject ID
- `start_date` (string, ISO 8601, optional): Start date untuk filter
- `end_date` (string, ISO 8601, optional): End date untuk filter

### Response Success (200 OK)

```json
{
  "success": true,
  "attendances": [
    {
      "id": "507f1f77bcf86cd799439015",
      "user_id": "507f1f77bcf86cd799439011",
      "subject_id": "507f1f77bcf86cd799439012",
      "schedule_id": "507f1f77bcf86cd799439013",
      "check_in_time": "2024-01-15T08:00:00.000Z",
      "status": "present",
      "created_at": "2024-01-15T08:00:00.000Z",
      "updated_at": "2024-01-15T08:00:00.000Z"
    }
  ]
}
```

---

## 18. Get Attendance by Schedule

Mendapatkan daftar attendance berdasarkan schedule ID dengan optional date filter.

### Request

**Endpoint:** `GET /attendance/schedule`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `schedule_id` (string, required): Schedule ID
- `date` (string, ISO 8601, optional): Tanggal untuk filter (hanya attendance pada tanggal tersebut)

### Response Success (200 OK)

```json
{
  "success": true,
  "attendances": [
    {
      "id": "507f1f77bcf86cd799439015",
      "user_id": "507f1f77bcf86cd799439011",
      "subject_id": "507f1f77bcf86cd799439012",
      "schedule_id": "507f1f77bcf86cd799439013",
      "check_in_time": "2024-01-15T08:00:00.000Z",
      "status": "present",
      "created_at": "2024-01-15T08:00:00.000Z",
      "updated_at": "2024-01-15T08:00:00.000Z"
    }
  ]
}
```

---

## 19. Get Today's Attendance

Mendapatkan daftar attendance hari ini untuk user tertentu.

### Request

**Endpoint:** `GET /attendance/today`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID

### Response Success (200 OK)

```json
{
  "success": true,
  "attendances": [
    {
      "id": "507f1f77bcf86cd799439015",
      "user_id": "507f1f77bcf86cd799439011",
      "subject_id": "507f1f77bcf86cd799439012",
      "schedule_id": "507f1f77bcf86cd799439013",
      "check_in_time": "2024-01-15T08:00:00.000Z",
      "status": "present",
      "created_at": "2024-01-15T08:00:00.000Z",
      "updated_at": "2024-01-15T08:00:00.000Z"
    }
  ]
}
```

---

## 20. Check Attendance Exists

Memeriksa apakah attendance sudah ada untuk user, schedule, dan date tertentu.

### Request

**Endpoint:** `GET /attendance/check-exists`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID
- `schedule_id` (string, required): Schedule ID
- `date` (string, ISO 8601, required): Tanggal yang ingin dicek

### Response Success (200 OK)

```json
{
  "success": true,
  "exists": true
}
```

---

## 21. Calculate User Analytics

Menghitung analytics attendance untuk user, subject, class, dan date tertentu.

### Request

**Endpoint:** `POST /attendance/analytics/calculate`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "user_id": "507f1f77bcf86cd799439011",
  "subject_id": "507f1f77bcf86cd799439012",
  "class_id": "507f1f77bcf86cd799439016",
  "date": "2024-01-15"
}
```

### Response Success (200 OK)

```json
{
  "success": true,
  "analytics": {
    "id": "507f1f77bcf86cd799439017",
    "user_id": "507f1f77bcf86cd799439011",
    "subject_id": "507f1f77bcf86cd799439012",
    "class_id": "507f1f77bcf86cd799439016",
    "date": "2024-01-15",
    "total_sessions": 5,
    "present_count": 4,
    "late_count": 1,
    "absent_count": 0,
    "excused_count": 0,
    "attendance_percentage": 100.0,
    "created_at": "2024-01-15T12:00:00.000Z",
    "updated_at": "2024-01-15T12:00:00.000Z"
  }
}
```

---

## 22. Get User Analytics

Mendapatkan daftar analytics untuk user tertentu dengan optional date range filter.

### Request

**Endpoint:** `GET /attendance/analytics/user`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID
- `start_date` (string, optional): Start date (format: YYYY-MM-DD)
- `end_date` (string, optional): End date (format: YYYY-MM-DD)

### Response Success (200 OK)

```json
{
  "success": true,
  "analytics": [
    {
      "id": "507f1f77bcf86cd799439017",
      "user_id": "507f1f77bcf86cd799439011",
      "subject_id": "507f1f77bcf86cd799439012",
      "class_id": "507f1f77bcf86cd799439016",
      "date": "2024-01-15",
      "total_sessions": 5,
      "present_count": 4,
      "late_count": 1,
      "absent_count": 0,
      "excused_count": 0,
      "attendance_percentage": 100.0,
      "created_at": "2024-01-15T12:00:00.000Z",
      "updated_at": "2024-01-15T12:00:00.000Z"
    }
  ]
}
```

---

## 23. Get Class Analytics

Mendapatkan daftar analytics untuk class dan subject tertentu dengan optional date range filter.

### Request

**Endpoint:** `GET /attendance/analytics/class`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `class_id` (string, required): Class ID
- `subject_id` (string, required): Subject ID
- `start_date` (string, optional): Start date (format: YYYY-MM-DD)
- `end_date` (string, optional): End date (format: YYYY-MM-DD)

### Response Success (200 OK)

```json
{
  "success": true,
  "analytics": [
    {
      "id": "507f1f77bcf86cd799439017",
      "user_id": "507f1f77bcf86cd799439011",
      "subject_id": "507f1f77bcf86cd799439012",
      "class_id": "507f1f77bcf86cd799439016",
      "date": "2024-01-15",
      "total_sessions": 5,
      "present_count": 4,
      "late_count": 1,
      "attendance_percentage": 100.0,
      "created_at": "2024-01-15T12:00:00.000Z",
      "updated_at": "2024-01-15T12:00:00.000Z"
    }
  ]
}
```

---

## 24. Generate Attendance Report

Membuat laporan attendance berdasarkan tipe dan filter yang ditentukan.

### Request

**Endpoint:** `POST /attendance/reports/generate`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "report_type": "daily",
  "filters": {
    "user_id": "507f1f77bcf86cd799439011",
    "start_date": "2024-01-01T00:00:00.000Z",
    "end_date": "2024-01-31T23:59:59.000Z"
  },
  "generated_by": "507f1f77bcf86cd799439011"
}
```

**Field Descriptions:**

- `report_type` (string, required): Tipe report (`daily`, `weekly`, `monthly`, `semester`, `custom`)
- `filters` (object, required): Filter untuk report (berbeda-beda tergantung report_type)
- `generated_by` (string, required): ID user yang membuat report

**Report Types:**

- `daily`: Report harian
- `weekly`: Report mingguan
- `monthly`: Report bulanan
- `semester`: Report semester
- `custom`: Report dengan custom date range (requires `start_date` dan `end_date` dalam filters)

### Response Success (201 Created)

```json
{
  "success": true,
  "message": "Report generated successfully",
  "report": {
    "id": "507f1f77bcf86cd799439018",
    "title": "Daily Attendance Report",
    "description": "Generated attendance report for daily",
    "report_type": "daily",
    "generated_by": "507f1f77bcf86cd799439011",
    "filters": {
      "user_id": "507f1f77bcf86cd799439011"
    },
    "data": {
      "period": {
        "start_date": "2024-01-01T00:00:00.000Z",
        "end_date": "2024-01-01T23:59:59.000Z"
      },
      "statistics": {
        "total_records": 10,
        "present_count": 8,
        "late_count": 2,
        "absent_count": 0,
        "excused_count": 0,
        "attendance_rate": 100.0
      },
      "generated_at": "2024-01-15T12:00:00.000Z"
    },
    "file_path": null,
    "is_public": false,
    "expires_at": null,
    "created_at": "2024-01-15T12:00:00.000Z",
    "updated_at": "2024-01-15T12:00:00.000Z"
  }
}
```

---

## 25. Get User Reports

Mendapatkan daftar report yang dibuat oleh user tertentu.

### Request

**Endpoint:** `GET /attendance/reports/user`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID
- `report_type` (string, optional): Filter by report type
- `limit` (number, optional): Limit jumlah hasil
- `offset` (number, optional): Offset untuk pagination

### Response Success (200 OK)

```json
{
  "success": true,
  "reports": [
    {
      "id": "507f1f77bcf86cd799439018",
      "title": "Daily Attendance Report",
      "report_type": "daily",
      "generated_by": "507f1f77bcf86cd799439011",
      "created_at": "2024-01-15T12:00:00.000Z"
    }
  ]
}
```

---

## 26. Get Report by ID

Mendapatkan detail report berdasarkan ID.

### Request

**Endpoint:** `GET /attendance/reports/{id}`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Report ID

### Response Success (200 OK)

```json
{
  "success": true,
  "report": {
    "id": "507f1f77bcf86cd799439018",
    "title": "Daily Attendance Report",
    "description": "Generated attendance report for daily",
    "report_type": "daily",
    "generated_by": "507f1f77bcf86cd799439011",
    "filters": {},
    "data": {},
    "file_path": null,
    "is_public": false,
    "created_at": "2024-01-15T12:00:00.000Z",
    "updated_at": "2024-01-15T12:00:00.000Z"
  }
}
```

---

## 27. Delete Report

Menghapus report berdasarkan ID.

### Request

**Endpoint:** `DELETE /attendance/reports/{id}`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Report ID

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Report deleted successfully"
}
```

---

## 28. Create Notification

Membuat notification baru untuk user.

### Request

**Endpoint:** `POST /attendance/notifications`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "user_id": "507f1f77bcf86cd799439011",
  "type": "late_warning",
  "title": "Late Warning",
  "message": "You are late for today's class",
  "data": {
    "attendance_id": "507f1f77bcf86cd799439015",
    "schedule_id": "507f1f77bcf86cd799439013"
  }
}
```

**Field Descriptions:**

- `user_id` (string, required): User ID penerima notification
- `type` (string, required): Tipe notification (`late_warning`, `absent_alert`, `attendance_reminder`, `report_ready`)
- `title` (string, required): Judul notification
- `message` (string, required): Pesan notification
- `data` (object, optional): Data tambahan untuk notification

### Response Success (201 Created)

```json
{
  "success": true,
  "message": "Notification created successfully",
  "notification": {
    "id": "507f1f77bcf86cd799439019",
    "user_id": "507f1f77bcf86cd799439011",
    "type": "late_warning",
    "title": "Late Warning",
    "message": "You are late for today's class",
    "data": {
      "attendance_id": "507f1f77bcf86cd799439015",
      "schedule_id": "507f1f77bcf86cd799439013"
    },
    "is_read": false,
    "created_at": "2024-01-15T12:00:00.000Z"
  }
}
```

---

## 29. Get User Notifications

Mendapatkan daftar notification untuk user tertentu.

### Request

**Endpoint:** `GET /attendance/notifications/user`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID
- `is_read` (boolean, optional): Filter by read status
- `limit` (number, optional): Limit jumlah hasil
- `offset` (number, optional): Offset untuk pagination

### Response Success (200 OK)

```json
{
  "success": true,
  "notifications": [
    {
      "id": "507f1f77bcf86cd799439019",
      "user_id": "507f1f77bcf86cd799439011",
      "type": "late_warning",
      "title": "Late Warning",
      "message": "You are late for today's class",
      "data": {},
      "is_read": false,
      "created_at": "2024-01-15T12:00:00.000Z"
    }
  ]
}
```

---

## 30. Mark Notification as Read

Menandai notification sebagai sudah dibaca.

### Request

**Endpoint:** `PUT /attendance/notifications/mark-read`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "notification_id": "507f1f77bcf86cd799439019"
}
```

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Notification marked as read"
}
```

---

## 31. Mark All Notifications as Read

Menandai semua notification user sebagai sudah dibaca.

### Request

**Endpoint:** `PUT /attendance/notifications/mark-all-read`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "user_id": "507f1f77bcf86cd799439011"
}
```

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "All notifications marked as read"
}
```

---

## 32. Get Unread Notification Count

Mendapatkan jumlah notification yang belum dibaca untuk user tertentu.

### Request

**Endpoint:** `GET /attendance/notifications/unread-count`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID

### Response Success (200 OK)

```json
{
  "success": true,
  "count": 5
}
```

---

## Error Response Format

Semua error response mengikuti format berikut:

```json
{
  "success": false,
  "message": "Error message",
  "code": "error_code",
  "details": "Additional details (optional)",
  "errors": {
    "field_name": ["Error message 1", "Error message 2"]
  }
}
```

## HTTP Status Codes

| Status Code | Description |
|-------------|-------------|
| 200 | OK - Request berhasil |
| 201 | Created - Resource berhasil dibuat |
| 400 | Bad Request - Request tidak valid |
| 401 | Unauthorized - Tidak terautentikasi |
| 403 | Forbidden - Tidak memiliki akses |
| 404 | Not Found - Resource tidak ditemukan |
| 409 | Conflict - Konflik dengan resource yang sudah ada |
| 422 | Unprocessable Entity - Validasi gagal |
| 500 | Internal Server Error - Server error |
| 502 | Bad Gateway - Gateway error |
| 503 | Service Unavailable - Service tidak tersedia |

## Error Codes

| Code | Description |
|------|-------------|
| `invalid_email_or_password` | Email atau password salah |
| `email_already_registered` | Email sudah terdaftar |
| `user_not_found` | User tidak ditemukan |
| `validation_error` | Error validasi input |
| `unauthorized` | Tidak terautentikasi |
| `forbidden` | Akses ditolak |
| `not_found` | Resource tidak ditemukan |
| `conflict` | Konflik dengan data yang ada |
| `server_error` | Server error |
| `network_error` | Network error |
| `timeout` | Request timeout |
| `invalid_google_token` | Google OAuth token tidak valid |

## User Object Schema

```json
{
  "id": "string (required)",
  "email": "string (required, valid email)",
  "name": "string (required)",
  "phone": "string (required)",
  "photo_url": "string (optional)",
  "role": "string (required, default: 'user')",
  "face_id": "string (optional)",
  "created_at": "string (ISO 8601 datetime)",
  "updated_at": "string (ISO 8601 datetime)"
}
```

### User Roles

- `user` - Default role untuk user biasa
- `student` - Role untuk siswa
- `teacher` - Role untuk guru
- `admin` - Role untuk administrator
- `super_admin` - Role untuk super administrator

## Account Object Schema

```json
{
  "id": "string (required)",
  "name": "string (required)",
  "role": "string (required)",
  "type": "string (required, enum: 'teacher' | 'student')",
  "status": "string (required, enum: 'active' | 'inactive')",
  "image_url": "string (optional)",
  "last_active": "string (ISO 8601 datetime, required)",
  "specialization": "string (optional)",
  "email": "string (optional)",
  "phone": "string (optional)",
  "created_at": "string (ISO 8601 datetime, required)",
  "updated_at": "string (ISO 8601 datetime, required)"
}
```

### Account Types

- `teacher` - Account untuk guru/teacher
- `student` - Account untuk siswa/student

### Account Status

- `active` - Account aktif
- `inactive` - Account tidak aktif (soft deleted)

### Specialization Field

- Untuk `teacher`: Berisi subject/mata pelajaran (e.g., "Mathematics", "Physics")
- Untuk `student`: Berisi kelas (e.g., "10-A", "11-B")

## Class Object Schema

```json
{
  "id": "string (required)",
  "name": "string (required)",
  "code": "string (required, unique)",
  "description": "string (required)",
  "academic_year": "string (required)",
  "semester": "string (required, enum: 'Ganjil' | 'Genap')",
  "max_students": "number (required)",
  "is_active": "boolean (required, default: true)",
  "created_at": "string (ISO 8601 datetime, required)",
  "updated_at": "string (ISO 8601 datetime, required)"
}
```

### Class Semester Values

- `Ganjil` - Semester ganjil (semester 1)
- `Genap` - Semester genap (semester 2)

### Class Status

- `is_active: true` - Class aktif
- `is_active: false` - Class tidak aktif (soft deleted)

## Attendance Object Schema

```json
{
  "id": "string (required)",
  "user_id": "string (required)",
  "subject_id": "string (required)",
  "schedule_id": "string (required)",
  "check_in_time": "string (ISO 8601 datetime, required)",
  "check_out_time": "string (ISO 8601 datetime, optional)",
  "latitude": "number (required)",
  "longitude": "number (required)",
  "status": "string (required, enum: 'present' | 'late' | 'absent' | 'excused')",
  "notes": "string (optional)",
  "face_id": "string (optional)",
  "device_info": "object (optional)",
  "ip_address": "string (optional)",
  "location_accuracy": "number (optional)",
  "is_manual": "boolean (optional, default: false)",
  "approved_by": "string (optional)",
  "created_at": "string (ISO 8601 datetime, required)",
  "updated_at": "string (ISO 8601 datetime, required)"
}
```

## Attendance Analytics Object Schema

```json
{
  "id": "string (required)",
  "user_id": "string (required)",
  "subject_id": "string (required)",
  "class_id": "string (required)",
  "date": "string (required, format: YYYY-MM-DD)",
  "total_sessions": "number (required)",
  "present_count": "number (required)",
  "late_count": "number (required)",
  "absent_count": "number (required)",
  "excused_count": "number (required)",
  "attendance_percentage": "number (required, 0-100)",
  "created_at": "string (ISO 8601 datetime, required)",
  "updated_at": "string (ISO 8601 datetime, required)"
}
```

## Attendance Report Object Schema

```json
{
  "id": "string (required)",
  "title": "string (required)",
  "description": "string (optional)",
  "report_type": "string (required, enum: 'daily' | 'weekly' | 'monthly' | 'semester' | 'custom')",
  "generated_by": "string (required)",
  "filters": "object (required)",
  "data": "object (required)",
  "file_path": "string (optional)",
  "is_public": "boolean (optional, default: false)",
  "expires_at": "string (ISO 8601 datetime, optional)",
  "created_at": "string (ISO 8601 datetime, required)",
  "updated_at": "string (ISO 8601 datetime, required)"
}
```

## Attendance Notification Object Schema

```json
{
  "id": "string (required)",
  "user_id": "string (required)",
  "type": "string (required, enum: 'late_warning' | 'absent_alert' | 'attendance_reminder' | 'report_ready')",
  "title": "string (required)",
  "message": "string (required)",
  "data": "object (optional)",
  "is_read": "boolean (optional, default: false)",
  "sent_at": "string (ISO 8601 datetime, optional)",
  "created_at": "string (ISO 8601 datetime, required)"
}
```

## Password Requirements

- Minimum 8 karakter
- Disarankan mengandung kombinasi huruf, angka, dan karakter khusus
- Password harus di-hash menggunakan SHA-256 atau algoritma yang lebih kuat (seperti bcrypt) sebelum disimpan di database

## Token Management

- Token harus memiliki expiration time (disarankan 24 jam atau lebih)
- Token harus di-refresh secara berkala untuk security
- Token yang expired harus menghasilkan error 401
- Token harus di-invalidate saat user sign out

## Security Best Practices

1. **HTTPS Only**: Semua request harus menggunakan HTTPS
2. **Password Hashing**: Gunakan bcrypt atau Argon2, jangan SHA-256 untuk production
3. **Rate Limiting**: Implementasi rate limiting untuk mencegah brute force
4. **CORS**: Konfigurasi CORS dengan benar
5. **Input Validation**: Validasi semua input di server side
6. **SQL Injection Prevention**: Gunakan parameterized queries
7. **XSS Prevention**: Sanitize semua user input
8. **Token Security**: Gunakan JWT dengan secret key yang kuat

## Testing

Gunakan tools seperti Postman, Insomnia, atau curl untuk testing API.

### Contoh curl untuk Sign In

```bash
curl -X POST https://api.smartabsence.com/api/v1/auth/signin \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "password123"
  }'
```

### Contoh curl untuk Get Current User

```bash
curl -X GET https://api.smartabsence.com/api/v1/auth/me \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get All Accounts

```bash
curl -X GET https://api.smartabsence.com/api/v1/accounts \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get Accounts by Type

```bash
curl -X GET "https://api.smartabsence.com/api/v1/accounts?type=teacher" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Search Accounts

```bash
curl -X GET "https://api.smartabsence.com/api/v1/accounts?search=john" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get Account by ID

```bash
curl -X GET https://api.smartabsence.com/api/v1/accounts/507f1f77bcf86cd799439011 \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Create Account

```bash
curl -X POST https://api.smartabsence.com/api/v1/accounts \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{
    "name": "John Doe",
    "role": "teacher",
    "type": "teacher",
    "status": "active",
    "specialization": "Mathematics",
    "email": "john@example.com",
    "phone": "+6281234567890"
  }'
```

### Contoh curl untuk Update Account

```bash
curl -X PUT https://api.smartabsence.com/api/v1/accounts/507f1f77bcf86cd799439011 \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{
    "name": "John Doe Updated",
    "specialization": "Physics"
  }'
```

### Contoh curl untuk Delete Account

```bash
curl -X DELETE https://api.smartabsence.com/api/v1/accounts/507f1f77bcf86cd799439011 \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get Account Statistics

```bash
curl -X GET https://api.smartabsence.com/api/v1/accounts/stats \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get All Classes

```bash
curl -X GET https://api.smartabsence.com/api/v1/classes \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get Classes by Academic Year

```bash
curl -X GET "https://api.smartabsence.com/api/v1/classes/academic-year?academic_year=2024/2025" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get Classes by Semester

```bash
curl -X GET "https://api.smartabsence.com/api/v1/classes/semester?semester=Ganjil" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get Class by ID

```bash
curl -X GET https://api.smartabsence.com/api/v1/classes/507f1f77bcf86cd799439011 \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Create Class

```bash
curl -X POST https://api.smartabsence.com/api/v1/classes \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{
    "name": "10-A",
    "code": "10A-2024",
    "description": "Kelas 10-A Semester Ganjil 2024/2025",
    "academic_year": "2024/2025",
    "semester": "Ganjil",
    "max_students": 30
  }'
```

### Contoh curl untuk Update Class

```bash
curl -X PUT https://api.smartabsence.com/api/v1/classes/507f1f77bcf86cd799439011 \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{
    "name": "10-A Updated",
    "max_students": 35,
    "is_active": true
  }'
```

### Contoh curl untuk Delete Class

```bash
curl -X DELETE https://api.smartabsence.com/api/v1/classes/507f1f77bcf86cd799439011 \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get All Subjects

```bash
curl -X GET https://api.smartabsence.com/api/v1/subjects \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get Subjects by Teacher

```bash
curl -X GET "https://api.smartabsence.com/api/v1/subjects/teacher?teacher_id=507f1f77bcf86cd799439013" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get Subjects by Class

```bash
curl -X GET "https://api.smartabsence.com/api/v1/subjects/class?class_id=507f1f77bcf86cd799439014" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get Subject by ID

```bash
curl -X GET https://api.smartabsence.com/api/v1/subjects/507f1f77bcf86cd799439011 \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Create Subject

```bash
curl -X POST https://api.smartabsence.com/api/v1/subjects \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{
    "name": "Mathematics",
    "code": "MATH-101",
    "description": "Basic Mathematics for Grade 10",
    "teacher_id": "507f1f77bcf86cd799439013",
    "class_id": "507f1f77bcf86cd799439014",
    "credits": 3,
    "semester": "Ganjil",
    "academic_year": "2024/2025"
  }'
```

### Contoh curl untuk Update Subject

```bash
curl -X PUT https://api.smartabsence.com/api/v1/subjects/507f1f77bcf86cd799439011 \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{
    "name": "Advanced Mathematics",
    "description": "Updated description",
    "credits": 4,
    "is_active": true
  }'
```

### Contoh curl untuk Delete Subject

```bash
curl -X DELETE https://api.smartabsence.com/api/v1/subjects/507f1f77bcf86cd799439011 \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get All Schedules

```bash
curl -X GET https://api.smartabsence.com/api/v1/schedules \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get Schedules by Subject

```bash
curl -X GET "https://api.smartabsence.com/api/v1/schedules/subject?subject_id=507f1f77bcf86cd799439012" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get Schedules by Teacher

```bash
curl -X GET "https://api.smartabsence.com/api/v1/schedules/teacher?teacher_id=507f1f77bcf86cd799439013" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get Schedules by Class

```bash
curl -X GET "https://api.smartabsence.com/api/v1/schedules/class?class_id=507f1f77bcf86cd799439014" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get Today's Schedules

```bash
curl -X GET https://api.smartabsence.com/api/v1/schedules/today \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get Current Active Schedule

```bash
curl -X GET "https://api.smartabsence.com/api/v1/schedules/current-active?user_id=507f1f77bcf86cd799439011" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Get Schedule by ID

```bash
curl -X GET https://api.smartabsence.com/api/v1/schedules/507f1f77bcf86cd799439011 \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Create Schedule

```bash
curl -X POST https://api.smartabsence.com/api/v1/schedules \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{
    "subject_id": "507f1f77bcf86cd799439012",
    "teacher_id": "507f1f77bcf86cd799439013",
    "class_id": "507f1f77bcf86cd799439014",
    "day_of_week": "monday",
    "start_time": "08:00",
    "end_time": "09:30",
    "room": "A-101",
    "type": "regular"
  }'
```

### Contoh curl untuk Update Schedule

```bash
curl -X PUT https://api.smartabsence.com/api/v1/schedules/507f1f77bcf86cd799439011 \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{
    "day_of_week": "tuesday",
    "start_time": "09:00",
    "end_time": "10:30",
    "room": "B-202"
  }'
```

### Contoh curl untuk Delete Schedule

```bash
curl -X DELETE https://api.smartabsence.com/api/v1/schedules/507f1f77bcf86cd799439011 \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Create Attendance

```bash
curl -X POST https://api.smartabsence.com/api/v1/attendance \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{
    "user_id": "507f1f77bcf86cd799439011",
    "subject_id": "507f1f77bcf86cd799439012",
    "schedule_id": "507f1f77bcf86cd799439013",
    "latitude": -6.2088,
    "longitude": 106.8456,
    "face_id": "face_1234567890abcdef"
  }'
```

### Contoh curl untuk Get Attendance by User

```bash
curl -X GET "https://api.smartabsence.com/api/v1/attendance/user?user_id=507f1f77bcf86cd799439011&start_date=2024-01-01T00:00:00.000Z" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Contoh curl untuk Calculate Analytics

```bash
curl -X POST https://api.smartabsence.com/api/v1/attendance/analytics/calculate \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{
    "user_id": "507f1f77bcf86cd799439011",
    "subject_id": "507f1f77bcf86cd799439012",
    "class_id": "507f1f77bcf86cd799439016",
    "date": "2024-01-15"
  }'
```

### Contoh curl untuk Generate Report

```bash
curl -X POST https://api.smartabsence.com/api/v1/attendance/reports/generate \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{
    "report_type": "daily",
    "filters": {
      "user_id": "507f1f77bcf86cd799439011"
    },
    "generated_by": "507f1f77bcf86cd799439011"
  }'
```

### Contoh curl untuk Get User Notifications

```bash
curl -X GET "https://api.smartabsence.com/api/v1/attendance/notifications/user?user_id=507f1f77bcf86cd799439011&is_read=false" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

## Notes untuk Backend Developer

1. **Base URL**: Ganti base URL di file `lib/core/config/api_config.dart` dengan URL API backend Anda yang sebenarnya.

2. **Response Format**: Pastikan response selalu mengikuti format yang disebutkan di dokumentasi ini, terutama:
   - Response success harus mengandung `success: true`
   - Response error harus mengandung `success: false`, `message`, dan `code`
   - User object harus menggunakan snake_case untuk field names (contoh: `photo_url`, `created_at`)

3. **Token Format**: Token bisa berupa JWT atau format lain, asalkan bisa digunakan di header Authorization.

4. **Face ID**: Face ID adalah string identifier unik yang di-generate dari hasil face recognition. Backend harus menyimpan dan memvalidasi face_id ini.

5. **Google OAuth**: Backend harus memvalidasi Google OAuth token menggunakan Google API. Jika user belum ada, auto-create user baru dengan data dari Google.

6. **Error Handling**: Pastikan semua error scenario di-handle dengan baik dan mengembalikan status code dan error message yang sesuai.

7. **Validation**: Validasi semua input di server side, jangan hanya mengandalkan validasi di client.

8. **Security**: Implementasi security best practices yang disebutkan di atas.

9. **Account Management**:
   - Semua endpoint account management memerlukan autentikasi (Bearer Token)
   - Endpoint `/accounts` mendukung query parameters untuk filtering dan searching
   - Untuk search, backend harus mencari di field: `name`, `id`, dan `specialization` (case-insensitive)
   - Delete account disarankan menggunakan soft delete (mengubah `status` menjadi `inactive`) untuk menjaga data integrity
   - Response untuk list accounts bisa menggunakan format `accounts` atau `data` sebagai key untuk array
   - Response untuk single account bisa menggunakan format `account` atau `data` sebagai key untuk object
   - Timestamps (`created_at`, `updated_at`, `last_active`) harus dalam format ISO 8601

10. **Class Management**:
    - Semua endpoint class management memerlukan autentikasi (Bearer Token)
    - Endpoint `/classes` mengembalikan hanya class dengan `is_active: true` secara default
    - Endpoint `/classes/academic-year` dan `/classes/semester` mendukung query parameters untuk filtering
    - Response untuk list classes bisa menggunakan format `classes` atau `data` sebagai key untuk array
    - Response untuk single class bisa menggunakan format `class` atau `data` sebagai key untuk object
    - Delete class disarankan menggunakan soft delete (mengubah `is_active` menjadi `false`) untuk menjaga data integrity
    - Class code (`code` field) harus unik di seluruh sistem
    - Timestamps (`created_at`, `updated_at`) harus dalam format ISO 8601
    - Semester harus salah satu dari: "Ganjil" atau "Genap" (case-sensitive)
    - Academic year format disarankan: "YYYY/YYYY" (e.g., "2024/2025")
    - Max students harus berupa number positif (minimal 1)

11. **Attendance Management**:
    - Semua endpoint attendance memerlukan autentikasi (Bearer Token)
    - Response untuk list attendance bisa menggunakan format `attendances` atau `data` sebagai key untuk array
    - Response untuk single attendance bisa menggunakan format `attendance` atau `data` sebagai key untuk object
    - Status attendance harus salah satu dari: `present`, `late`, `absent`, `excused`
    - Timestamps (`check_in_time`, `check_out_time`, `created_at`, `updated_at`) harus dalam format ISO 8601
    - Location fields (`latitude`, `longitude`) harus dalam format number (float/double)
    - Face ID harus berupa string identifier unik yang di-generate dari face recognition system
    - Untuk endpoint `/attendance/check-exists`, response harus mengembalikan boolean `exists`

12. **Analytics**:
    - Endpoint `/attendance/analytics/calculate` harus menghitung analytics secara real-time dari data attendance yang ada
    - Analytics harus di-update atau di-create jika belum ada untuk kombinasi user_id, subject_id, class_id, dan date
    - Attendance percentage dihitung sebagai: `((present_count + late_count) / total_sessions) * 100`
    - Date format untuk analytics adalah `YYYY-MM-DD` (date only, tanpa waktu)
    - Response untuk list analytics bisa menggunakan format `analytics` atau `data` sebagai key untuk array

13. **Reports**:
    - Report type harus salah satu dari: `daily`, `weekly`, `monthly`, `semester`, `custom`
    - Untuk report type `custom`, filters harus mengandung `start_date` dan `end_date` (ISO 8601 format)
    - Backend harus generate report data berdasarkan filters dan report type
    - Report data harus mengandung statistics (total_records, present_count, late_count, absent_count, excused_count, attendance_rate)
    - Response untuk list reports bisa menggunakan format `reports` atau `data` sebagai key untuk array

14. **Notifications**:
    - Notification type harus salah satu dari: `late_warning`, `absent_alert`, `attendance_reminder`, `report_ready`
    - Notification harus di-sort berdasarkan `created_at` descending (terbaru di atas)
    - Endpoint `/attendance/notifications/unread-count` harus mengembalikan jumlah notification dengan `is_read: false`
    - Mark notification as read harus update field `is_read` menjadi `true`
    - Response untuk list notifications bisa menggunakan format `notifications` atau `data` sebagai key untuk array

---

## Dashboard API Endpoints

Semua endpoint dashboard memerlukan autentikasi (Bearer Token).

---

## 33. Get Main Dashboard

Mendapatkan data utama dashboard untuk user tertentu.

### Request

**Endpoint:** `GET /dashboard/main`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID
- `start_date` (string, ISO 8601, optional): Start date untuk filter date range
- `end_date` (string, ISO 8601, optional): End date untuk filter date range

**Contoh:**

```
GET /dashboard/main?user_id=507f1f77bcf86cd799439011
```

### Response Success (200 OK)

```json
{
  "success": true,
  "dashboard": {
    "user_id": "507f1f77bcf86cd799439011",
    "user_name": "John Doe",
    "user_role": "student",
    "user_photo_url": "https://example.com/photo.jpg",
    "present_days": 20,
    "late_days": 2,
    "absent_days": 3,
    "total_working_days": 25,
    "attendance_rate": 88.0,
    "has_attended_today": true,
    "today_attendance_status": "present",
    "today_check_in_time": "2024-01-15T08:00:00.000Z",
    "today_check_out_time": null,
    "current_class": "10-A",
    "current_subject": "Mathematics",
    "current_active_schedule": {
      "schedule_id": "507f1f77bcf86cd799439013",
      "subject_id": "507f1f77bcf86cd799439012",
      "subject_name": "Mathematics",
      "subject_code": "MATH-101",
      "class_id": "507f1f77bcf86cd799439014",
      "class_name": "10-A",
      "class_code": "10A-2024",
      "teacher_id": "507f1f77bcf86cd799439015",
      "teacher_name": "Jane Smith",
      "day_of_week": "Monday",
      "start_time": "08:00",
      "end_time": "09:30",
      "room": "A-101",
      "type": "regular",
      "is_currently_active": true,
      "status": "ongoing",
      "next_start_time": "2024-01-15T10:00:00.000Z",
      "next_end_time": "2024-01-15T11:30:00.000Z",
      "next_subject_name": "Physics",
      "next_class_name": "10-A",
      "next_room": "B-202"
    },
    "recent_activities": [
      {
        "id": "507f1f77bcf86cd799439016",
        "type": "attendance",
        "title": "Checked in",
        "description": "Checked in for Mathematics class",
        "timestamp": "2024-01-15T08:00:00.000Z",
        "status": "success",
        "status_color": "#4CAF50",
        "icon": "check_circle",
        "metadata": {
          "subject": "Mathematics",
          "class": "10-A"
        }
      }
    ],
    "quick_stats": [
      {
        "id": "507f1f77bcf86cd799439017",
        "title": "This Week",
        "value": "5/5",
        "icon": "calendar_today",
        "color": "#2196F3",
        "subtitle": "Present days",
        "metadata": {}
      }
    ],
    "upcoming_schedules": [
      {
        "id": "507f1f77bcf86cd799439018",
        "title": "Physics",
        "description": "Class 10-A",
        "start_time": "2024-01-15T10:00:00.000Z",
        "end_time": "2024-01-15T11:30:00.000Z",
        "location": "B-202",
        "type": "class",
        "status": "upcoming",
        "metadata": {
          "teacher": "Dr. Smith"
        }
      }
    ],
    "monthly_stats": {
      "present_days": 20,
      "late_days": 2,
      "absent_days": 3,
      "total_working_days": 25,
      "attendance_rate": 88.0,
      "period_start": "2024-01-01",
      "period_end": "2024-01-31"
    },
    "weekly_stats": {
      "present_days": 5,
      "late_days": 0,
      "absent_days": 0,
      "total_working_days": 5,
      "attendance_rate": 100.0,
      "period_start": "2024-01-15",
      "period_end": "2024-01-19"
    },
    "last_updated": "2024-01-15T12:00:00.000Z"
  }
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif:

```json
{
  "success": true,
  "data": {...}
}
```

### Response Error (401 Unauthorized)

```json
{
  "success": false,
  "message": "Unauthorized",
  "code": "unauthorized"
}
```

---

## 34. Get Recent Activities

Mendapatkan daftar aktivitas terbaru untuk user tertentu.

### Request

**Endpoint:** `GET /dashboard/recent-activities`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID
- `limit` (number, optional): Limit jumlah hasil (default: 10)

**Contoh:**

```
GET /dashboard/recent-activities?user_id=507f1f77bcf86cd799439011&limit=10
```

### Response Success (200 OK)

```json
{
  "success": true,
  "activities": [
    {
      "id": "507f1f77bcf86cd799439016",
      "type": "attendance",
      "title": "Checked in",
      "description": "Checked in for Mathematics class",
      "timestamp": "2024-01-15T08:00:00.000Z",
      "status": "success",
      "status_color": "#4CAF50",
      "icon": "check_circle",
      "metadata": {
        "subject": "Mathematics",
        "class": "10-A"
      }
    }
  ]
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif.

---

## 35. Get Quick Stats

Mendapatkan statistik cepat untuk user tertentu.

### Request

**Endpoint:** `GET /dashboard/quick-stats`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID

### Response Success (200 OK)

```json
{
  "success": true,
  "quick_stats": [
    {
      "id": "507f1f77bcf86cd799439017",
      "title": "This Week",
      "value": "5/5",
      "icon": "calendar_today",
      "color": "#2196F3",
      "subtitle": "Present days",
      "metadata": {}
    },
    {
      "id": "507f1f77bcf86cd799439018",
      "title": "This Month",
      "value": "20/25",
      "icon": "event",
      "color": "#4CAF50",
      "subtitle": "Present days",
      "metadata": {}
    }
  ]
}
```

**Catatan:** Response juga bisa menggunakan format `stats` atau `data` sebagai alternatif.

---

## 36. Get Upcoming Schedules

Mendapatkan jadwal yang akan datang untuk user tertentu.

### Request

**Endpoint:** `GET /dashboard/upcoming-schedules`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID
- `limit` (number, optional): Limit jumlah hasil (default: 5)

### Response Success (200 OK)

```json
{
  "success": true,
  "schedules": [
    {
      "id": "507f1f77bcf86cd799439018",
      "title": "Physics",
      "description": "Class 10-A",
      "start_time": "2024-01-15T10:00:00.000Z",
      "end_time": "2024-01-15T11:30:00.000Z",
      "location": "B-202",
      "type": "class",
      "status": "upcoming",
      "metadata": {
        "teacher": "Dr. Smith",
        "subject_code": "PHY-101"
      }
    }
  ]
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif.

---

## 37. Get Monthly Statistics

Mendapatkan statistik bulanan untuk user tertentu.

### Request

**Endpoint:** `GET /dashboard/monthly-stats`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID
- `year` (number, required): Tahun
- `month` (number, required): Bulan (1-12)

**Contoh:**

```
GET /dashboard/monthly-stats?user_id=507f1f77bcf86cd799439011&year=2024&month=1
```

### Response Success (200 OK)

```json
{
  "success": true,
  "stats": {
    "present_days": 20,
    "late_days": 2,
    "absent_days": 3,
    "total_working_days": 25,
    "attendance_rate": 88.0,
    "period_start": "2024-01-01",
    "period_end": "2024-01-31",
    "year": 2024,
    "month": 1
  }
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif.

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "Monthly stats not found",
  "code": "stats_not_found"
}
```

---

## 38. Get Weekly Statistics

Mendapatkan statistik mingguan untuk user tertentu.

### Request

**Endpoint:** `GET /dashboard/weekly-stats`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID
- `week_start` (string, ISO 8601, required): Tanggal awal minggu

**Contoh:**

```
GET /dashboard/weekly-stats?user_id=507f1f77bcf86cd799439011&week_start=2024-01-15T00:00:00.000Z
```

### Response Success (200 OK)

```json
{
  "success": true,
  "stats": {
    "present_days": 5,
    "late_days": 0,
    "absent_days": 0,
    "total_working_days": 5,
    "attendance_rate": 100.0,
    "period_start": "2024-01-15",
    "period_end": "2024-01-19",
    "week_start": "2024-01-15T00:00:00.000Z"
  }
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif.

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "Weekly stats not found",
  "code": "stats_not_found"
}
```

---

## 39. Get Today's Attendance Status

Mendapatkan status attendance hari ini untuk user tertentu.

### Request

**Endpoint:** `GET /dashboard/today-attendance`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID

### Response Success (200 OK)

```json
{
  "success": true,
  "status": {
    "has_attended": true,
    "status": "present",
    "check_in_time": "2024-01-15T08:00:00.000Z",
    "check_out_time": null,
    "is_late": false,
    "attendance_id": "507f1f77bcf86cd799439019"
  }
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif.

### Response Success (200 OK) - Belum Check In

```json
{
  "success": true,
  "status": {
    "has_attended": false,
    "status": "not_attended",
    "check_in_time": null,
    "check_out_time": null,
    "is_late": false,
    "attendance_id": null
  }
}
```

---

## 40. Refresh Dashboard

Memperbarui data dashboard dengan menghapus cache dan mengambil data terbaru.

### Request

**Endpoint:** `POST /dashboard/refresh`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "user_id": "507f1f77bcf86cd799439011"
}
```

### Response Success (200 OK atau 201 Created)

```json
{
  "success": true,
  "message": "Dashboard refreshed successfully",
  "dashboard": {
    "user_id": "507f1f77bcf86cd799439011",
    "user_name": "John Doe",
    "user_role": "student",
    "present_days": 20,
    "late_days": 2,
    "absent_days": 3,
    "total_working_days": 25,
    "attendance_rate": 88.0,
    "has_attended_today": true,
    "today_attendance_status": "present",
    "last_updated": "2024-01-15T12:05:00.000Z"
  }
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif.

---

## 41. Get Dashboard Analytics

Mendapatkan analytics dashboard untuk periode tertentu.

### Request

**Endpoint:** `GET /dashboard/analytics`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID
- `period` (string, optional): Periode analytics (`daily`, `weekly`, `monthly`, `yearly`). Default: `monthly`

**Contoh:**

```
GET /dashboard/analytics?user_id=507f1f77bcf86cd799439011&period=monthly
```

### Response Success (200 OK)

```json
{
  "success": true,
  "analytics": {
    "id": "507f1f77bcf86cd799439020",
    "user_id": "507f1f77bcf86cd799439011",
    "period_type": "monthly",
    "period_start": "2024-01-01",
    "period_end": "2024-01-31",
    "attendance_trends": [
      {
        "date": "2024-01-01",
        "present": 1,
        "late": 0,
        "absent": 0
      }
    ],
    "subject_performance": {
      "Mathematics": {
        "present": 10,
        "late": 1,
        "absent": 2,
        "attendance_rate": 76.9
      }
    },
    "class_comparison": {
      "class_rank": 5,
      "total_students": 30,
      "average_attendance_rate": 85.0
    },
    "created_at": "2024-01-15T12:00:00.000Z",
    "updated_at": "2024-01-15T12:00:00.000Z"
  }
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif.

---

## Dashboard Object Schemas

### Main Dashboard Schema

```json
{
  "user_id": "string (required)",
  "user_name": "string (required)",
  "user_role": "string (required)",
  "user_photo_url": "string (optional)",
  "present_days": "number (required)",
  "late_days": "number (required)",
  "absent_days": "number (required)",
  "total_working_days": "number (required)",
  "attendance_rate": "number (required, 0-100)",
  "has_attended_today": "boolean (required)",
  "today_attendance_status": "string (optional, enum: 'present' | 'late' | 'absent' | 'not_attended')",
  "today_check_in_time": "string (ISO 8601 datetime, optional)",
  "today_check_out_time": "string (ISO 8601 datetime, optional)",
  "current_class": "string (optional)",
  "current_subject": "string (optional)",
  "current_active_schedule": "object (optional, CurrentActiveScheduleSchema)",
  "recent_activities": "array of RecentActivitySchema (required)",
  "quick_stats": "array of QuickStatsSchema (required)",
  "upcoming_schedules": "array of UpcomingScheduleSchema (required)",
  "monthly_stats": "object (required)",
  "weekly_stats": "object (required)",
  "last_updated": "string (ISO 8601 datetime, required)"
}
```

### Recent Activity Schema

```json
{
  "id": "string (required)",
  "type": "string (required, enum: 'attendance' | 'schedule' | 'notification' | 'report')",
  "title": "string (required)",
  "description": "string (required)",
  "timestamp": "string (ISO 8601 datetime, required)",
  "status": "string (required, enum: 'success' | 'warning' | 'error' | 'info')",
  "status_color": "string (required, hex color)",
  "icon": "string (required)",
  "metadata": "object (optional)"
}
```

### Quick Stats Schema

```json
{
  "id": "string (required)",
  "title": "string (required)",
  "value": "string (required)",
  "icon": "string (required)",
  "color": "string (required, hex color)",
  "subtitle": "string (optional)",
  "metadata": "object (optional)"
}
```

### Upcoming Schedule Schema

```json
{
  "id": "string (required)",
  "title": "string (required)",
  "description": "string (required)",
  "start_time": "string (ISO 8601 datetime, required)",
  "end_time": "string (ISO 8601 datetime, required)",
  "location": "string (required)",
  "type": "string (required, enum: 'class' | 'exam' | 'event')",
  "status": "string (required, enum: 'upcoming' | 'ongoing' | 'completed' | 'cancelled')",
  "metadata": "object (optional)"
}
```

### Current Active Schedule Schema

```json
{
  "schedule_id": "string (required)",
  "subject_id": "string (required)",
  "subject_name": "string (required)",
  "subject_code": "string (required)",
  "class_id": "string (required)",
  "class_name": "string (required)",
  "class_code": "string (required)",
  "teacher_id": "string (required)",
  "teacher_name": "string (required)",
  "day_of_week": "string (required)",
  "start_time": "string (required, HH:mm format)",
  "end_time": "string (required, HH:mm format)",
  "room": "string (required)",
  "type": "string (required)",
  "is_currently_active": "boolean (required)",
  "status": "string (required, enum: 'upcoming' | 'ongoing' | 'completed')",
  "next_start_time": "string (ISO 8601 datetime, optional)",
  "next_end_time": "string (ISO 8601 datetime, optional)",
  "next_subject_name": "string (optional)",
  "next_class_name": "string (optional)",
  "next_room": "string (optional)"
}
```

## Notes untuk Backend Developer - Dashboard API

1. **Main Dashboard**:
   - Endpoint `/dashboard/main` harus mengembalikan semua data yang diperlukan untuk menampilkan dashboard utama
   - Data harus di-aggregate dari berbagai collection/tabel (users, attendance, schedules, statistics, dll)
   - Response untuk single dashboard bisa menggunakan format `dashboard` atau `data` sebagai key
   - Cache boleh digunakan untuk meningkatkan performa, tetapi harus di-refresh saat ada data baru

2. **Recent Activities**:
   - Activities harus di-sort berdasarkan `timestamp` descending (terbaru di atas)
   - Activity type harus salah satu dari: `attendance`, `schedule`, `notification`, `report`
   - Status harus salah satu dari: `success`, `warning`, `error`, `info`
   - Response untuk list activities bisa menggunakan format `activities` atau `data` sebagai key

3. **Quick Stats**:
   - Quick stats biasanya menampilkan statistik ringkas seperti "This Week", "This Month", dll
   - Value bisa berupa string format apapun yang sesuai (e.g., "5/5", "88%", "20 days")
   - Response untuk list stats bisa menggunakan format `quick_stats`, `stats`, atau `data` sebagai key

4. **Upcoming Schedules**:
   - Schedules harus di-filter untuk hanya menampilkan schedule yang `start_time` >= waktu saat ini
   - Status harus salah satu dari: `upcoming`, `ongoing`, `completed`, `cancelled`
   - Schedules harus di-sort berdasarkan `start_time` ascending (terdekat di atas)
   - Response untuk list schedules bisa menggunakan format `schedules` atau `data` sebagai key

5. **Monthly/Weekly Statistics**:
   - Jika stats tidak ditemukan untuk periode tertentu, return 404 dengan message "Stats not found"
   - Attendance rate dihitung sebagai: `((present_days + late_days) / total_working_days) * 100`
   - Response untuk stats bisa menggunakan format `stats` atau `data` sebagai key
   - Date format untuk period_start dan period_end adalah `YYYY-MM-DD` (date only)

6. **Today's Attendance Status**:
   - Endpoint harus mengecek apakah user sudah check-in hari ini
   - Status bisa: `present`, `late`, `absent`, `not_attended`
   - `is_late` adalah boolean yang menunjukkan apakah user terlambat saat check-in
   - Response untuk status bisa menggunakan format `status` atau `data` sebagai key

7. **Refresh Dashboard**:
   - Endpoint ini harus menghapus cache dan memaksa refresh data terbaru
   - Harus mengembalikan data dashboard yang sama seperti endpoint `/dashboard/main`
   - Berguna untuk pull-to-refresh functionality di mobile app

8. **Dashboard Analytics**:
   - Analytics harus dihitung secara real-time dari data attendance yang ada
   - Period type harus salah satu dari: `daily`, `weekly`, `monthly`, `yearly`
   - Attendance trends adalah array data per hari/periode untuk chart visualization
   - Subject performance menampilkan statistik per subject
   - Class comparison menampilkan perbandingan dengan siswa lain di kelas yang sama
   - Response untuk analytics bisa menggunakan format `analytics` atau `data` sebagai key

9. **Performance**:
   - Dashboard endpoint harus di-optimize untuk performa karena akan sering dipanggil
   - Disarankan menggunakan caching dengan TTL yang sesuai
   - Aggregation queries harus di-optimize untuk menghindari slow queries

10. **Real-time Updates**:
    - Untuk streaming functionality, client akan melakukan polling setiap 5 detik
    - Alternatifnya, backend bisa implement WebSocket untuk real-time updates yang lebih efisien

---

## Augmentation API Endpoints

Semua endpoint augmentation memerlukan autentikasi (Bearer Token).

### Augmentation Session Management

#### 33. Create Augmentation Session

Membuat session baru untuk proses augmentation foto siswa.

**Endpoint:** `POST /augmentation/sessions`

**Request Body:**

```json
{
  "user_id": "507f1f77bcf86cd799439011",
  "student_id": "507f1f77bcf86cd799439012",
  "student_name": "John Doe",
  "class_name": "10-A",
  "original_photo_urls": [
    "https://storage.com/photos/photo1.jpg",
    "https://storage.com/photos/photo2.jpg"
  ],
  "techniques": ["rotation", "flip", "brightness"],
  "resolution": "224x224",
  "output_format": "JPEG",
  "notes": "Augmentation untuk dataset training",
  "initiated_by": "507f1f77bcf86cd799439013"
}
```

**Response Success (201 Created):**

```json
{
  "success": true,
  "message": "Session created successfully",
  "session": {
    "id": "507f1f77bcf86cd799439015",
    "user_id": "507f1f77bcf86cd799439011",
    "student_id": "507f1f77bcf86cd799439012",
    "student_name": "John Doe",
    "class_name": "10-A",
    "status": "processing",
    "original_photo_count": 2,
    "augmented_photo_count": 0,
    "accuracy": 0.0,
    "duration": "0s",
    "start_time": "2024-01-15T10:00:00.000Z",
    "end_time": null,
    "notes": "Augmentation untuk dataset training",
    "error_message": null,
    "techniques": ["rotation", "flip", "brightness"],
    "resolution": "224x224",
    "output_format": "JPEG",
    "quality": "Good",
    "input_folder": "/input/session_123",
    "output_folder": "/output/session_123",
    "file_formats": ["JPEG"],
    "total_size": "0B",
    "initiated_by": "507f1f77bcf86cd799439013",
    "created_at": "2024-01-15T10:00:00.000Z",
    "updated_at": "2024-01-15T10:00:00.000Z"
  }
}
```

#### 34. Get Session by ID

**Endpoint:** `GET /augmentation/sessions/{id}`

**Response Success (200 OK):**

```json
{
  "success": true,
  "session": {
    "id": "507f1f77bcf86cd799439015",
    "user_id": "507f1f77bcf86cd799439011",
    "student_id": "507f1f77bcf86cd799439012",
    "student_name": "John Doe",
    "class_name": "10-A",
    "status": "completed",
    "original_photo_count": 2,
    "augmented_photo_count": 6,
    "accuracy": 0.95,
    "duration": "2m 15s",
    "start_time": "2024-01-15T10:00:00.000Z",
    "end_time": "2024-01-15T10:02:15.000Z",
    "techniques": ["rotation", "flip", "brightness"],
    "resolution": "224x224",
    "output_format": "JPEG",
    "quality": "Excellent",
    "input_folder": "/input/session_123",
    "output_folder": "/output/session_123",
    "file_formats": ["JPEG"],
    "total_size": "2.5MB",
    "created_at": "2024-01-15T10:00:00.000Z",
    "updated_at": "2024-01-15T10:02:15.000Z"
  }
}
```

#### 35. Get Sessions by User

Mendapatkan daftar session augmentation untuk user tertentu dengan pagination support.

**Endpoint:** `GET /augmentation/sessions/user`

**Query Parameters:**

- `user_id` (string, required): User ID
- `start_date` (string, ISO 8601, optional): Start date filter
- `end_date` (string, ISO 8601, optional): End date filter
- `status` (string, optional): Filter by status (`processing`, `completed`, `failed`, `cancelled`)
- `limit` (number, optional): Limit results (default: 20, max: 100)
- `offset` (number, optional): Pagination offset (default: 0)

**Response Success (200 OK):**

```json
{
  "success": true,
  "sessions": [
    {
      "id": "507f1f77bcf86cd799439015",
      "user_id": "507f1f77bcf86cd799439011",
      "student_id": "507f1f77bcf86cd799439012",
      "student_name": "John Doe",
      "class_name": "10-A",
      "status": "completed",
      "original_photo_count": 2,
      "augmented_photo_count": 6,
      "accuracy": 0.95,
      "duration": "2m 15s",
      "start_time": "2024-01-15T10:00:00.000Z",
      "end_time": "2024-01-15T10:02:15.000Z",
      "notes": "Augmentation untuk dataset training",
      "error_message": null,
      "techniques": ["rotation", "flip", "brightness"],
      "resolution": "224x224",
      "output_format": "JPEG",
      "quality": "Excellent",
      "input_folder": "/input/session_123",
      "output_folder": "/output/session_123",
      "file_formats": ["JPEG"],
      "total_size": "2.5MB",
      "initiated_by": "507f1f77bcf86cd799439013",
      "created_at": "2024-01-15T10:00:00.000Z",
      "updated_at": "2024-01-15T10:02:15.000Z"
    }
  ],
  "pagination": {
    "total": 100,
    "limit": 20,
    "offset": 0,
    "has_more": true
  }
}
```

**Catatan:**
- Endpoint ini digunakan untuk menampilkan history augmentation pada view `augmentation_history_view.dart`
- Response mencakup semua field yang diperlukan untuk menampilkan informasi detail session
- Pagination digunakan untuk mendukung "load more" functionality

#### 36. Get Sessions by Class

**Endpoint:** `GET /augmentation/sessions/class`

**Query Parameters:**

- `class_id` (string, required): Class ID
- `start_date` (string, ISO 8601, optional): Start date filter
- `end_date` (string, ISO 8601, optional): End date filter
- `status` (string, optional): Filter by status
- `limit` (number, optional): Limit results
- `offset` (number, optional): Pagination offset

#### 37. Update Session Status

**Endpoint:** `PUT /augmentation/sessions/{id}`

**Request Body:**

```json
{
  "status": "completed",
  "augmented_photo_count": 6,
  "accuracy": 0.95,
  "duration": "2m 15s",
  "error_message": null
}
```

**Response Success (200 OK):**

```json
{
  "success": true,
  "message": "Session updated successfully",
  "session": { ... }
}
```

#### 38. Delete Session

**Endpoint:** `DELETE /augmentation/sessions/{id}`

**Response Success (200 OK):**

```json
{
  "success": true,
  "message": "Session deleted successfully"
}
```

### Augmentation Photo Management

#### 39. Create Augmented Photo

**Endpoint:** `POST /augmentation/photos`

**Request Body:**

```json
{
  "session_id": "507f1f77bcf86cd799439015",
  "original_photo_url": "https://storage.com/photos/original.jpg",
  "augmented_photo_url": "https://storage.com/photos/augmented.jpg",
  "technique": "rotation",
  "description": "Rotasi 15°",
  "parameters": {
    "angle": 15,
    "interpolation": "bilinear"
  },
  "file_size": 245760,
  "file_format": "JPEG",
  "resolution": "224x224",
  "quality": 0.95
}
```

**Response Success (201 Created):**

```json
{
  "success": true,
  "message": "Photo created successfully",
  "photo": {
    "id": "507f1f77bcf86cd799439016",
    "session_id": "507f1f77bcf86cd799439015",
    "original_photo_url": "https://storage.com/photos/original.jpg",
    "augmented_photo_url": "https://storage.com/photos/augmented.jpg",
    "technique": "rotation",
    "description": "Rotasi 15°",
    "parameters": {
      "angle": 15,
      "interpolation": "bilinear"
    },
    "status": "completed",
    "error_message": null,
    "file_size": 245760,
    "file_format": "JPEG",
    "resolution": "224x224",
    "quality": 0.95,
    "created_at": "2024-01-15T10:01:00.000Z",
    "updated_at": "2024-01-15T10:01:00.000Z"
  }
}
```

#### 40. Get Photos by Session

**Endpoint:** `GET /augmentation/photos/session?session_id={sessionId}`

**Response Success (200 OK):**

```json
{
  "success": true,
  "photos": [
    {
      "id": "507f1f77bcf86cd799439016",
      "session_id": "507f1f77bcf86cd799439015",
      "original_photo_url": "https://storage.com/photos/original.jpg",
      "augmented_photo_url": "https://storage.com/photos/augmented.jpg",
      "technique": "rotation",
      "status": "completed",
      "created_at": "2024-01-15T10:01:00.000Z"
    }
  ]
}
```

#### 41. Update Photo Status

**Endpoint:** `PUT /augmentation/photos/{id}`

**Request Body:**

```json
{
  "status": "completed",
  "error_message": null
}
```

#### 42. Delete Photo

**Endpoint:** `DELETE /augmentation/photos/{id}`

### Augmentation Technique Management

#### 43. Get All Techniques

**Endpoint:** `GET /augmentation/techniques`

**Response Success (200 OK):**

```json
{
  "success": true,
  "techniques": [
    {
      "id": "507f1f77bcf86cd799439017",
      "name": "rotation",
      "display_name": "Rotation",
      "description": "Rotate image by specified angle",
      "category": "geometric",
      "is_active": true,
      "default_parameters": {
        "angle": 15,
        "interpolation": "bilinear"
      },
      "supported_formats": ["JPEG", "PNG"],
      "min_resolution": 64,
      "max_resolution": 4096,
      "processing_time": 0.5,
      "created_at": "2024-01-01T00:00:00.000Z",
      "updated_at": "2024-01-01T00:00:00.000Z"
    }
  ]
}
```

#### 44. Get Techniques by Category

**Endpoint:** `GET /augmentation/techniques/category?category={category}`

#### 45. Get Technique by ID

**Endpoint:** `GET /augmentation/techniques/{id}`

### Augmentation Analytics

#### 46. Get Analytics by User

**Endpoint:** `GET /augmentation/analytics/user`

**Query Parameters:**

- `user_id` (string, required): User ID
- `class_id` (string, required): Class ID
- `date` (string, YYYY-MM-DD, required): Date

**Response Success (200 OK):**

```json
{
  "success": true,
  "analytics": {
    "id": "507f1f77bcf86cd799439018",
    "user_id": "507f1f77bcf86cd799439011",
    "class_id": "507f1f77bcf86cd799439019",
    "date": "2024-01-15",
    "total_sessions": 10,
    "completed_sessions": 8,
    "failed_sessions": 2,
    "total_original_photos": 20,
    "total_augmented_photos": 60,
    "average_accuracy": 0.85,
    "average_processing_time": 2.5,
    "technique_usage": {
      "rotation": 15,
      "flip": 12,
      "brightness": 10
    },
    "technique_accuracy": {
      "rotation": 0.87,
      "flip": 0.75,
      "brightness": 0.82
    },
    "total_file_size": 15728640,
    "most_used_technique": "rotation",
    "success_rate": 0.8,
    "created_at": "2024-01-15T12:00:00.000Z",
    "updated_at": "2024-01-15T12:00:00.000Z"
  }
}
```

#### 47. Get Analytics by Class

**Endpoint:** `GET /augmentation/analytics/class`

**Query Parameters:**

- `class_id` (string, required): Class ID
- `start_date` (string, YYYY-MM-DD, required): Start date
- `end_date` (string, YYYY-MM-DD, required): End date

#### 48. Get Augmentation Summary

Mendapatkan ringkasan statistik augmentation untuk ditampilkan di summary card.

**Endpoint:** `GET /augmentation/summary`

**Query Parameters:**

- `class_id` (string, optional): Filter by class ID
- `start_date` (string, ISO 8601, optional): Start date filter
- `end_date` (string, ISO 8601, optional): End date filter

**Response Success (200 OK):**

```json
{
  "success": true,
  "summary": {
    "total_sessions": 100,
    "completed_sessions": 85,
    "pending_sessions": 10,
    "failed_sessions": 5,
    "total_photos": 500,
    "average_processing_time": 2.5,
    "most_used_technique": "rotation",
    "success_rate": 0.85,
    "total_users": 25,
    "total_students": 1245,
    "successful_augmentations": 1180,
    "needs_review": 65
  }
}
```

**Field Mapping untuk AugmentationHistoryView:**
- `total_students` atau `total_users`: Total siswa teraugmentasi
- `completed_sessions` atau `successful_augmentations`: Jumlah augmentasi berhasil
- `pending_sessions` atau `needs_review`: Jumlah yang perlu review

**Catatan:**
- Endpoint ini digunakan untuk menampilkan summary card di `augmentation_history_view.dart`
- Response mendukung field alternatif untuk kompatibilitas dengan berbagai versi backend

#### 49. Get Technique Usage Stats

**Endpoint:** `GET /augmentation/techniques/stats`

**Query Parameters:**

- `class_id` (string, optional): Filter by class
- `start_date` (string, ISO 8601, optional): Start date
- `end_date` (string, ISO 8601, optional): End date

**Response Success (200 OK):**

```json
{
  "success": true,
  "stats": [
    {
      "technique": "rotation",
      "usage_count": 150,
      "success_rate": 0.87,
      "average_processing_time": 2.3
    },
    {
      "technique": "flip",
      "usage_count": 120,
      "success_rate": 0.75,
      "average_processing_time": 1.8
    }
  ]
}
```

### File Management

#### 50. Upload Photo

**Endpoint:** `POST /augmentation/upload`

**Request:** Multipart form data

- `file` (file, required): Photo file
- `session_id` (string, required): Session ID
- `photo_type` (string, required): `original` or `augmented`

**Response Success (200 OK):**

```json
{
  "success": true,
  "url": "https://storage.com/photos/uploaded_photo.jpg"
}
```

#### 51. Generate Download URL

**Endpoint:** `GET /augmentation/photo/download?photo_url={url}`

**Response Success (200 OK):**

```json
{
  "success": true,
  "download_url": "https://storage.com/photos/photo.jpg?download=true&token=abc123"
}
```

### Validation

#### 52. Validate Session Parameters

**Endpoint:** `POST /augmentation/validate/session`

**Request Body:**

```json
{
  "photo_urls": ["https://storage.com/photo1.jpg"],
  "technique_ids": ["507f1f77bcf86cd799439017"],
  "resolution": "224x224",
  "output_format": "JPEG"
}
```

**Response Success (200 OK):**

```json
{
  "success": true,
  "is_valid": true,
  "errors": [],
  "warnings": [],
  "supported_formats": ["JPEG", "PNG", "WEBP"],
  "max_photos": 10,
  "min_photos": 1
}
```

## Augmentation Object Schemas

### Augmentation Session Schema

```json
{
  "id": "string (required)",
  "user_id": "string (required)",
  "student_id": "string (required)",
  "student_name": "string (required)",
  "class_name": "string (required)",
  "status": "string (required, enum: 'processing' | 'completed' | 'failed' | 'cancelled')",
  "original_photo_count": "number (required)",
  "augmented_photo_count": "number (required)",
  "accuracy": "number (required, 0-1)",
  "duration": "string (required, e.g., '2m 15s')",
  "start_time": "string (ISO 8601 datetime, required)",
  "end_time": "string (ISO 8601 datetime, optional)",
  "notes": "string (optional)",
  "error_message": "string (optional)",
  "techniques": "array of strings (required)",
  "resolution": "string (required, e.g., '224x224')",
  "output_format": "string (required, e.g., 'JPEG')",
  "quality": "string (required, e.g., 'Good', 'Excellent')",
  "input_folder": "string (required)",
  "output_folder": "string (required)",
  "file_formats": "array of strings (required)",
  "total_size": "string (required, e.g., '2.5MB')",
  "initiated_by": "string (optional)",
  "created_at": "string (ISO 8601 datetime, required)",
  "updated_at": "string (ISO 8601 datetime, required)"
}
```

### Augmentation Photo Schema

```json
{
  "id": "string (required)",
  "session_id": "string (required)",
  "original_photo_url": "string (required)",
  "augmented_photo_url": "string (required)",
  "technique": "string (required)",
  "description": "string (required)",
  "parameters": "object (required)",
  "status": "string (required, enum: 'processing' | 'completed' | 'failed')",
  "error_message": "string (optional)",
  "file_size": "number (required, bytes)",
  "file_format": "string (required, e.g., 'JPEG')",
  "resolution": "string (required, e.g., '224x224')",
  "quality": "number (required, 0-1)",
  "created_at": "string (ISO 8601 datetime, required)",
  "updated_at": "string (ISO 8601 datetime, required)"
}
```

### Augmentation Technique Schema

```json
{
  "id": "string (required)",
  "name": "string (required)",
  "display_name": "string (required)",
  "description": "string (required)",
  "category": "string (required)",
  "is_active": "boolean (required)",
  "default_parameters": "object (required)",
  "supported_formats": "array of strings (required)",
  "min_resolution": "number (required)",
  "max_resolution": "number (required)",
  "processing_time": "number (required, seconds)",
  "created_at": "string (ISO 8601 datetime, required)",
  "updated_at": "string (ISO 8601 datetime, required)"
}
```

### Augmentation Analytics Schema

```json
{
  "id": "string (required)",
  "user_id": "string (required)",
  "class_id": "string (required)",
  "date": "string (required, YYYY-MM-DD)",
  "total_sessions": "number (required)",
  "completed_sessions": "number (required)",
  "failed_sessions": "number (required)",
  "total_original_photos": "number (required)",
  "total_augmented_photos": "number (required)",
  "average_accuracy": "number (required, 0-1)",
  "average_processing_time": "number (required, seconds)",
  "technique_usage": "object (required, technique -> count)",
  "technique_accuracy": "object (required, technique -> accuracy)",
  "total_file_size": "number (required, bytes)",
  "most_used_technique": "string (required)",
  "success_rate": "number (required, 0-1)",
  "created_at": "string (ISO 8601 datetime, required)",
  "updated_at": "string (ISO 8601 datetime, required)"
}
```

## Notes untuk Backend Developer - Augmentation API

1. **Session Management**:
   - Status session harus salah satu dari: `processing`, `completed`, `failed`, `cancelled`
   - Response untuk list sessions bisa menggunakan format `sessions` atau `data` sebagai key
   - Response untuk single session bisa menggunakan format `session` atau `data` sebagai key
   - Timestamps harus dalam format ISO 8601

2. **Photo Management**:
   - Status photo harus salah satu dari: `processing`, `completed`, `failed`
   - File size dalam bytes
   - Quality adalah number 0-1 (bukan percentage)
   - Response untuk list photos bisa menggunakan format `photos` atau `data` sebagai key

3. **Technique Management**:
   - Semua technique yang di-return harus `is_active: true` (kecuali request spesifik untuk semua)
   - Processing time dalam detik
   - Resolution min/max dalam pixels

4. **Analytics**:
   - Analytics harus dihitung secara real-time dari data sessions dan photos
   - Date format untuk analytics adalah `YYYY-MM-DD` (date only)
   - Technique usage dan accuracy adalah object dengan technique name sebagai key

5. **File Management**:
   - Upload endpoint harus menerima multipart form data
   - Download URL harus memiliki expiration time untuk security
   - File storage harus terintegrasi dengan cloud storage (AWS S3, Google Cloud Storage, dll)

---

## Schedule Analytics API Endpoints

Semua endpoint schedule analytics memerlukan autentikasi (Bearer Token).

---

## 52. Get Schedule Analytics by User

Mendapatkan daftar analytics schedule berdasarkan user ID dengan optional filters.

### Request

**Endpoint:** `GET /schedule/analytics/user`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID
- `subject_id` (string, optional): Filter by subject ID
- `class_id` (string, optional): Filter by class ID
- `start_date` (string, optional): Start date (format: YYYY-MM-DD)
- `end_date` (string, optional): End date (format: YYYY-MM-DD)

**Contoh:**

```
GET /schedule/analytics/user?user_id=507f1f77bcf86cd799439011&start_date=2024-01-01&end_date=2024-01-31
```

### Response Success (200 OK)

```json
{
  "success": true,
  "analytics": [
    {
      "id": "507f1f77bcf86cd799439017",
      "user_id": "507f1f77bcf86cd799439011",
      "subject_id": "507f1f77bcf86cd799439012",
      "class_id": "507f1f77bcf86cd799439016",
      "date": "2024-01-15",
      "total_sessions": 10,
      "completed_sessions": 8,
      "cancelled_sessions": 1,
      "rescheduled_sessions": 1,
      "completion_rate": 80.0,
      "attendance_rate": 85.0,
      "total_students": 30,
      "present_students": 25,
      "late_students": 3,
      "absent_students": 2,
      "average_duration": 90.0,
      "most_active_day": "Monday",
      "most_active_time": "08:00-09:30",
      "room_utilization": {
        "A-101": 0.85,
        "B-202": 0.70
      },
      "teacher_workload": {
        "hours": 20,
        "classes": 5
      },
      "subject_performance": {
        "average_score": 85.5
      },
      "created_at": "2024-01-15T12:00:00.000Z",
      "updated_at": "2024-01-15T12:00:00.000Z"
    }
  ]
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif.

---

## 53. Get Schedule Analytics by Class

Mendapatkan daftar analytics schedule berdasarkan class ID dengan optional filters.

### Request

**Endpoint:** `GET /schedule/analytics/class`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `class_id` (string, required): Class ID
- `subject_id` (string, optional): Filter by subject ID
- `start_date` (string, optional): Start date (format: YYYY-MM-DD)
- `end_date` (string, optional): End date (format: YYYY-MM-DD)

### Response Success (200 OK)

```json
{
  "success": true,
  "analytics": [...]
}
```

---

## 54. Get Schedule Analytics by Subject

Mendapatkan daftar analytics schedule berdasarkan subject ID dengan optional filters.

### Request

**Endpoint:** `GET /schedule/analytics/subject`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `subject_id` (string, required): Subject ID
- `class_id` (string, optional): Filter by class ID
- `start_date` (string, optional): Start date (format: YYYY-MM-DD)
- `end_date` (string, optional): End date (format: YYYY-MM-DD)

---

## 55. Get Schedule Analytics by ID

Mendapatkan detail analytics schedule berdasarkan ID.

### Request

**Endpoint:** `GET /schedule/analytics/{id}`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Analytics ID

### Response Success (200 OK)

```json
{
  "success": true,
  "analytics": {
    "id": "507f1f77bcf86cd799439017",
    "user_id": "507f1f77bcf86cd799439011",
    "subject_id": "507f1f77bcf86cd799439012",
    "class_id": "507f1f77bcf86cd799439016",
    "date": "2024-01-15",
    "total_sessions": 10,
    "completed_sessions": 8,
    "cancelled_sessions": 1,
    "rescheduled_sessions": 1,
    "completion_rate": 80.0,
    "attendance_rate": 85.0,
    "total_students": 30,
    "present_students": 25,
    "late_students": 3,
    "absent_students": 2,
    "average_duration": 90.0,
    "most_active_day": "Monday",
    "most_active_time": "08:00-09:30",
    "room_utilization": {},
    "teacher_workload": {},
    "subject_performance": {},
    "created_at": "2024-01-15T12:00:00.000Z",
    "updated_at": "2024-01-15T12:00:00.000Z"
  }
}
```

---

## 56. Calculate Schedule Analytics

Menghitung analytics schedule untuk user, subject, class, dan date tertentu.

### Request

**Endpoint:** `POST /schedule/analytics/calculate`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "user_id": "507f1f77bcf86cd799439011",
  "subject_id": "507f1f77bcf86cd799439012",
  "class_id": "507f1f77bcf86cd799439016",
  "date": "2024-01-15"
}
```

### Response Success (200 OK atau 201 Created)

```json
{
  "success": true,
  "analytics": {
    "id": "507f1f77bcf86cd799439017",
    "user_id": "507f1f77bcf86cd799439011",
    "subject_id": "507f1f77bcf86cd799439012",
    "class_id": "507f1f77bcf86cd799439016",
    "date": "2024-01-15",
    "total_sessions": 10,
    "completed_sessions": 8,
    "completion_rate": 80.0,
    "attendance_rate": 85.0,
    "created_at": "2024-01-15T12:00:00.000Z",
    "updated_at": "2024-01-15T12:00:00.000Z"
  }
}
```

---

## 57. Delete Schedule Analytics

Menghapus analytics schedule berdasarkan ID.

### Request

**Endpoint:** `DELETE /schedule/analytics/{id}`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Analytics ID

### Response Success (200 OK atau 204 No Content)

```json
{
  "success": true,
  "message": "Analytics deleted successfully"
}
```

---

## Schedule Reports API Endpoints

---

## 58. Get Schedule Reports by User

Mendapatkan daftar schedule reports berdasarkan user ID.

### Request

**Endpoint:** `GET /schedule/reports/user`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID
- `report_type` (string, optional): Filter by report type
- `limit` (number, optional): Limit jumlah hasil
- `offset` (number, optional): Offset untuk pagination

### Response Success (200 OK)

```json
{
  "success": true,
  "reports": [
    {
      "id": "507f1f77bcf86cd799439018",
      "title": "Schedule Report January 2024",
      "description": "Monthly schedule report",
      "report_type": "monthly",
      "generated_by": "507f1f77bcf86cd799439011",
      "filters": {
        "start_date": "2024-01-01",
        "end_date": "2024-01-31"
      },
      "data": {},
      "file_path": null,
      "is_public": false,
      "expires_at": null,
      "created_at": "2024-01-15T12:00:00.000Z",
      "updated_at": "2024-01-15T12:00:00.000Z"
    }
  ]
}
```

---

## 59. Get Schedule Report by ID

Mendapatkan detail schedule report berdasarkan ID.

### Request

**Endpoint:** `GET /schedule/reports/{id}`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Report ID

### Response Success (200 OK)

```json
{
  "success": true,
  "report": {
    "id": "507f1f77bcf86cd799439018",
    "title": "Schedule Report January 2024",
    "description": "Monthly schedule report",
    "report_type": "monthly",
    "generated_by": "507f1f77bcf86cd799439011",
    "filters": {},
    "data": {},
    "file_path": null,
    "is_public": false,
    "expires_at": null,
    "created_at": "2024-01-15T12:00:00.000Z",
    "updated_at": "2024-01-15T12:00:00.000Z"
  }
}
```

---

## 60. Generate Schedule Report

Membuat schedule report baru.

### Request

**Endpoint:** `POST /schedule/reports/generate`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "title": "Schedule Report January 2024",
  "description": "Monthly schedule report",
  "report_type": "monthly",
  "generated_by": "507f1f77bcf86cd799439011",
  "filters": {
    "start_date": "2024-01-01",
    "end_date": "2024-01-31",
    "class_id": "507f1f77bcf86cd799439016"
  }
}
```

### Response Success (201 Created)

```json
{
  "success": true,
  "message": "Report generated successfully",
  "report": {
    "id": "507f1f77bcf86cd799439018",
    "title": "Schedule Report January 2024",
    "report_type": "monthly",
    "created_at": "2024-01-15T12:00:00.000Z"
  }
}
```

---

## 61. Update Schedule Report

Memperbarui schedule report yang sudah ada.

### Request

**Endpoint:** `PUT /schedule/reports/{id}`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Report ID

**Request Body:**

```json
{
  "title": "Updated Report Title",
  "description": "Updated description",
  "data": {},
  "is_public": true,
  "expires_at": "2024-12-31T23:59:59.000Z"
}
```

**Catatan:** Semua field dalam request body adalah optional.

---

## 62. Delete Schedule Report

Menghapus schedule report berdasarkan ID.

### Request

**Endpoint:** `DELETE /schedule/reports/{id}`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Report ID

---

## Schedule Utilization API Endpoints

---

## 63. Get Utilization by Room

Mendapatkan utilization schedule berdasarkan room ID.

### Request

**Endpoint:** `GET /schedule/utilization/room`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `room_id` (string, required): Room ID
- `day_of_week` (string, optional): Filter by day of week (e.g., "monday", "tuesday")
- `start_date` (string, optional): Start date (format: YYYY-MM-DD)
- `end_date` (string, optional): End date (format: YYYY-MM-DD)

### Response Success (200 OK)

```json
{
  "success": true,
  "utilization": [
    {
      "id": "507f1f77bcf86cd799439019",
      "room_id": "507f1f77bcf86cd799439020",
      "room_name": "A-101",
      "day_of_week": "monday",
      "time_slot": "08:00-09:30",
      "utilization_count": 5,
      "utilization_percentage": 85.5,
      "total_capacity": 30,
      "used_capacity": 25,
      "most_used_subject": "Mathematics",
      "most_used_teacher": "John Doe",
      "date": "2024-01-15",
      "created_at": "2024-01-15T12:00:00.000Z",
      "updated_at": "2024-01-15T12:00:00.000Z"
    }
  ]
}
```

---

## 64. Get Utilization by Day

Mendapatkan utilization schedule berdasarkan day of week.

### Request

**Endpoint:** `GET /schedule/utilization/day`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `day_of_week` (string, required): Day of week (e.g., "monday", "tuesday")
- `date` (string, optional): Specific date (format: YYYY-MM-DD)

---

## 65. Get Utilization by Time Slot

Mendapatkan utilization schedule berdasarkan time slot.

### Request

**Endpoint:** `GET /schedule/utilization/time-slot`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `time_slot` (string, required): Time slot (e.g., "08:00-09:30")
- `date` (string, optional): Specific date (format: YYYY-MM-DD)

---

## 66. Calculate Utilization

Menghitung utilization untuk room, day, time slot, dan date tertentu.

### Request

**Endpoint:** `POST /schedule/utilization/calculate`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "room_id": "507f1f77bcf86cd799439020",
  "day_of_week": "monday",
  "time_slot": "08:00-09:30",
  "date": "2024-01-15"
}
```

### Response Success (200 OK atau 201 Created)

```json
{
  "success": true,
  "utilization": {
    "id": "507f1f77bcf86cd799439019",
    "room_id": "507f1f77bcf86cd799439020",
    "room_name": "A-101",
    "day_of_week": "monday",
    "time_slot": "08:00-09:30",
    "utilization_percentage": 85.5,
    "created_at": "2024-01-15T12:00:00.000Z"
  }
}
```

---

## Schedule Dashboard Analytics API Endpoints

---

## 67. Get Dashboard Stats

Mendapatkan statistik dashboard untuk user tertentu.

### Request

**Endpoint:** `GET /schedule/analytics/dashboard-stats`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID
- `start_date` (string, optional): Start date (format: YYYY-MM-DD)
- `end_date` (string, optional): End date (format: YYYY-MM-DD)

### Response Success (200 OK)

```json
{
  "success": true,
  "stats": {
    "total_sessions": 100,
    "completed_sessions": 85,
    "cancelled_sessions": 10,
    "rescheduled_sessions": 5,
    "completion_rate": 85.0,
    "attendance_rate": 88.5,
    "average_duration": 90.0,
    "most_active_day": "Monday",
    "most_active_time": "08:00-09:30"
  }
}
```

---

## 68. Get Class Performance

Mendapatkan performa class berdasarkan class ID.

### Request

**Endpoint:** `GET /schedule/analytics/class-performance`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `class_id` (string, required): Class ID
- `start_date` (string, optional): Start date (format: YYYY-MM-DD)
- `end_date` (string, optional): End date (format: YYYY-MM-DD)

### Response Success (200 OK)

```json
{
  "success": true,
  "performance": {
    "class_id": "507f1f77bcf86cd799439016",
    "class_name": "10-A",
    "total_sessions": 50,
    "average_attendance_rate": 88.5,
    "average_completion_rate": 90.0,
    "top_subjects": ["Mathematics", "Physics"],
    "performance_trend": []
  }
}
```

---

## 69. Get Teacher Workload

Mendapatkan workload teacher berdasarkan teacher ID.

### Request

**Endpoint:** `GET /schedule/analytics/teacher-workload`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `teacher_id` (string, required): Teacher ID
- `start_date` (string, optional): Start date (format: YYYY-MM-DD)
- `end_date` (string, optional): End date (format: YYYY-MM-DD)

### Response Success (200 OK)

```json
{
  "success": true,
  "workload": {
    "teacher_id": "507f1f77bcf86cd799439015",
    "teacher_name": "John Doe",
    "total_hours": 40,
    "total_classes": 20,
    "average_hours_per_week": 20,
    "classes_by_subject": {
      "Mathematics": 10,
      "Physics": 10
    }
  }
}
```

---

## 70. Get Room Efficiency

Mendapatkan efisiensi penggunaan ruangan.

### Request

**Endpoint:** `GET /schedule/analytics/room-efficiency`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `start_date` (string, optional): Start date (format: YYYY-MM-DD)
- `end_date` (string, optional): End date (format: YYYY-MM-DD)

### Response Success (200 OK)

```json
{
  "success": true,
  "efficiency": {
    "total_rooms": 20,
    "average_utilization": 75.5,
    "most_utilized_rooms": [
      {
        "room_id": "507f1f77bcf86cd799439020",
        "room_name": "A-101",
        "utilization_percentage": 95.0
      }
    ],
    "least_utilized_rooms": []
  }
}
```

---

## Schedule Analytics Object Schemas

### Schedule Analytics Schema

```json
{
  "id": "string (required)",
  "user_id": "string (required)",
  "subject_id": "string (required)",
  "class_id": "string (required)",
  "date": "string (required, format: YYYY-MM-DD)",
  "total_sessions": "number (required)",
  "completed_sessions": "number (required)",
  "cancelled_sessions": "number (required)",
  "rescheduled_sessions": "number (required)",
  "completion_rate": "number (required, 0-100)",
  "attendance_rate": "number (required, 0-100)",
  "total_students": "number (required)",
  "present_students": "number (required)",
  "late_students": "number (required)",
  "absent_students": "number (required)",
  "average_duration": "number (required, minutes)",
  "most_active_day": "string (required)",
  "most_active_time": "string (required)",
  "room_utilization": "object (required)",
  "teacher_workload": "object (required)",
  "subject_performance": "object (required)",
  "created_at": "string (ISO 8601 datetime, required)",
  "updated_at": "string (ISO 8601 datetime, required)"
}
```

### Schedule Report Schema

```json
{
  "id": "string (required)",
  "title": "string (required)",
  "description": "string (optional)",
  "report_type": "string (required, enum: 'daily' | 'weekly' | 'monthly' | 'semester' | 'custom')",
  "generated_by": "string (required)",
  "filters": "object (required)",
  "data": "object (required)",
  "file_path": "string (optional)",
  "is_public": "boolean (optional, default: false)",
  "expires_at": "string (ISO 8601 datetime, optional)",
  "created_at": "string (ISO 8601 datetime, required)",
  "updated_at": "string (ISO 8601 datetime, required)"
}
```

### Schedule Utilization Schema

```json
{
  "id": "string (required)",
  "room_id": "string (required)",
  "room_name": "string (required)",
  "day_of_week": "string (required, enum: 'monday' | 'tuesday' | 'wednesday' | 'thursday' | 'friday' | 'saturday' | 'sunday')",
  "time_slot": "string (required)",
  "utilization_count": "number (required)",
  "utilization_percentage": "number (required, 0-100)",
  "total_capacity": "number (required)",
  "used_capacity": "number (required)",
  "most_used_subject": "string (optional)",
  "most_used_teacher": "string (optional)",
  "date": "string (required, format: YYYY-MM-DD)",
  "created_at": "string (ISO 8601 datetime, required)",
  "updated_at": "string (ISO 8601 datetime, required)"
}
```

## Notes untuk Backend Developer - Schedule Analytics API

1. **Schedule Analytics**:
   - Date format untuk semua endpoints adalah `YYYY-MM-DD` (date only, tanpa waktu)
   - Completion rate dihitung sebagai: `(completed_sessions / total_sessions) * 100`
   - Attendance rate dihitung sebagai: `((present_students + late_students) / total_students) * 100`
   - Response untuk list analytics bisa menggunakan format `analytics` atau `data` sebagai key
   - Response untuk single analytics bisa menggunakan format `analytics` atau `data` sebagai key
   - Day of week harus dalam lowercase (e.g., "monday", "tuesday")
   - Time slot format: "HH:mm-HH:mm" (e.g., "08:00-09:30")

2. **Schedule Reports**:
   - Report type harus salah satu dari: `daily`, `weekly`, `monthly`, `semester`, `custom`
   - Response untuk list reports bisa menggunakan format `reports` atau `data` sebagai key
   - Response untuk single report bisa menggunakan format `report` atau `data` sebagai key
   - Filters harus berupa object dengan struktur bebas sesuai kebutuhan report type

3. **Schedule Utilization**:
   - Utilization percentage dihitung sebagai: `(used_capacity / total_capacity) * 100`
   - Day of week harus salah satu dari: `monday`, `tuesday`, `wednesday`, `thursday`, `friday`, `saturday`, `sunday` (lowercase)
   - Response untuk list utilization bisa menggunakan format `utilization` atau `data` sebagai key
   - Time slot harus dalam format "HH:mm-HH:mm"

4. **Dashboard Analytics**:
   - Endpoint dashboard stats, class performance, teacher workload, dan room efficiency harus mengembalikan object dengan struktur fleksibel sesuai kebutuhan
   - Response bisa menggunakan format `stats`, `performance`, `workload`, `efficiency`, atau `data` sebagai key

5. **Error Handling**:
   - Semua error response harus mengikuti format standar dengan `success: false`, `message`, dan `code`
   - 404 Not Found untuk resource yang tidak ditemukan
   - 400 Bad Request untuk request yang tidak valid
   - 401 Unauthorized untuk request tanpa autentikasi atau token expired

---

## Subject Analytics API Endpoints

Semua endpoint subject analytics memerlukan autentikasi (Bearer Token).

---

## 71. Calculate Subject Analytics

Menghitung analytics untuk subject, class, teacher, dan date tertentu.

### Request

**Endpoint:** `POST /subject/analytics/calculate`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "subject_id": "507f1f77bcf86cd799439012",
  "class_id": "507f1f77bcf86cd799439014",
  "teacher_id": "507f1f77bcf86cd799439013",
  "date": "2024-01-15"
}
```

**Field Descriptions:**

- `subject_id` (string, required): ID subject/mata pelajaran
- `class_id` (string, required): ID class/kelas
- `teacher_id` (string, required): ID teacher/guru
- `date` (string, required): Tanggal dalam format YYYY-MM-DD

### Response Success (200 OK atau 201 Created)

```json
{
  "success": true,
  "message": "Subject analytics calculated successfully",
  "analytics": {
    "id": "507f1f77bcf86cd799439020",
    "subject_id": "507f1f77bcf86cd799439012",
    "class_id": "507f1f77bcf86cd799439014",
    "teacher_id": "507f1f77bcf86cd799439013",
    "date": "2024-01-15",
    "total_sessions": 10,
    "completed_sessions": 8,
    "cancelled_sessions": 1,
    "rescheduled_sessions": 1,
    "completion_rate": 80.0,
    "attendance_rate": 85.0,
    "total_students": 30,
    "present_students": 25,
    "late_students": 3,
    "absent_students": 2,
    "average_duration": 90.0,
    "most_active_day": "Monday",
    "most_active_time": "08:00",
    "room_utilization": {
      "total_rooms": 1,
      "utilized_rooms": 1,
      "utilization_rate": 100.0
    },
    "teacher_workload": {
      "total_hours": 12.0,
      "sessions_count": 8,
      "average_session_duration": 90.0
    },
    "subject_performance": {
      "completion_rate": 80.0,
      "attendance_rate": 85.0,
      "total_students": 30,
      "present_percentage": 83.33
    },
    "created_at": "2024-01-15T12:00:00.000Z",
    "updated_at": "2024-01-15T12:00:00.000Z"
  }
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif.

---

## 72. Get Subject Analytics by Date Range

Mendapatkan daftar analytics subject berdasarkan date range dengan optional pagination.

### Request

**Endpoint:** `GET /subject/analytics/date-range`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `subject_id` (string, required): Subject ID
- `start_date` (string, required): Start date (format: YYYY-MM-DD)
- `end_date` (string, required): End date (format: YYYY-MM-DD)
- `limit` (number, optional): Limit jumlah hasil
- `offset` (number, optional): Offset untuk pagination

**Contoh:**

```
GET /subject/analytics/date-range?subject_id=507f1f77bcf86cd799439012&start_date=2024-01-01&end_date=2024-01-31&limit=10&offset=0
```

### Response Success (200 OK)

```json
{
  "success": true,
  "analytics": [
    {
      "id": "507f1f77bcf86cd799439020",
      "subject_id": "507f1f77bcf86cd799439012",
      "class_id": "507f1f77bcf86cd799439014",
      "teacher_id": "507f1f77bcf86cd799439013",
      "date": "2024-01-15",
      "total_sessions": 10,
      "completed_sessions": 8,
      "completion_rate": 80.0,
      "attendance_rate": 85.0,
      "created_at": "2024-01-15T12:00:00.000Z",
      "updated_at": "2024-01-15T12:00:00.000Z"
    }
  ]
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif.

---

## 73. Get Subject Analytics by Class

Mendapatkan daftar analytics subject berdasarkan class ID.

### Request

**Endpoint:** `GET /subject/analytics/class`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `class_id` (string, required): Class ID
- `start_date` (string, required): Start date (format: YYYY-MM-DD)
- `end_date` (string, required): End date (format: YYYY-MM-DD)
- `limit` (number, optional): Limit jumlah hasil
- `offset` (number, optional): Offset untuk pagination

---

## 74. Get Subject Analytics by Teacher

Mendapatkan daftar analytics subject berdasarkan teacher ID.

### Request

**Endpoint:** `GET /subject/analytics/teacher`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `teacher_id` (string, required): Teacher ID
- `start_date` (string, required): Start date (format: YYYY-MM-DD)
- `end_date` (string, required): End date (format: YYYY-MM-DD)
- `limit` (number, optional): Limit jumlah hasil
- `offset` (number, optional): Offset untuk pagination

---

## 75. Get Subject Dashboard Stats

Mendapatkan statistik dashboard untuk subject tertentu.

### Request

**Endpoint:** `GET /subject/analytics/dashboard-stats`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `subject_id` (string, required): Subject ID
- `start_date` (string, optional): Start date (format: YYYY-MM-DD)
- `end_date` (string, optional): End date (format: YYYY-MM-DD)

### Response Success (200 OK)

```json
{
  "success": true,
  "stats": {
    "total_sessions": 100,
    "completed_sessions": 85,
    "total_students": 300,
    "average_attendance_rate": 85.5,
    "average_completion_rate": 85.0,
    "total_present_students": 250,
    "total_late_students": 30,
    "total_absent_students": 20
  }
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif.

---

## 76. Get Subject Performance Metrics

Mendapatkan metrics performa untuk subject tertentu.

### Request

**Endpoint:** `GET /subject/analytics/performance-metrics`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `subject_id` (string, required): Subject ID
- `start_date` (string, optional): Start date (format: YYYY-MM-DD)
- `end_date` (string, optional): End date (format: YYYY-MM-DD)

### Response Success (200 OK)

```json
{
  "success": true,
  "metrics": {
    "average_completion_rate": 85.0,
    "average_attendance_rate": 85.5,
    "average_duration": 90.0,
    "total_sessions": 100,
    "completed_sessions": 85
  }
}
```

**Catatan:** Response juga bisa menggunakan format `data` sebagai alternatif.

---

## 77. Process Batch Subject Analytics

Memproses analytics untuk multiple subjects dan classes dalam batch.

### Request

**Endpoint:** `POST /subject/analytics/batch`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "subject_ids": ["507f1f77bcf86cd799439012", "507f1f77bcf86cd799439016"],
  "class_ids": ["507f1f77bcf86cd799439014", "507f1f77bcf86cd799439018"],
  "start_date": "2024-01-01",
  "end_date": "2024-01-31"
}
```

### Response Success (200 OK atau 201 Created)

```json
{
  "success": true,
  "message": "Batch processing completed",
  "analytics": [
    {
      "id": "507f1f77bcf86cd799439020",
      "subject_id": "507f1f77bcf86cd799439012",
      "class_id": "507f1f77bcf86cd799439014",
      "date": "2024-01-15",
      "total_sessions": 10,
      "completed_sessions": 8,
      "created_at": "2024-01-15T12:00:00.000Z"
    }
  ]
}
```

---

## 78. Export Subject Analytics Data

Mengekspor data analytics subject dalam format tertentu.

### Request

**Endpoint:** `GET /subject/analytics/export`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `subject_id` (string, required): Subject ID
- `format` (string, required): Format export (`json`, `csv`, `excel`)
- `start_date` (string, optional): Start date (format: YYYY-MM-DD)
- `end_date` (string, optional): End date (format: YYYY-MM-DD)

### Response Success (200 OK)

```json
{
  "success": true,
  "export": {
    "subject_id": "507f1f77bcf86cd799439012",
    "format": "json",
    "start_date": "2024-01-01",
    "end_date": "2024-01-31",
    "total_records": 50,
    "data": [...],
    "exported_at": "2024-01-15T12:00:00.000Z"
  }
}
```

---

## Subject Reports API Endpoints

---

## 79. Generate Subject Report

Membuat laporan subject berdasarkan tipe dan filter yang ditentukan.

### Request

**Endpoint:** `POST /subject/reports/generate`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "title": "Subject Report January 2024",
  "description": "Monthly subject report",
  "report_type": "monthly",
  "generated_by": "507f1f77bcf86cd799439011",
  "filters": {
    "subject_id": "507f1f77bcf86cd799439012",
    "class_id": "507f1f77bcf86cd799439014",
    "start_date": "2024-01-01",
    "end_date": "2024-01-31"
  }
}
```

**Field Descriptions:**

- `title` (string, required): Judul report
- `description` (string, required): Deskripsi report
- `report_type` (string, required): Tipe report (`daily`, `weekly`, `monthly`, `semester`, `custom`)
- `generated_by` (string, required): ID user yang membuat report
- `filters` (object, required): Filter untuk report

### Response Success (201 Created)

```json
{
  "success": true,
  "message": "Report generated successfully",
  "report": {
    "id": "507f1f77bcf86cd799439021",
    "title": "Subject Report January 2024",
    "description": "Monthly subject report",
    "report_type": "monthly",
    "generated_by": "507f1f77bcf86cd799439011",
    "filters": {
      "subject_id": "507f1f77bcf86cd799439012",
      "start_date": "2024-01-01",
      "end_date": "2024-01-31"
    },
    "data": {
      "analytics": [...],
      "total_records": 50
    },
    "file_path": null,
    "is_public": false,
    "expires_at": null,
    "created_at": "2024-01-15T12:00:00.000Z",
    "updated_at": "2024-01-15T12:00:00.000Z"
  }
}
```

---

## 80. Get Subject Reports by User

Mendapatkan daftar report subject yang dibuat oleh user tertentu.

### Request

**Endpoint:** `GET /subject/reports/user`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `user_id` (string, required): User ID
- `report_type` (string, optional): Filter by report type
- `start_date` (string, optional): Start date filter (ISO 8601)
- `end_date` (string, optional): End date filter (ISO 8601)
- `limit` (number, optional): Limit jumlah hasil
- `offset` (number, optional): Offset untuk pagination

### Response Success (200 OK)

```json
{
  "success": true,
  "reports": [
    {
      "id": "507f1f77bcf86cd799439021",
      "title": "Subject Report January 2024",
      "report_type": "monthly",
      "generated_by": "507f1f77bcf86cd799439011",
      "created_at": "2024-01-15T12:00:00.000Z"
    }
  ]
}
```

---

## 81. Get Subject Report by ID

Mendapatkan detail report subject berdasarkan ID.

### Request

**Endpoint:** `GET /subject/reports/{id}`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Report ID

### Response Success (200 OK)

```json
{
  "success": true,
  "report": {
    "id": "507f1f77bcf86cd799439021",
    "title": "Subject Report January 2024",
    "description": "Monthly subject report",
    "report_type": "monthly",
    "generated_by": "507f1f77bcf86cd799439011",
    "filters": {},
    "data": {},
    "file_path": null,
    "is_public": false,
    "created_at": "2024-01-15T12:00:00.000Z",
    "updated_at": "2024-01-15T12:00:00.000Z"
  }
}
```

---

## 82. Delete Subject Report

Menghapus report subject berdasarkan ID.

### Request

**Endpoint:** `DELETE /subject/reports/{id}`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Path Parameters:**

- `id` (string, required): Report ID

### Response Success (200 OK atau 204 No Content)

```json
{
  "success": true,
  "message": "Report deleted successfully"
}
```

---

## Subject Utilization API Endpoints

---

## 83. Calculate Subject Utilization

Menghitung utilization untuk subject, class, day, time slot, dan date tertentu.

### Request

**Endpoint:** `POST /subject/utilization/calculate`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Request Body:**

```json
{
  "subject_id": "507f1f77bcf86cd799439012",
  "class_id": "507f1f77bcf86cd799439014",
  "day_of_week": "monday",
  "time_slot": "08:00-09:30",
  "date": "2024-01-15"
}
```

**Field Descriptions:**

- `subject_id` (string, required): Subject ID
- `class_id` (string, required): Class ID
- `day_of_week` (string, required): Hari dalam seminggu (lowercase, e.g., "monday")
- `time_slot` (string, required): Time slot (format: "HH:mm-HH:mm")
- `date` (string, required): Tanggal (format: YYYY-MM-DD)

### Response Success (200 OK atau 201 Created)

```json
{
  "success": true,
  "utilization": {
    "id": "507f1f77bcf86cd799439022",
    "subject_id": "507f1f77bcf86cd799439012",
    "subject_name": "Mathematics",
    "class_id": "507f1f77bcf86cd799439014",
    "class_name": "10-A",
    "day_of_week": "monday",
    "time_slot": "08:00-09:30",
    "utilization_count": 5,
    "utilization_percentage": 85.5,
    "total_capacity": 30,
    "used_capacity": 25,
    "most_used_room": "A-101",
    "most_used_teacher": "John Doe",
    "date": "2024-01-15",
    "created_at": "2024-01-15T12:00:00.000Z",
    "updated_at": "2024-01-15T12:00:00.000Z"
  }
}
```

---

## 84. Get Subject Utilization by Date Range

Mendapatkan daftar utilization subject berdasarkan date range.

### Request

**Endpoint:** `GET /subject/utilization/date-range`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `subject_id` (string, required): Subject ID
- `start_date` (string, required): Start date (format: YYYY-MM-DD)
- `end_date` (string, required): End date (format: YYYY-MM-DD)
- `limit` (number, optional): Limit jumlah hasil
- `offset` (number, optional): Offset untuk pagination

---

## 85. Get Subject Utilization by Class

Mendapatkan daftar utilization subject berdasarkan class ID.

### Request

**Endpoint:** `GET /subject/utilization/class`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `class_id` (string, required): Class ID
- `start_date` (string, required): Start date (format: YYYY-MM-DD)
- `end_date` (string, required): End date (format: YYYY-MM-DD)
- `limit` (number, optional): Limit jumlah hasil
- `offset` (number, optional): Offset untuk pagination

---

## 86. Get Subject Utilization Stats

Mendapatkan statistik utilization untuk subject tertentu.

### Request

**Endpoint:** `GET /subject/utilization/stats`

**Headers:**

```
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

- `subject_id` (string, required): Subject ID
- `start_date` (string, optional): Start date (format: YYYY-MM-DD)
- `end_date` (string, optional): End date (format: YYYY-MM-DD)

### Response Success (200 OK)

```json
{
  "success": true,
  "stats": {
    "total_utilizations": 50,
    "average_utilization_percentage": 85.5,
    "total_capacity": 1500,
    "used_capacity": 1282
  }
}
```

---

## Subject Analytics Object Schemas

### Subject Analytics Schema

```json
{
  "id": "string (required)",
  "subject_id": "string (required)",
  "class_id": "string (required)",
  "teacher_id": "string (required)",
  "date": "string (required, format: YYYY-MM-DD)",
  "total_sessions": "number (required)",
  "completed_sessions": "number (required)",
  "cancelled_sessions": "number (required)",
  "rescheduled_sessions": "number (required)",
  "completion_rate": "number (required, 0-100)",
  "attendance_rate": "number (required, 0-100)",
  "total_students": "number (required)",
  "present_students": "number (required)",
  "late_students": "number (required)",
  "absent_students": "number (required)",
  "average_duration": "number (required, minutes)",
  "most_active_day": "string (required)",
  "most_active_time": "string (required, HH:mm format)",
  "room_utilization": "object (required)",
  "teacher_workload": "object (required)",
  "subject_performance": "object (required)",
  "created_at": "string (ISO 8601 datetime, required)",
  "updated_at": "string (ISO 8601 datetime, required)"
}
```

### Subject Report Schema

```json
{
  "id": "string (required)",
  "title": "string (required)",
  "description": "string (required)",
  "report_type": "string (required, enum: 'daily' | 'weekly' | 'monthly' | 'semester' | 'custom')",
  "generated_by": "string (required)",
  "filters": "object (required)",
  "data": "object (required)",
  "file_path": "string (optional)",
  "is_public": "boolean (optional, default: false)",
  "expires_at": "string (ISO 8601 datetime, optional)",
  "created_at": "string (ISO 8601 datetime, required)",
  "updated_at": "string (ISO 8601 datetime, required)"
}
```

### Subject Utilization Schema

```json
{
  "id": "string (required)",
  "subject_id": "string (required)",
  "subject_name": "string (required)",
  "class_id": "string (required)",
  "class_name": "string (required)",
  "day_of_week": "string (required, enum: 'monday' | 'tuesday' | 'wednesday' | 'thursday' | 'friday' | 'saturday' | 'sunday')",
  "time_slot": "string (required, format: HH:mm-HH:mm)",
  "utilization_count": "number (required)",
  "utilization_percentage": "number (required, 0-100)",
  "total_capacity": "number (required)",
  "used_capacity": "number (required)",
  "most_used_room": "string (optional)",
  "most_used_teacher": "string (optional)",
  "date": "string (required, format: YYYY-MM-DD)",
  "created_at": "string (ISO 8601 datetime, required)",
  "updated_at": "string (ISO 8601 datetime, required)"
}
```

## Notes untuk Backend Developer - Subject Analytics API

1. **Subject Analytics**:
   - Date format untuk semua endpoints adalah `YYYY-MM-DD` (date only, tanpa waktu)
   - Completion rate dihitung sebagai: `(completed_sessions / total_sessions) * 100`
   - Attendance rate dihitung sebagai: `((present_students + late_students) / total_students) * 100`
   - Response untuk list analytics bisa menggunakan format `analytics` atau `data` sebagai key untuk array
   - Response untuk single analytics bisa menggunakan format `analytics` atau `data` sebagai key untuk object
   - Day of week harus dalam lowercase (e.g., "monday", "tuesday")
   - Time slot format: "HH:mm-HH:mm" (e.g., "08:00-09:30")
   - Endpoint calculate harus meng-update analytics jika sudah ada untuk kombinasi subject_id, class_id, teacher_id, dan date yang sama

2. **Subject Reports**:
   - Report type harus salah satu dari: `daily`, `weekly`, `monthly`, `semester`, `custom`
   - Response untuk list reports bisa menggunakan format `reports` atau `data` sebagai key untuk array
   - Response untuk single report bisa menggunakan format `report` atau `data` sebagai key untuk object
   - Filters harus berupa object dengan struktur bebas sesuai kebutuhan report type
   - Report harus di-sort berdasarkan `created_at` descending (terbaru di atas)

3. **Subject Utilization**:
   - Utilization percentage dihitung sebagai: `(used_capacity / total_capacity) * 100`
   - Day of week harus salah satu dari: `monday`, `tuesday`, `wednesday`, `thursday`, `friday`, `saturday`, `sunday` (lowercase)
   - Response untuk list utilization bisa menggunakan format `utilizations` atau `data` sebagai key untuk array
   - Response untuk single utilization bisa menggunakan format `utilization` atau `data` sebagai key untuk object
   - Time slot harus dalam format "HH:mm-HH:mm"
   - Endpoint calculate harus meng-update utilization jika sudah ada untuk kombinasi subject_id, class_id, day_of_week, time_slot, dan date yang sama

4. **Batch Processing**:
   - Endpoint batch processing harus memproses semua kombinasi subject_ids dan class_ids
   - Proses harus asynchronous dan bisa mengambil waktu yang lama untuk jumlah data besar
   - Response harus mengembalikan semua analytics yang berhasil dihitung

5. **Export**:
   - Format export harus salah satu dari: `json`, `csv`, `excel`
   - Untuk format `csv` dan `excel`, response harus mengembalikan URL download atau file path
   - Export data harus sesuai dengan filter yang diberikan

6. **Error Handling**:
   - Semua error response harus mengikuti format standar dengan `success: false`, `message`, dan `code`
   - 404 Not Found untuk resource yang tidak ditemukan
   - 400 Bad Request untuk request yang tidak valid
   - 401 Unauthorized untuk request tanpa autentikasi atau token expired
   - 422 Unprocessable Entity untuk validasi gagal

7. **Performance**:
   - Endpoint analytics harus di-optimize untuk performa karena akan sering dipanggil
   - Disarankan menggunakan caching dengan TTL yang sesuai
   - Aggregation queries harus di-optimize untuk menghindari slow queries
   - Batch processing endpoint bisa dijalankan secara asynchronous di background

---

## Super Admin - System Management APIs

Dokumentasi ini menjelaskan endpoint-endpoint khusus untuk Super Admin yang mengelola sistem secara keseluruhan.

### Overview

Super Admin endpoints memerlukan role **super_admin** dan digunakan untuk:

- System analytics dan monitoring
- System dashboard dan statistik
- System reports generation
- System notifications management
- System audit logs
- User management
- System maintenance dan health monitoring
- Data export

---

## 1. Get System Analytics

Mendapatkan analytics sistem untuk tanggal tertentu.

### Request

**Endpoint:** `GET /admin/system/analytics`

**Headers:**

```
Content-Type: application/json
Accept: application/json
Authorization: Bearer <token>
```

**Query Parameters:**

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| date | string | Yes | Tanggal dalam format YYYY-MM-DD |

**Example:**

```
GET /admin/system/analytics?date=2024-01-15
```

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "System analytics retrieved successfully",
  "analytics": {
    "id": "analytics_123",
    "date": "2024-01-15",
    "total_users": 150,
    "total_teachers": 25,
    "total_students": 125,
    "total_classes": 30,
    "total_subjects": 50,
    "total_schedules": 200,
    "total_attendance_records": 500,
    "total_augmentation_sessions": 40,
    "average_attendance_rate": 85.5,
    "system_uptime": 99.9,
    "storage_usage": 45.2,
    "total_storage_size": 1000000,
    "used_storage_size": 452000,
    "performance_metrics": {
      "response_time": 120,
      "cpu_usage": 45.2,
      "memory_usage": 67.8,
      "database_connections": 12
    },
    "error_metrics": {
      "total_errors": 3,
      "critical_errors": 0,
      "warning_errors": 2,
      "info_errors": 1
    },
    "user_activity_metrics": {
      "daily_active_users": 90,
      "weekly_active_users": 120,
      "monthly_active_users": 150
    },
    "created_at": "2024-01-15T00:00:00.000Z",
    "updated_at": "2024-01-15T23:59:59.000Z"
  }
}
```

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "System analytics not found for date",
  "code": "analytics_not_found"
}
```

---

## 2. Get System Analytics by Date Range

Mendapatkan analytics sistem untuk rentang tanggal tertentu.

### Request

**Endpoint:** `GET /admin/system/analytics/date-range`

**Query Parameters:**

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| start_date | string | Yes | Tanggal mulai dalam format YYYY-MM-DD |
| end_date | string | Yes | Tanggal akhir dalam format YYYY-MM-DD |

**Example:**

```
GET /admin/system/analytics/date-range?start_date=2024-01-01&end_date=2024-01-31
```

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "System analytics retrieved successfully",
  "analytics": [
    {
      "id": "analytics_123",
      "date": "2024-01-01",
      "total_users": 150,
      ...
    },
    {
      "id": "analytics_124",
      "date": "2024-01-02",
      "total_users": 151,
      ...
    }
  ]
}
```

---

## 3. Calculate System Analytics

Menghitung dan menyimpan analytics sistem untuk tanggal tertentu.

### Request

**Endpoint:** `POST /admin/system/analytics/calculate`

**Request Body:**

```json
{
  "date": "2024-01-15"
}
```

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "System analytics calculated successfully",
  "analytics": {
    "id": "analytics_123",
    "date": "2024-01-15",
    ...
  }
}
```

---

## 4. Get System Dashboard

Mendapatkan data dashboard sistem secara keseluruhan.

### Request

**Endpoint:** `GET /admin/system/dashboard`

**Headers:**

```
Authorization: Bearer <token>
```

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "System dashboard retrieved successfully",
  "dashboard": {
    "total_users": 150,
    "total_teachers": 25,
    "total_students": 125,
    "total_classes": 30,
    "total_subjects": 50,
    "total_schedules": 200,
    "total_attendance_records": 5000,
    "total_augmentation_sessions": 400,
    "average_attendance_rate": 85.5,
    "system_uptime": 99.9,
    "storage_usage": 45.2,
    "total_storage_size": 1000000,
    "used_storage_size": 452000,
    "recent_activity": {
      "last_login": "2024-01-15T10:30:00.000Z",
      "active_users": 105,
      "recent_attendance": 50
    },
    "performance_metrics": {
      "response_time": 120,
      "cpu_usage": 45.2,
      "memory_usage": 67.8,
      "database_connections": 12
    },
    "error_metrics": {
      "total_errors": 3,
      "critical_errors": 0,
      "warning_errors": 2,
      "info_errors": 1
    },
    "user_activity_metrics": {
      "daily_active_users": 90,
      "weekly_active_users": 120,
      "monthly_active_users": 150
    },
    "top_performing_classes": [],
    "top_performing_teachers": [],
    "recent_notifications": [],
    "system_alerts": []
  }
}
```

---

## 5. Get System Dashboard by Date Range

Mendapatkan data dashboard sistem untuk rentang tanggal tertentu.

### Request

**Endpoint:** `GET /admin/system/dashboard/date-range`

**Query Parameters:**

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| start_date | string | Yes | Tanggal mulai dalam format YYYY-MM-DD |
| end_date | string | Yes | Tanggal akhir dalam format YYYY-MM-DD |

---

## 6. Generate System Report

Membuat laporan sistem baru.

### Request

**Endpoint:** `POST /admin/system/reports/generate`

**Request Body:**

```json
{
  "title": "Monthly Attendance Report",
  "description": "Report untuk bulan Januari 2024",
  "report_type": "attendance",
  "filters": {
    "start_date": "2024-01-01",
    "end_date": "2024-01-31",
    "class_id": "class_123"
  }
}
```

### Response Success (201 Created)

```json
{
  "success": true,
  "message": "System report generated successfully",
  "report": {
    "id": "report_123",
    "title": "Monthly Attendance Report",
    "description": "Report untuk bulan Januari 2024",
    "report_type": "attendance",
    "filters": {
      "start_date": "2024-01-01",
      "end_date": "2024-01-31",
      "class_id": "class_123"
    },
    "status": "generated",
    "created_at": "2024-01-15T10:00:00.000Z",
    "updated_at": "2024-01-15T10:00:00.000Z"
  }
}
```

---

## 7. Get System Reports

Mendapatkan daftar laporan sistem.

### Request

**Endpoint:** `GET /admin/system/reports`

**Query Parameters:**

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| limit | integer | No | Jumlah maksimal records (default: 20) |
| offset | integer | No | Offset untuk pagination (default: 0) |
| report_type | string | No | Filter berdasarkan tipe report |

**Example:**

```
GET /admin/system/reports?limit=10&offset=0&report_type=attendance
```

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "System reports retrieved successfully",
  "reports": [
    {
      "id": "report_123",
      "title": "Monthly Attendance Report",
      "report_type": "attendance",
      "status": "generated",
      "created_at": "2024-01-15T10:00:00.000Z"
    }
  ],
  "pagination": {
    "total": 50,
    "limit": 10,
    "offset": 0
  }
}
```

---

## 8. Get System Report by ID

Mendapatkan detail laporan sistem berdasarkan ID.

### Request

**Endpoint:** `GET /admin/system/reports/{reportId}`

**Example:**

```
GET /admin/system/reports/report_123
```

---

## 9. Delete System Report

Menghapus laporan sistem.

### Request

**Endpoint:** `DELETE /admin/system/reports/{reportId}`

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "System report deleted successfully"
}
```

---

## 10. Create System Notification

Membuat notifikasi sistem baru.

### Request

**Endpoint:** `POST /admin/system/notifications`

**Request Body:**

```json
{
  "user_id": "user_123",
  "type": "system_alert",
  "title": "System Maintenance",
  "message": "System akan maintenance pada tanggal 20 Januari 2024",
  "data": {
    "maintenance_date": "2024-01-20",
    "duration": "2 hours"
  }
}
```

### Response Success (201 Created)

```json
{
  "success": true,
  "message": "System notification created successfully",
  "notification": {
    "id": "notification_123",
    "user_id": "user_123",
    "type": "system_alert",
    "title": "System Maintenance",
    "message": "System akan maintenance pada tanggal 20 Januari 2024",
    "data": {
      "maintenance_date": "2024-01-20",
      "duration": "2 hours"
    },
    "is_read": false,
    "created_at": "2024-01-15T10:00:00.000Z",
    "updated_at": "2024-01-15T10:00:00.000Z"
  }
}
```

---

## 11. Get System Notifications

Mendapatkan daftar notifikasi sistem.

### Request

**Endpoint:** `GET /admin/system/notifications`

**Query Parameters:**

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| limit | integer | No | Jumlah maksimal records |
| offset | integer | No | Offset untuk pagination |
| type | string | No | Filter berdasarkan tipe notifikasi |
| is_read | boolean | No | Filter berdasarkan status read (true/false) |

---

## 12. Mark Notification as Read

Menandai notifikasi sebagai sudah dibaca.

### Request

**Endpoint:** `PUT /admin/system/notifications/mark-read`

**Request Body:**

```json
{
  "notification_id": "notification_123"
}
```

---

## 13. Mark All Notifications as Read

Menandai semua notifikasi user sebagai sudah dibaca.

### Request

**Endpoint:** `PUT /admin/system/notifications/mark-all-read`

**Request Body:**

```json
{
  "user_id": "user_123"
}
```

---

## 14. Delete System Notification

Menghapus notifikasi sistem.

### Request

**Endpoint:** `DELETE /admin/system/notifications/{notificationId}`

---

## 15. Create Audit Log

Membuat audit log baru.

### Request

**Endpoint:** `POST /admin/system/audit-logs`

**Request Body:**

```json
{
  "user_id": "user_123",
  "action": "update_user_role",
  "resource_type": "user",
  "resource_id": "user_456",
  "old_values": {
    "role": "user"
  },
  "new_values": {
    "role": "teacher"
  },
  "ip_address": "192.168.1.1",
  "user_agent": "Mozilla/5.0...",
  "status": "success"
}
```

### Response Success (201 Created)

```json
{
  "success": true,
  "message": "Audit log created successfully",
  "audit_log": {
    "id": "audit_log_123",
    "user_id": "user_123",
    "action": "update_user_role",
    "resource_type": "user",
    "resource_id": "user_456",
    "old_values": {
      "role": "user"
    },
    "new_values": {
      "role": "teacher"
    },
    "ip_address": "192.168.1.1",
    "user_agent": "Mozilla/5.0...",
    "status": "success",
    "created_at": "2024-01-15T10:00:00.000Z"
  }
}
```

---

## 16. Get Audit Logs

Mendapatkan daftar audit logs.

### Request

**Endpoint:** `GET /admin/system/audit-logs`

**Query Parameters:**

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| limit | integer | No | Jumlah maksimal records |
| offset | integer | No | Offset untuk pagination |
| user_id | string | No | Filter berdasarkan user ID |
| action | string | No | Filter berdasarkan action |
| resource_type | string | No | Filter berdasarkan resource type |
| status | string | No | Filter berdasarkan status |
| start_date | string | No | Tanggal mulai (ISO 8601 format) |
| end_date | string | No | Tanggal akhir (ISO 8601 format) |

---

## 17. Get Audit Log by ID

Mendapatkan detail audit log berdasarkan ID.

### Request

**Endpoint:** `GET /admin/system/audit-logs/{auditLogId}`

---

## 18. Get All Users (Admin)

Mendapatkan daftar semua users (untuk admin).

### Request

**Endpoint:** `GET /admin/users`

**Query Parameters:**

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| limit | integer | No | Jumlah maksimal records |
| offset | integer | No | Offset untuk pagination |
| role | string | No | Filter berdasarkan role (user, teacher, admin) |
| search | string | No | Pencarian berdasarkan nama atau email |

**Example:**

```
GET /admin/users?limit=20&offset=0&role=teacher&search=john
```

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Users retrieved successfully",
  "users": [
    {
      "id": "user_123",
      "email": "user@example.com",
      "name": "John Doe",
      "phone": "+6281234567890",
      "role": "teacher",
      "is_active": true,
      "created_at": "2024-01-01T00:00:00.000Z",
      "updated_at": "2024-01-01T00:00:00.000Z"
    }
  ],
  "pagination": {
    "total": 150,
    "limit": 20,
    "offset": 0
  }
}
```

---

## 19. Get User by ID (Admin)

Mendapatkan detail user berdasarkan ID.

### Request

**Endpoint:** `GET /admin/users/{userId}`

---

## 20. Update User Role

Mengubah role user.

### Request

**Endpoint:** `PUT /admin/users/update-role`

**Request Body:**

```json
{
  "user_id": "user_123",
  "role": "teacher"
}
```

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "User role updated successfully",
  "user": {
    "id": "user_123",
    "email": "user@example.com",
    "name": "John Doe",
    "role": "teacher",
    "updated_at": "2024-01-15T10:00:00.000Z"
  }
}
```

---

## 21. Activate User

Mengaktifkan user yang sebelumnya dinonaktifkan.

### Request

**Endpoint:** `PUT /admin/users/activate`

**Request Body:**

```json
{
  "user_id": "user_123"
}
```

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "User activated successfully"
}
```

---

## 22. Deactivate User

Menonaktifkan user.

### Request

**Endpoint:** `PUT /admin/users/deactivate`

**Request Body:**

```json
{
  "user_id": "user_123"
}
```

---

## 23. Delete User

Menghapus user dari sistem.

### Request

**Endpoint:** `DELETE /admin/users/{userId}`

**Warning:** Operasi ini akan menghapus user secara permanen.

---

## 24. Get System Statistics

Mendapatkan statistik sistem secara keseluruhan.

### Request

**Endpoint:** `GET /admin/system/statistics`

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "System statistics retrieved successfully",
  "statistics": {
    "total_users": 150,
    "total_teachers": 25,
    "total_students": 125,
    "total_classes": 30,
    "total_attendance_records": 5000,
    "system_uptime": 99.9,
    "storage_usage": 45.2
  }
}
```

---

## 25. Get System Statistics by Date Range

Mendapatkan statistik sistem untuk rentang tanggal tertentu.

### Request

**Endpoint:** `GET /admin/system/statistics/date-range`

**Query Parameters:**

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| start_date | string | Yes | Tanggal mulai dalam format YYYY-MM-DD |
| end_date | string | Yes | Tanggal akhir dalam format YYYY-MM-DD |

---

## 26. Export System Data

Mengekspor data sistem dalam format tertentu.

### Request

**Endpoint:** `POST /admin/system/export`

**Request Body:**

```json
{
  "format": "csv",
  "start_date": "2024-01-01",
  "end_date": "2024-01-31",
  "data_types": ["users", "attendance", "schedules"]
}
```

**Format Options:** `csv`, `xlsx`, `json`, `pdf`

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "System data export started",
  "export": {
    "export_id": "export_123",
    "format": "csv",
    "status": "processing",
    "export_url": "https://api.smartabsence.com/exports/export_123.csv",
    "created_at": "2024-01-15T10:00:00.000Z"
  }
}
```

---

## 27. Get System Health

Mendapatkan status kesehatan sistem.

### Request

**Endpoint:** `GET /admin/system/health`

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "System health retrieved successfully",
  "health": {
    "status": "healthy",
    "uptime": 99.9,
    "database_status": "connected",
    "storage_status": "normal",
    "api_status": "operational",
    "cache_status": "operational",
    "last_check": "2024-01-15T10:00:00.000Z"
  }
}
```

### Response Error (503 Service Unavailable)

```json
{
  "success": false,
  "message": "System health check failed",
  "health": {
    "status": "degraded",
    "uptime": 95.0,
    "database_status": "slow",
    "storage_status": "warning",
    "api_status": "operational"
  }
}
```

---

## 28. Perform System Maintenance

Menjalankan maintenance sistem.

### Request

**Endpoint:** `POST /admin/system/maintenance`

**Request Body:**

```json
{
  "maintenance_type": "database_optimization"
}
```

**Maintenance Types:**

- `database_optimization` - Optimasi database
- `cache_clear` - Clear cache
- `log_cleanup` - Pembersihan log
- `backup` - Backup sistem

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "System maintenance started successfully",
  "maintenance": {
    "maintenance_id": "maintenance_123",
    "maintenance_type": "database_optimization",
    "status": "running",
    "started_at": "2024-01-15T10:00:00.000Z"
  }
}
```

---

## Error Responses

Semua endpoint super admin mengikuti format error response yang sama:

### 401 Unauthorized

```json
{
  "success": false,
  "message": "Unauthorized. Super admin access required.",
  "code": "unauthorized"
}
```

### 403 Forbidden

```json
{
  "success": false,
  "message": "Forbidden. Insufficient permissions.",
  "code": "forbidden"
}
```

### 404 Not Found

```json
{
  "success": false,
  "message": "Resource not found",
  "code": "not_found"
}
```

### 500 Internal Server Error

```json
{
  "success": false,
  "message": "Internal server error",
  "code": "server_error"
}
```

---

## Authentication & Authorization

- Semua endpoint super admin memerlukan authentication token
- User harus memiliki role **super_admin** untuk mengakses endpoint ini
- Token harus dikirim di header: `Authorization: Bearer <token>`

---

## Rate Limiting

- Super admin endpoints memiliki rate limit lebih tinggi dibanding endpoint biasa
- Default rate limit: **100 requests per minute** per user
- Rate limit untuk export dan maintenance: **10 requests per hour**

---

## Notes

1. **Security**: Semua operasi super admin harus di-log ke audit logs
2. **Performance**: Analytics dan dashboard endpoints harus di-optimize dengan caching
3. **Data Privacy**: Export data harus mengikuti kebijakan privacy dan data protection
4. **Monitoring**: System health endpoint harus digunakan untuk monitoring real-time

---

# REST API Documentation - Teacher Management

Dokumentasi ini menjelaskan spesifikasi REST API untuk fitur Teacher Management pada aplikasi Smart Absence.

## Teacher Management Endpoints

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| GET | `/teachers` | Get all teachers | Yes |
| GET | `/teachers/{id}` | Get teacher by ID | Yes |
| GET | `/teachers/user?user_id={userId}` | Get teacher by user ID | Yes |
| GET | `/teachers/department?department={dept}` | Get teachers by department | Yes |
| POST | `/teachers` | Create new teacher | Yes |
| PUT | `/teachers/{id}` | Update teacher | Yes |
| DELETE | `/teachers/{id}` | Delete teacher | Yes |

---

## 1. Get All Teachers

Mengambil daftar semua teacher yang aktif.

### Request

**Endpoint:** `GET /teachers`

**Headers:**

```
Authorization: Bearer <token>
Content-Type: application/json
Accept: application/json
```

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Teachers retrieved successfully",
  "teachers": [
    {
      "id": "507f1f77bcf86cd799439011",
      "user_id": "507f1f77bcf86cd799439012",
      "employee_id": "EMP001",
      "name": "John Doe",
      "email": "john.doe@example.com",
      "phone": "+6281234567890",
      "photo_url": "https://example.com/photo.jpg",
      "department": "Mathematics",
      "position": "Senior Teacher",
      "qualification": "Master's Degree",
      "join_date": "2020-01-15T00:00:00.000Z",
      "role": "teacher",
      "is_active": true,
      "created_at": "2020-01-15T00:00:00.000Z",
      "updated_at": "2024-01-15T00:00:00.000Z"
    }
  ],
  "total": 50
}
```

---

## 2. Get Teacher by ID

Mengambil informasi teacher berdasarkan ID.

### Request

**Endpoint:** `GET /teachers/{id}`

**Path Parameters:**

- `id` (string, required): Teacher ID

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Teacher retrieved successfully",
  "teacher": {
    "id": "507f1f77bcf86cd799439011",
    "user_id": "507f1f77bcf86cd799439012",
    "employee_id": "EMP001",
    "name": "John Doe",
    "email": "john.doe@example.com",
    "phone": "+6281234567890",
    "photo_url": "https://example.com/photo.jpg",
    "department": "Mathematics",
    "position": "Senior Teacher",
    "qualification": "Master's Degree",
    "join_date": "2020-01-15T00:00:00.000Z",
    "role": "teacher",
    "is_active": true,
    "created_at": "2020-01-15T00:00:00.000Z",
    "updated_at": "2024-01-15T00:00:00.000Z"
  }
}
```

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "Teacher not found",
  "code": "teacher_not_found"
}
```

---

## 3. Get Teacher by User ID

Mengambil informasi teacher berdasarkan user ID.

### Request

**Endpoint:** `GET /teachers/user?user_id={userId}`

**Query Parameters:**

- `user_id` (string, required): User ID

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Teacher retrieved successfully",
  "teacher": {
    "id": "507f1f77bcf86cd799439011",
    "user_id": "507f1f77bcf86cd799439012",
    "employee_id": "EMP001",
    "name": "John Doe",
    "email": "john.doe@example.com",
    "phone": "+6281234567890",
    "photo_url": "https://example.com/photo.jpg",
    "department": "Mathematics",
    "position": "Senior Teacher",
    "qualification": "Master's Degree",
    "join_date": "2020-01-15T00:00:00.000Z",
    "role": "teacher",
    "is_active": true,
    "created_at": "2020-01-15T00:00:00.000Z",
    "updated_at": "2024-01-15T00:00:00.000Z"
  }
}
```

---

## 4. Get Teachers by Department

Mengambil daftar teacher berdasarkan department.

### Request

**Endpoint:** `GET /teachers/department?department={department}`

**Query Parameters:**

- `department` (string, required): Department name

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Teachers retrieved successfully",
  "teachers": [
    {
      "id": "507f1f77bcf86cd799439011",
      "name": "John Doe",
      "department": "Mathematics",
      "email": "john.doe@example.com",
      "position": "Senior Teacher",
      "is_active": true
    }
  ],
  "total": 10
}
```

---

## 5. Create Teacher

Membuat teacher baru.

### Request

**Endpoint:** `POST /teachers`

**Request Body:**

```json
{
  "user_id": "507f1f77bcf86cd799439012",
  "employee_id": "EMP001",
  "name": "John Doe",
  "email": "john.doe@example.com",
  "phone": "+6281234567890",
  "photo_url": "https://example.com/photo.jpg",
  "department": "Mathematics",
  "position": "Senior Teacher",
  "qualification": "Master's Degree",
  "join_date": "2024-01-15T00:00:00.000Z"
}
```

**Field Descriptions:**

- `user_id` (string, required): User ID yang terkait dengan teacher
- `employee_id` (string, required): Employee ID/NIK
- `name` (string, required): Nama lengkap teacher
- `email` (string, required): Email teacher
- `phone` (string, required): Nomor telepon teacher
- `photo_url` (string, optional): URL foto teacher
- `department` (string, required): Department/jurusan
- `position` (string, required): Jabatan/posisi
- `qualification` (string, required): Kualifikasi pendidikan
- `join_date` (string, required): Tanggal bergabung (ISO 8601 format)

### Response Success (201 Created)

```json
{
  "success": true,
  "message": "Teacher created successfully",
  "teacher": {
    "id": "507f1f77bcf86cd799439011",
    "user_id": "507f1f77bcf86cd799439012",
    "employee_id": "EMP001",
    "name": "John Doe",
    "email": "john.doe@example.com",
    "phone": "+6281234567890",
    "photo_url": "https://example.com/photo.jpg",
    "department": "Mathematics",
    "position": "Senior Teacher",
    "qualification": "Master's Degree",
    "join_date": "2024-01-15T00:00:00.000Z",
    "role": "teacher",
    "is_active": true,
    "created_at": "2024-01-15T00:00:00.000Z",
    "updated_at": "2024-01-15T00:00:00.000Z"
  }
}
```

### Response Error (422 Validation Error)

```json
{
  "success": false,
  "message": "Validation error",
  "code": "validation_error",
  "errors": {
    "email": ["Email is required", "Email format is invalid"],
    "employee_id": ["Employee ID is required"]
  }
}
```

---

## 6. Update Teacher

Memperbarui informasi teacher.

### Request

**Endpoint:** `PUT /teachers/{id}`

**Path Parameters:**

- `id` (string, required): Teacher ID

**Request Body:**

```json
{
  "name": "John Doe Updated",
  "email": "john.updated@example.com",
  "phone": "+6281234567891",
  "department": "Physics",
  "position": "Head Teacher",
  "is_active": true
}
```

**Note:** Semua field adalah optional kecuali `id`. Hanya field yang dikirim yang akan diupdate.

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Teacher updated successfully",
  "teacher": {
    "id": "507f1f77bcf86cd799439011",
    "name": "John Doe Updated",
    "email": "john.updated@example.com",
    "department": "Physics",
    "position": "Head Teacher",
    "updated_at": "2024-01-16T00:00:00.000Z"
  }
}
```

---

## 7. Delete Teacher

Menghapus teacher (soft delete - set is_active menjadi false).

### Request

**Endpoint:** `DELETE /teachers/{id}`

**Path Parameters:**

- `id` (string, required): Teacher ID

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Teacher deleted successfully"
}
```

---

## Teacher Attendance Management

## 8. Teacher Check In

Teacher melakukan check in (absen masuk).

### Request

**Endpoint:** `POST /teachers/attendance/check-in`

**Request Body:**

```json
{
  "teacher_id": "507f1f77bcf86cd799439011",
  "check_in_time": "2024-01-15T07:30:00.000Z",
  "latitude": -6.2088,
  "longitude": 106.8456,
  "location_name": "School Main Gate",
  "notes": "On time",
  "face_id": "face_embedding_string",
  "device_info": {
    "device_id": "device_123",
    "device_model": "Samsung Galaxy S21",
    "os_version": "Android 13"
  }
}
```

**Field Descriptions:**

- `teacher_id` (string, required): Teacher ID
- `check_in_time` (string, required): Waktu check in (ISO 8601 format)
- `latitude` (number, optional): Latitude koordinat GPS
- `longitude` (number, optional): Longitude koordinat GPS
- `location_name` (string, optional): Nama lokasi
- `notes` (string, optional): Catatan tambahan
- `face_id` (string, optional): Face recognition embedding/ID
- `device_info` (object, optional): Informasi device yang digunakan

### Response Success (201 Created)

```json
{
  "success": true,
  "message": "Check in successful",
  "attendance": {
    "id": "507f1f77bcf86cd799439021",
    "teacher_id": "507f1f77bcf86cd799439011",
    "check_in_time": "2024-01-15T07:30:00.000Z",
    "check_out_time": null,
    "latitude": -6.2088,
    "longitude": 106.8456,
    "location_name": "School Main Gate",
    "status": "present",
    "notes": "On time",
    "face_id": "face_embedding_string",
    "device_info": {
      "device_id": "device_123",
      "device_model": "Samsung Galaxy S21",
      "os_version": "Android 13"
    },
    "created_at": "2024-01-15T07:30:00.000Z",
    "updated_at": "2024-01-15T07:30:00.000Z"
  }
}
```

### Response Error (409 Conflict - Already Checked In)

```json
{
  "success": false,
  "message": "Teacher has already checked in today",
  "code": "already_checked_in"
}
```

---

## 9. Teacher Check Out

Teacher melakukan check out (absen keluar).

### Request

**Endpoint:** `POST /teachers/attendance/check-out`

**Request Body:**

```json
{
  "attendance_id": "507f1f77bcf86cd799439021",
  "check_out_time": "2024-01-15T16:00:00.000Z",
  "notes": "Finished all classes"
}
```

**Field Descriptions:**

- `attendance_id` (string, required): Attendance ID dari check in
- `check_out_time` (string, required): Waktu check out (ISO 8601 format)
- `notes` (string, optional): Catatan tambahan

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Check out successful",
  "attendance": {
    "id": "507f1f77bcf86cd799439021",
    "teacher_id": "507f1f77bcf86cd799439011",
    "check_in_time": "2024-01-15T07:30:00.000Z",
    "check_out_time": "2024-01-15T16:00:00.000Z",
    "status": "present",
    "notes": "Finished all classes",
    "created_at": "2024-01-15T07:30:00.000Z",
    "updated_at": "2024-01-15T16:00:00.000Z"
  }
}
```

---

## 10. Get Today's Attendance

Mengambil data attendance hari ini untuk teacher.

### Request

**Endpoint:** `GET /teachers/attendance/today?teacher_id={teacherId}`

**Query Parameters:**

- `teacher_id` (string, required): Teacher ID

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Attendance retrieved successfully",
  "attendance": {
    "id": "507f1f77bcf86cd799439021",
    "teacher_id": "507f1f77bcf86cd799439011",
    "check_in_time": "2024-01-15T07:30:00.000Z",
    "check_out_time": null,
    "status": "present",
    "created_at": "2024-01-15T07:30:00.000Z"
  }
}
```

### Response Error (404 Not Found)

```json
{
  "success": false,
  "message": "No attendance record found for today",
  "code": "not_found"
}
```

---

## 11. Get Attendance History

Mengambil riwayat attendance teacher.

### Request

**Endpoint:** `GET /teachers/attendance/history?teacher_id={teacherId}&start_date={startDate}&end_date={endDate}&status={status}&limit={limit}&offset={offset}`

**Query Parameters:**

- `teacher_id` (string, required): Teacher ID
- `start_date` (string, optional): Tanggal mulai (ISO 8601 format)
- `end_date` (string, optional): Tanggal akhir (ISO 8601 format)
- `status` (string, optional): Filter by status (present, absent, late, excused)
- `limit` (integer, optional): Jumlah maksimal data per page (default: 20)
- `offset` (integer, optional): Offset untuk pagination (default: 0)

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Attendance history retrieved successfully",
  "attendances": [
    {
      "id": "507f1f77bcf86cd799439021",
      "teacher_id": "507f1f77bcf86cd799439011",
      "check_in_time": "2024-01-15T07:30:00.000Z",
      "check_out_time": "2024-01-15T16:00:00.000Z",
      "status": "present",
      "notes": null,
      "created_at": "2024-01-15T07:30:00.000Z"
    }
  ],
  "total": 150,
  "limit": 20,
  "offset": 0
}
```

---

## 12. Update Attendance Status

Mengupdate status attendance.

### Request

**Endpoint:** `PUT /teachers/attendance/{id}`

**Path Parameters:**

- `id` (string, required): Attendance ID

**Request Body:**

```json
{
  "status": "late",
  "notes": "Traffic jam"
}
```

**Status Values:**

- `present`: Hadir tepat waktu
- `late`: Terlambat
- `absent`: Tidak hadir
- `excused`: Izin

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Attendance status updated successfully",
  "attendance": {
    "id": "507f1f77bcf86cd799439021",
    "status": "late",
    "notes": "Traffic jam",
    "updated_at": "2024-01-15T08:00:00.000Z"
  }
}
```

---

## Teacher Class Management

## 13. Get Teacher Classes

Mengambil daftar class yang diampu oleh teacher.

### Request

**Endpoint:** `GET /teachers/classes?teacher_id={teacherId}`

**Query Parameters:**

- `teacher_id` (string, required): Teacher ID

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Classes retrieved successfully",
  "classes": [
    {
      "id": "507f1f77bcf86cd799439031",
      "teacher_id": "507f1f77bcf86cd799439011",
      "class_id": "507f1f77bcf86cd799439041",
      "class_name": "Mathematics Grade 10-A",
      "class_code": "MATH-10A",
      "academic_year": "2023/2024",
      "semester": "1",
      "student_count": 30,
      "is_active": true,
      "assigned_at": "2023-07-01T00:00:00.000Z",
      "created_at": "2023-07-01T00:00:00.000Z",
      "updated_at": "2023-07-01T00:00:00.000Z"
    }
  ],
  "total": 5
}
```

---

## 14. Get Teacher Classes by Academic Year

Mengambil daftar class berdasarkan tahun ajaran.

### Request

**Endpoint:** `GET /teachers/classes/academic-year?teacher_id={teacherId}&academic_year={year}`

**Query Parameters:**

- `teacher_id` (string, required): Teacher ID
- `academic_year` (string, required): Tahun ajaran (format: "2023/2024")

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Classes retrieved successfully",
  "classes": [
    {
      "id": "507f1f77bcf86cd799439031",
      "teacher_id": "507f1f77bcf86cd799439011",
      "class_id": "507f1f77bcf86cd799439041",
      "class_name": "Mathematics Grade 10-A",
      "academic_year": "2023/2024",
      "semester": "1",
      "student_count": 30,
      "is_active": true
    }
  ]
}
```

---

## 15. Get Teacher Classes by Semester

Mengambil daftar class berdasarkan semester.

### Request

**Endpoint:** `GET /teachers/classes/semester?teacher_id={teacherId}&academic_year={year}&semester={semester}`

**Query Parameters:**

- `teacher_id` (string, required): Teacher ID
- `academic_year` (string, required): Tahun ajaran
- `semester` (string, required): Semester (1 atau 2)

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Classes retrieved successfully",
  "classes": [
    {
      "id": "507f1f77bcf86cd799439031",
      "teacher_id": "507f1f77bcf86cd799439011",
      "class_id": "507f1f77bcf86cd799439041",
      "class_name": "Mathematics Grade 10-A",
      "academic_year": "2023/2024",
      "semester": "1",
      "student_count": 30,
      "is_active": true
    }
  ]
}
```

---

## 16. Assign Class to Teacher

Menugaskan class kepada teacher.

### Request

**Endpoint:** `POST /teachers/classes/assign`

**Request Body:**

```json
{
  "teacher_id": "507f1f77bcf86cd799439011",
  "class_id": "507f1f77bcf86cd799439041"
}
```

### Response Success (201 Created)

```json
{
  "success": true,
  "message": "Class assigned successfully",
  "teacher_class": {
    "id": "507f1f77bcf86cd799439031",
    "teacher_id": "507f1f77bcf86cd799439011",
    "class_id": "507f1f77bcf86cd799439041",
    "class_name": "Mathematics Grade 10-A",
    "class_code": "MATH-10A",
    "academic_year": "2023/2024",
    "semester": "1",
    "student_count": 30,
    "is_active": true,
    "assigned_at": "2024-01-15T00:00:00.000Z",
    "created_at": "2024-01-15T00:00:00.000Z",
    "updated_at": "2024-01-15T00:00:00.000Z"
  }
}
```

### Response Error (404 Not Found - Class Not Found)

```json
{
  "success": false,
  "message": "Class not found",
  "code": "class_not_found"
}
```

---

## 17. Unassign Class from Teacher

Menghapus penugasan class dari teacher.

### Request

**Endpoint:** `POST /teachers/classes/unassign`

**Request Body:**

```json
{
  "teacher_id": "507f1f77bcf86cd799439011",
  "class_id": "507f1f77bcf86cd799439041"
}
```

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Class unassigned successfully"
}
```

---

## Teacher Analytics

## 18. Get Teacher Analytics

Mengambil data analytics teacher untuk periode tertentu.

### Request

**Endpoint:** `GET /teachers/analytics?teacher_id={teacherId}&period={period}&start_date={startDate}&end_date={endDate}`

**Query Parameters:**

- `teacher_id` (string, required): Teacher ID
- `period` (string, required): Periode analytics (daily, weekly, monthly, yearly, custom)
- `start_date` (string, optional): Tanggal mulai (ISO 8601 format) - required jika period=custom
- `end_date` (string, optional): Tanggal akhir (ISO 8601 format) - required jika period=custom

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Analytics retrieved successfully",
  "analytics": {
    "id": "507f1f77bcf86cd799439051",
    "teacher_id": "507f1f77bcf86cd799439011",
    "period": "monthly",
    "start_date": "2023-12-01T00:00:00.000Z",
    "end_date": "2023-12-31T23:59:59.000Z",
    "total_days": 31,
    "present_days": 25,
    "late_days": 3,
    "absent_days": 2,
    "excused_days": 1,
    "attendance_rate": 80.65,
    "punctuality_rate": 88.0,
    "average_working_hours": "PT8H30M",
    "total_classes": 10,
    "completed_classes": 9,
    "class_completion_rate": 90.0,
    "total_students": 300,
    "active_students": 285,
    "student_engagement_rate": 95.0,
    "performance_metrics": {
      "working_days": 25,
      "total_working_hours": 212
    },
    "created_at": "2024-01-01T00:00:00.000Z",
    "updated_at": "2024-01-01T00:00:00.000Z"
  }
}
```

**Field Descriptions:**

- `attendance_rate`: Persentase kehadiran (0-100)
- `punctuality_rate`: Persentase ketepatan waktu (0-100)
- `average_working_hours`: Durasi rata-rata jam kerja (ISO 8601 duration format)
- `class_completion_rate`: Persentase kelas yang selesai
- `student_engagement_rate`: Persentase keterlibatan siswa

---

## 19. Get Teacher Analytics History

Mengambil riwayat analytics teacher.

### Request

**Endpoint:** `GET /teachers/analytics/history?teacher_id={teacherId}&period={period}&limit={limit}&offset={offset}`

**Query Parameters:**

- `teacher_id` (string, required): Teacher ID
- `period` (string, required): Periode analytics (daily, weekly, monthly, yearly)
- `limit` (integer, optional): Jumlah maksimal data per page (default: 20)
- `offset` (integer, optional): Offset untuk pagination (default: 0)

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Analytics history retrieved successfully",
  "analytics": [
    {
      "id": "507f1f77bcf86cd799439051",
      "teacher_id": "507f1f77bcf86cd799439011",
      "period": "monthly",
      "attendance_rate": 80.65,
      "punctuality_rate": 88.0,
      "created_at": "2024-01-01T00:00:00.000Z"
    }
  ],
  "total": 12,
  "limit": 20,
  "offset": 0
}
```

---

## 20. Get Teacher Dashboard

Mengambil data dashboard teacher (ringkasan informasi lengkap).

### Request

**Endpoint:** `GET /teachers/dashboard?teacher_id={teacherId}`

**Query Parameters:**

- `teacher_id` (string, required): Teacher ID

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Dashboard retrieved successfully",
  "dashboard": {
    "teacher": {
      "id": "507f1f77bcf86cd799439011",
      "name": "John Doe",
      "email": "john.doe@example.com",
      "department": "Mathematics",
      "position": "Senior Teacher"
    },
    "today_attendance": {
      "id": "507f1f77bcf86cd799439021",
      "check_in_time": "2024-01-15T07:30:00.000Z",
      "check_out_time": null,
      "status": "present"
    },
    "recent_attendance": [
      {
        "id": "507f1f77bcf86cd799439021",
        "check_in_time": "2024-01-15T07:30:00.000Z",
        "status": "present"
      }
    ],
    "classes": [
      {
        "id": "507f1f77bcf86cd799439031",
        "class_name": "Mathematics Grade 10-A",
        "student_count": 30
      }
    ],
    "analytics": {
      "attendance_rate": 80.65,
      "punctuality_rate": 88.0,
      "total_classes": 10,
      "total_students": 300
    },
    "stats": {
      "total_classes": 5,
      "total_students": 150,
      "attendance_rate": 80.65,
      "punctuality_rate": 88.0
    }
  }
}
```

---

## 21. Get Teacher Performance Report

Mengambil laporan performa teacher untuk periode tertentu.

### Request

**Endpoint:** `GET /teachers/performance-report?teacher_id={teacherId}&start_date={startDate}&end_date={endDate}`

**Query Parameters:**

- `teacher_id` (string, required): Teacher ID
- `start_date` (string, optional): Tanggal mulai (ISO 8601 format)
- `end_date` (string, optional): Tanggal akhir (ISO 8601 format)

### Response Success (200 OK)

```json
{
  "success": true,
  "message": "Performance report retrieved successfully",
  "reports": [
    {
      "period": "2023-12-01 to 2023-12-31",
      "attendance_data": [
        {
          "id": "507f1f77bcf86cd799439021",
          "check_in_time": "2023-12-01T07:30:00.000Z",
          "check_out_time": "2023-12-01T16:00:00.000Z",
          "status": "present"
        }
      ],
      "class_data": [
        {
          "id": "507f1f77bcf86cd799439031",
          "class_name": "Mathematics Grade 10-A",
          "student_count": 30
        }
      ],
      "analytics": {
        "attendance_rate": 80.65,
        "punctuality_rate": 88.0,
        "total_classes": 10,
        "completed_classes": 9
      }
    }
  ]
}
```

---

## Error Responses

### 400 Bad Request

```json
{
  "success": false,
  "message": "Bad request",
  "code": "bad_request",
  "details": "Invalid parameter value"
}
```

### 401 Unauthorized

```json
{
  "success": false,
  "message": "Unauthorized",
  "code": "unauthorized",
  "details": "Invalid credentials or token expired"
}
```

### 403 Forbidden

```json
{
  "success": false,
  "message": "Forbidden. Insufficient permissions.",
  "code": "forbidden"
}
```

### 404 Not Found

```json
{
  "success": false,
  "message": "Resource not found",
  "code": "not_found"
}
```

### 409 Conflict

```json
{
  "success": false,
  "message": "Teacher has already checked in today",
  "code": "already_checked_in"
}
```

### 422 Validation Error

```json
{
  "success": false,
  "message": "Validation error",
  "code": "validation_error",
  "errors": {
    "email": ["Email is required", "Email format is invalid"]
  }
}
```

### 500 Internal Server Error

```json
{
  "success": false,
  "message": "Internal server error",
  "code": "server_error"
}
```

---

## Authentication & Authorization

- Semua endpoint teacher management memerlukan authentication token
- Token harus dikirim di header: `Authorization: Bearer <token>`
- User harus memiliki role yang sesuai untuk mengakses endpoint tertentu

---

## Rate Limiting

- Default rate limit: **60 requests per minute** per user
- Attendance endpoints: **30 requests per minute**
- Analytics endpoints: **20 requests per minute**

---

## Notes

1. **Date Format**: Semua tanggal menggunakan format ISO 8601 (YYYY-MM-DDTHH:mm:ss.sssZ)
2. **Pagination**: Endpoint yang support pagination menggunakan `limit` dan `offset` query parameters
3. **Soft Delete**: Delete teacher akan melakukan soft delete (set is_active = false), bukan hard delete
4. **Face Recognition**: Field `face_id` digunakan untuk face recognition verification saat check in
5. **GPS Tracking**: Koordinat GPS (latitude, longitude) digunakan untuk verifikasi lokasi check in
6. **Device Info**: Informasi device digunakan untuk tracking dan security

---

**Last Updated:** 2024-01-15  
**API Version:** v1  
**Contact:** <dev@smartabsence.com>

