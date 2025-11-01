# MongoDB Repository Migration Summary

## Status: In Progress

### Completed Conversions ✅

The following repositories have been successfully migrated from Supabase to MongoDB:

1. **auth_repository.dart** - Authentication operations
2. **class_repository.dart** - Class management
3. **subject_repository.dart** - Subject management  
4. **schedule_repository.dart** - Schedule management with complex joins

### Remaining Conversions 🔄

The following repositories still need to be converted from Supabase to MongoDB:

1. **account_repository_impl.dart** (237 lines)
2. **attendance_repository_enhanced.dart** (769 lines)
3. **teacher_repository_impl.dart** (998 lines)
4. **super_admin_repository_impl.dart** (1161 lines)
5. **schedule_analytics_repository.dart** (653 lines)
6. **subject_analytics_repository_impl.dart** (698 lines)

## Conversion Pattern

All repositories follow this conversion pattern from Supabase to MongoDB:

### 1. Imports Changed

```dart
// OLD (Supabase)
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/config/supabase_config.dart';

// NEW (MongoDB)
import 'package:mongo_dart/mongo_dart.dart';
import '../../core/config/mongodb_config.dart';
import '../../core/utils/logger.dart';
```

### 2. Constructor Changed

```dart
// OLD
class ClassRepository implements IClassRepository {
  final SupabaseClient _supabase;
  ClassRepository(this._supabase);
}

// NEW
class ClassRepository implements IClassRepository {
  final Db _db;
  ClassRepository(this._db);
}
```

### 3. Query Methods Changed

#### Get All

```dart
// OLD
final response = await _supabase
    .from(SupabaseConfig.classesTable)
    .select()
    .eq('is_active', true)
    .order('name');

// NEW
final collection = _db.collection(MongoDbConfig.classesCollection);
final cursor = collection.find(where.eq('is_active', true)).sort({'name': 1});
final classes = await cursor.toList();
```

#### Get By ID

```dart
// OLD
final response = await _supabase
    .from(SupabaseConfig.classesTable)
    .select()
    .eq('id', classId)
    .single();

// NEW
final collection = _db.collection(MongoDbConfig.classesCollection);
final classData = await collection.findOne(where.eq('_id', classId));
if (classData == null) {
  return left(Failure(message: 'Not found', code: MongoDbConfig.classNotFound));
}
```

#### Create

```dart
// OLD
final classData = {...};
final response = await _supabase
    .from(SupabaseConfig.classesTable)
    .insert(classData)
    .select()
    .single();

// NEW
final now = DateTime.now();
final classId = MongoDbConfig.generateId();
final classData = {
  '_id': classId,
  'id': classId,
  ...data,
  'created_at': now.toIso8601String(),
  'updated_at': now.toIso8601String(),
};
final collection = _db.collection(MongoDbConfig.classesCollection);
await collection.insertOne(classData);
```

#### Update

```dart
// OLD
final response = await _supabase
    .from(SupabaseConfig.classesTable)
    .update(updateData)
    .eq('id', classId)
    .select()
    .single();

// NEW
final collection = _db.collection(MongoDbConfig.classesCollection);
await collection.updateOne(
  where.eq('_id', classId),
  modify.setMap(updateData),
);
final updatedClass = await collection.findOne(where.eq('_id', classId));
```

#### Delete (Soft Delete)

```dart
// OLD
await _supabase
    .from(SupabaseConfig.classesTable)
    .update({
      'is_active': false,
      'updated_at': DateTime.now().toIso8601String()
    })
    .eq('id', classId);

// NEW
await collection.updateOne(
  where.eq('_id', classId),
  modify.set('is_active', false).set('updated_at', DateTime.now().toIso8601String()),
);
```

### 4. Error Handling Changed

```dart
// OLD
} on PostgrestException catch (e) {
  debugPrint('PostgrestException: ${e.message}');
  return left(_handlePostgrestException(e));
}

// NEW
} on MongoException catch (e) {
  Logger.warning('MongoException: ${e.message}');
  if (e.message?.contains('duplicate key') ?? false) {
    return left(Failure(message: 'Already exists', code: MongoDbConfig.validationError));
  }
  return left(Failure(message: 'Database error', code: MongoDbConfig.serverError));
}
```

