# Update Migrasi MongoDB

## Perubahan Utama Berdasarkan Dokumentasi mongo_dart 0.10.5

Berdasarkan dokumentasi resmi: <https://pub.dev/packages/mongo_dart>

### 1. Tipe Database Berubah

**SEBELUM (API Lama):**

```dart
static Database? _db;
static MongoClient? _client;

_client = MongoClient(uri);
await _client?.open();
_db = _client?.database;
```

**SESUDAH (API mongo_dart 0.10.5):**

```dart
static Db? _db;

_db = Db(uri);
await _db!.open();
```

### 2. Update Metode Database Operations

#### Insert Operations

```dart
// ✅ BENAR
await collection.insertOne(data);

// ❌ SALAH
await collection.insert(data);  // Legacy method
```

#### Update Operations

```dart
// ✅ BENAR  
await collection.updateOne(where.eq('_id', id), modify.set('field', value));

// ❌ SALAH
await collection.update(where.eq('_id', id), modify.set('field', value));  // Legacy
```

#### Query Operations

```dart
// ✅ BENAR - gunakan query builder
await collection.findOne(where.eq('email', 'test@example.com'));
await collection.find(where.gt('rating', 10)).toList();

// Modern methods sudah include di semua versi
```

### 3. ObjectId Handling

**SEBELUM:**

```dart
ObjectId().hexString  // ❌ Tidak ada property hexString langsung
```

**SESUDAH:**

```dart
ObjectId().id.hexString  // ✅ Access melalui .id dulu
```

### 4. File yang Sudah Diperbarui

#### ✅ Core Configuration

- `lib/core/config/mongodb_config.dart` - Updated ke `Db` type
- `lib/core/di/dependency_injection.dart` - Updated initialization

#### ✅ Repositories

- `lib/data/repositories/auth_repository.dart` - Updated ke `Db` type
  - Updated `insertOne()`
  - Updated `updateOne()`  
  - Updated ObjectId handling di `_convertToJson()`
  
- `lib/data/repositories/attendance_repository.dart` - Updated ke `Db` type
  - Updated `insertOne()`

- `lib/data/repositories/main_dashboard_repository_impl.dart` - Updated constructor

#### ✅ Bindings

- `lib/initial_binding.dart` - Updated untuk menggunakan `Db!`
- `lib/presenter/main/bindings/main_binding.dart` - Updated
- `lib/presenter/account/bindings/account_binding.dart` - Updated
- `lib/main.dart` - Updated initialization

### 5. API Methods yang Harus Digunakan

Untuk MongoDB 3.6+ (recommended):

| Operation | Modern Method | When to Use |
|-----------|--------------|--------------|
| Insert 1 doc | `insertOne()` | ✅ Gunakan ini |
| Insert many | `insertMany()` | ✅ Gunakan ini |
| Update 1 doc | `updateOne()` | ✅ Gunakan ini |
| Update many | `updateMany()` | ✅ Gunakan ini |
| Replace doc | `replaceOne()` | ✅ Gunakan ini |
| Delete 1 doc | `deleteOne()` | ✅ Gunakan ini |
| Delete many | `deleteMany()` | ✅ Gunakan ini |

### 6. Query Builder Syntax

```dart
// Find dengan kondisi
await collection.findOne(
  where.eq('email', email)
    .gt('score', 50)
);

// Update dengan modifiers
await collection.updateOne(
  where.eq('_id', id),
  modify
    .set('status', 'active')
    .inc('count', 1)
    .set('updated_at', DateTime.now())
);

// Delete dengan kondisi
await collection.deleteOne(
  where.eq('_id', id)
);
```

### 7. Error Handling

```dart
try {
  await collection.insertOne(data);
} on MongoException catch (e) {
  // Handle MongoDB errors
  Logger.error('MongoDB error: ${e.message}');
} catch (e) {
  // Handle other errors  
  Logger.error('Error: $e');
}
```

### 8. Next Steps untuk Repository Lain

Untuk repository yang belum di-migrate, update dengan pattern berikut:

1. **Ganti import:**

   ```dart
   // ❌ Hapus
   import 'package:supabase_flutter/supabase_flutter.dart';
   
   // ✅ Tambah
   import 'package:mongo_dart/mongo_dart.dart';
   import '../../core/config/mongodb_config.dart';
   ```

2. **Ganti constructor:**

   ```dart
   // ❌ SEBELUM
   final SupabaseClient _supabase;
   Repository(this._supabase);
   
   // ✅ SESUDAH
   final Db _db;
   Repository(this._db);
   ```

3. **Update operations:**
   - `insert()` → `insertOne()`
   - `update()` → `updateOne()`
   - `.from()` → `.collection()`
   - `.select()` → `.find()` atau `.findOne()`

### 9. Testing

Pastikan untuk:

1. Update connection string di `mongodb_config.dart`
2. Install dependencies: `flutter pub get`
3. Test koneksi ke MongoDB
4. Test operasi CRUD dasar

### 10. Resources

- **Dokumentasi mongo_dart**: <https://pub.dev/packages/mongo_dart>
- **API Reference**: <https://pub.dev/documentation/mongo_dart/latest/>
- **MongoDB Docs**: <https://www.mongodb.com/docs/>
- **Lihat**: `MONGODB_API_USAGE.md` untuk contoh lengkap

