# MongoDB API Usage Guide untuk mongo_dart 0.10.5

Referensi ini didasarkan pada dokumentasi resmi: <https://pub.dev/packages/mongo_dart>

## Setup Koneksi

```dart
// Koneksi dasar
var db = Db("mongodb://10.101.103.133:27017/smart_absence");
await db.open();

// Koneksi dengan secure/Atlas
var db = await Db.create("mongodb+srv://<user>:<password>@<host>/<database>");
await db.open();
```

## Operasi CRUD

### CREATE - insertOne / insertMany

```dart
// Insert satu dokumen
final collection = db.collection('users');
await collection.insertOne({
  '_id': ObjectId(),
  'name': 'John Doe',
  'email': 'john@example.com'
});

// Insert banyak dokumen
await collection.insertMany([
  {'name': 'User 1', 'email': 'user1@example.com'},
  {'name': 'User 2', 'email': 'user2@example.com'}
]);
```

### READ - find / findOne

```dart
// Find one dengan query builder
final user = await collection.findOne(
  where.eq('email', 'john@example.com')
);

// Find many dengan filter
final users = await collection
  .find(where.gt('rating', 10))
  .toList();

// Find dengan sorting, skip, limit
final users = await collection
  .find(where.sortBy('created_at'))
  .skip(0)
  .limit(10)
  .toList();
```

### UPDATE - updateOne / updateMany

```dart
// Update satu dokumen
await collection.updateOne(
  where.eq('_id', userId),
  modify.set('last_login', DateTime.now())
);

// Update banyak dokumen
await collection.updateMany(
  where.eq('status', 'active'),
  modify.set('updated_at', DateTime.now())
);

// Update dengan multiple modifiers
await collection.updateOne(
  where.eq('_id', userId),
  modify
    .set('name', 'New Name')
    .set('updated_at', DateTime.now())
);
```

### DELETE - deleteOne / deleteMany

```dart
// Delete satu dokumen
await collection.deleteOne(where.eq('_id', userId));

// Delete banyak dokumen
await collection.deleteMany(where.eq('status', 'inactive'));
```

## Query Builder Examples

### where Builder

```dart
// Kesetaraan
where.eq('field', value)
where.ne('field', value)

// Perbandingan
where.gt('field', value)  // greater than
where.gte('field', value) // greater than or equal
where.lt('field', value)  // less than
where.lte('field', value) // less than or equal

// Array operations
where.inField('field', [value1, value2])
where.exists('field')
where.typeOf('field', 'string')

// Logic operators
where.and(
  where.eq('status', 'active'),
  where.gt('score', 50)
)

where.or(
  where.eq('role', 'admin'),
  where.eq('role', 'moderator')
)
```

### modify Builder

```dart
// Set field
modify.set('field', value)

// Increment
modify.inc('count', 1)

// Push ke array
modify.push('items', item)

// Pull dari array
modify.pull('items', item)

// Multiple operations
modify
  .set('name', 'John')
  .inc('version', 1)
  .set('updated_at', DateTime.now())
```

## ObjectId Handling

```dart
// Generate ObjectId baru
final id = ObjectId().id.hexString;

// Convert ObjectId ke String
final hexString = objectId.id.hexString;

// String ke ObjectId
final objectId = ObjectId.parse('507f1f77bcf86cd799439011');
```

## Aggregation Pipeline

```dart
final pipeline = AggregationPipelineBuilder()
  .addStage(Match(where.eq('status', 'A').map['\$query']))
  .addStage(Group(
    id: Field('user_id'),
    fields: {
      'total': Sum(Field('amount'))
    }
  ))
  .build();

final result = await collection
  .aggregateToStream(pipeline)
  .toList();
```

## Collections Method Reference

| Metode | Kapan Digunakan | Mongo DB Version |
|--------|------------------|-------------------|
| `insertOne` | Insert 1 dokumen | 3.6+ |
| `insertMany` | Insert banyak dokumen | 3.6+ |
| `insert` | Insert (legacy) | < 3.6 |
| `findOne` | Find 1 dokumen | Semua |
| `find` | Find banyak dokumen | Semua |
| `updateOne` | Update 1 dokumen | 3.6+ |
| `updateMany` | Update banyak dokumen | 3.6+ |
| `update` | Update (legacy) | < 3.6 |
| `replaceOne` | Replace dokumen | 3.6+ |
| `save` | Save (legacy) | < 3.6 |
| `deleteOne` | Delete 1 dokumen | 3.6+ |
| `deleteMany` | Delete banyak dokumen | 3.6+ |
| `remove` | Remove (legacy) | < 3.6 |

## Error Handling

```dart
try {
  await collection.insertOne(data);
} on MongoException catch (e) {
  // Handle MongoDB specific errors
  print('MongoDB error: ${e.message}');
} catch (e) {
  // Handle other errors
  print('Error: $e');
}
```

## Best Practices

1. **Selalu gunakan metode modern** (insertOne, updateOne, deleteOne) untuk MongoDB 3.6+
2. **Tutup koneksi setelah digunakan** untuk menghindari memory leaks
3. **Gunakan query builder** untuk type-safety
4. **Handle exceptions** dengan try-catch
5. **Gunakan indexes** untuk performa query yang lebih baik

## Conversion dari Supabase ke MongoDB

| Supabase | MongoDB |
|----------|---------|
| `from('table').insert()` | `collection.insertOne()` |
| `from('table').select().eq()` | `collection.find(where.eq())` |
| `from('table').update()` | `collection.updateOne()` |
| `from('table').delete()` | `collection.deleteOne()` |
| `PostgrestException` | `MongoException` |

## References

- Official Documentation: <https://pub.dev/packages/mongo_dart>
- MongoDB Documentation: <https://www.mongodb.com/docs/>
- mongo_dart GitHub: <https://github.com/mongo-dart/mongo_dart>