### 5. Helper Method Added

All MongoDB repositories need this helper method to convert MongoDB documents:

```dart
Map<String, dynamic> _convertToJson(Map<String, dynamic> doc) {
  final json = Map<String, dynamic>.from(doc);

  // Convert _id to id
  if (json.containsKey('_id')) {
    if (json['_id'] is ObjectId) {
      json['id'] = (json['_id'] as ObjectId).id.hexString;
    } else if (json['_id'] is String) {
      json['id'] = json['_id'];
    } else {
      json['id'] = json['_id'].toString();
    }
  }

  // Convert snake_case to camelCase for timestamp fields
  if (json.containsKey('created_at')) {
    json['created_at'] = json['created_at'] is String
        ? json['created_at']
        : DateTime.now().toIso8601String();
  }
  if (json.containsKey('updated_at')) {
    json['updated_at'] = json['updated_at'] is String
        ? json['updated_at']
        : DateTime.now().toIso8601String();
  }

  return json;
}
```

### 6. Logging Added

```dart
// NEW - Add logging to all operations
Logger.info('Fetching all classes');
Logger.error('Error in getAllClasses: $e', error: e);
Logger.warning('Class not found: $classId');
```

## MongoDB Configuration

All collection names are defined in `lib/core/config/mongodb_config.dart`:

- `usersCollection = 'users'`
- `classesCollection = 'classes'`
- `subjectsCollection = 'subjects'`
- `schedulesCollection = 'schedules'`
- `attendanceCollection = 'attendance'`
- etc.

## Complex Queries

### Joins (From Supabase to MongoDB)

MongoDB doesn't support SQL-style joins. Instead, you need to:

1. Fetch the base document
2. Fetch related documents using the IDs
3. Combine the data

Example (from schedule_repository.dart - getCurrentActiveSchedule):

```dart
// Fetch schedule
final schedule = await schedulesCollection.findOne(...);

// Fetch related data
final subject = await subjectsCollection.findOne(where.eq('_id', subjectId));
final classData = await classesCollection.findOne(where.eq('_id', classId));
final teacher = await usersCollection.findOne(where.eq('_id', teacherId));

// Combine data
return CurrentActiveScheduleEntity(
  subjectId: subjectId,
  subjectName: subject?['name'] as String? ?? '',
  className: classData?['name'] as String? ?? '',
  ...
);
```

### Aggregations

For analytics queries, use MongoDB aggregation pipeline:

```dart
final pipeline = [
  {'\$match': {'field': 'value'}},
  {'\$group': {'_id': '\$field', 'count': {'\$sum': 1}}},
  {'\$sort': {'count': -1}}
];
final results = await collection.aggregate(pipeline).toList();
```

## Next Steps

1. Convert the remaining 6 repositories following the established pattern
2. Update `lib/initial_binding.dart` to register all MongoDB repositories
3. Test all repository operations
4. Update any dependency injection references

## Repository Registration

After converting all repositories, update `lib/initial_binding.dart`:

```dart
import 'package:get/get.dart';
import 'package:mongo_dart/mongo_dart.dart';
import 'package:smart_absence/core/config/mongodb_config.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    final db = MongoDbConfig.database!;
    
    Get.lazyPut(() => AuthRepository(db), fenix: true);
    Get.lazyPut(() => ClassRepository(db), fenix: true);
    Get.lazyPut(() => SubjectRepository(db), fenix: true);
    Get.lazyPut(() => ScheduleRepository(db), fenix: true);
    // ... add all other repositories
  }
}
```

## Notes

- All IDs in MongoDB use `_id` field (as String or ObjectId)
- Soft deletes are implemented via `is_active` flag
- All timestamps are stored as ISO8601 strings
- Use `MongoDbConfig.generateId()` for generating new IDs
- Use `MongoDbConfig.hashPassword()` for password hashing

