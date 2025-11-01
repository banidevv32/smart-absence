# MongoDB Migration Guide

## Migration Overview

The Smart Absence project is migrating from **Supabase (PostgreSQL)** to **MongoDB**.

## Completed Changes

### 1. Dependencies (pubspec.yaml)

- ✅ Replaced `supabase_flutter: ^2.5.6` with `mongo_dart: ^0.7.8`
- ✅ Added `crypto: ^3.0.5` for password hashing

### 2. Configuration (lib/core/config/)

- ✅ Created `mongodb_config.dart` with MongoDB connection settings
- ⚠️ **IMPORTANT**: Update the connection string in `mongodb_config.dart`:

  ```dart
  static const String connectionString = 'mongodb://localhost:27017/smart_absence';
  ```

### 3. Repositories Migrated

- ✅ `AuthRepository` - Fully migrated to MongoDB
- 🟡 `AttendanceRepository` - Partially migrated (requires completion)
- ⏳ Other repositories need migration

### 4. Dependency Injection

- ✅ Updated to use MongoDB database instance

### 5. Bindings

- ✅ InitialBinding updated
- ⏳ Other bindings need updates

## Database Schema Changes

MongoDB uses collections instead of tables. The schema changes from SQL to NoSQL:

### Collections

- `users` - User accounts
- `attendance` - Attendance records
- `subjects` - Subject information
- `schedules` - Class schedules
- `classes` - Class information
- `attendance_analytics` - Analytics data
- `attendance_reports` - Generated reports
- `attendance_notifications` - User notifications

## Files Requiring Migration

### Critical Files (Must Update)

1. **lib/data/repositories/**:
   - ✅ auth_repository.dart
   - 🟡 attendance_repository.dart
   - ⏳ subject_repository.dart
   - ⏳ schedule_repository.dart
   - ⏳ class_repository.dart
   - ⏳ account_repository_impl.dart
   - ⏳ teacher_repository_impl.dart
   - ⏳ subject_analytics_repository_impl.dart
   - ⏳ main_dashboard_repository_impl.dart
   - ⏳ super_admin_repository_impl.dart

2. **lib/presenter/*/bindings/**:
   - ✅ initial_binding.dart
   - 🟡 main_binding.dart
   - ⏳ account_binding.dart
   - ⏳ schedule_binding.dart
   - ⏳ super_admin_main_binding.dart

3. **lib/main.dart**:
   - ⏳ Update initialization to use MongoDB

## MongoDB Operations Guide

### Basic Operations

#### Create Document

```dart
final collection = _db.collection('collection_name');
final id = MongoDbConfig.generateId();
final data = {
  '_id': id,
  'id': id,
  // ... other fields
};
await collection.insert(data);
```

#### Read Documents

```dart
// Find one
final doc = await collection.findOne(where.eq('field', value));

// Find many
final docs = await collection.find(where.eq('field', value)).toList();
```

#### Update Document

```dart
await collection.update(
  where.eq('_id', id),
  modify.set('field', value),
);
```

#### Delete Document

```dart
await collection.remove(where.eq('_id', id));
```

### Data Conversion Helper

The `_convertToJson()` helper method converts MongoDB documents to the format expected by models:

```dart
Map<String, dynamic> _convertToJson(Map<String, dynamic> doc) {
  final json = Map<String, dynamic>.from(doc);
  
  // Convert _id to id
  if (json.containsKey('_id')) {
    json['id'] = json['_id'] is ObjectId ? json['_id'].toString() : json['_id'];
  }
  
  return json;
}
```

## Authentication Changes

### Password Hashing

MongoDB uses SHA-256 hashing for passwords (implemented in `MongoDbConfig.hashPassword()`).

### Session Management

Unlike Supabase which provides built-in auth sessions, MongoDB requires custom session management:

- Consider using SharedPreferences or GetX state management
- Update `getSignedInUser()` to retrieve from local storage

## Migration Steps

1. **Set up MongoDB server** (local or cloud):

   ```bash
   # Docker example
   docker run -d -p 27017:27017 --name mongodb mongo:latest
   
   # Or use MongoDB Atlas (cloud)
   ```

2. **Update connection string** in `lib/core/config/mongodb_config.dart`

3. **Migrate remaining repositories**:
   - Copy pattern from `AuthRepository` implementation
   - Replace Supabase operations with MongoDB operations
   - Update imports

4. **Update all bindings** to use MongoDB database

5. **Test the application**:

   ```bash
   flutter pub get
   flutter run
   ```

## Breaking Changes

### Authentication

- Google OAuth not yet implemented (returns error)
- Face recognition auth works differently (no Supabase auth wrapper)

### Database Queries

- No more `.from().select()` syntax
- Use `.find()`, `.findOne()`, `.update()`, etc.
- Filtering uses `where` clauses instead of query builder

### Transactions

- MongoDB transactions available but need explicit session handling
- Remove Supabase transaction methods

## Testing Checklist

- [ ] User registration
- [ ] User login with email/password
- [ ] Face recognition login
- [ ] Create attendance
- [ ] View attendance records
- [ ] Generate reports
- [ ] User notifications
- [ ] Analytics calculations

## Rollback Plan

If needed, revert to Supabase:

1. Restore `pubspec.yaml` dependencies
2. Restore `lib/core/config/supabase_config.dart`
3. Restore repository files from git history
4. Revert dependency injection changes

## Support

For issues or questions:

1. Check MongoDB documentation: <https://www.mongodb.com/docs/>
2. Check mongo_dart package: <https://pub.dev/packages/mongo_dart>
3. Review migration guide for specific error patterns

