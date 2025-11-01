# Smart Absence - Data Processing Schema

This document describes the comprehensive data processing schema implemented for the Smart Absence application using Supabase and Clean Architecture.

## Overview

The Smart Absence system uses a robust data processing architecture that handles:

- User authentication and management
- Class and subject management
- Schedule management
- Attendance tracking with face recognition
- Comprehensive error handling
- Real-time data synchronization

## Architecture

### Clean Architecture Layers

```
lib/
├── core/                    # Core utilities and configuration
│   ├── config/             # Supabase configuration
│   ├── di/                 # Dependency injection
│   ├── utils/              # Error handling, response wrappers
│   └── examples/           # Usage examples
├── domain/                 # Business logic layer
│   ├── entities/           # Core business objects
│   ├── repositories/       # Abstract repository interfaces
│   └── failures/           # Error handling classes
└── data/                   # Data access layer
    ├── models/             # Data transfer objects
    ├── repositories/       # Repository implementations
    └── datasources/        # Supabase data sources
```

## Database Schema

### Tables

1. **users** - User authentication and profile data
2. **classes** - Academic classes/groups
3. **subjects** - Course subjects
4. **schedules** - Class schedules
5. **attendance** - Attendance records

### Key Features

- **UUID Primary Keys**: All tables use UUID for better scalability
- **Row Level Security (RLS)**: Secure data access based on user roles
- **Foreign Key Constraints**: Maintain data integrity
- **Indexes**: Optimized for common queries
- **Soft Deletes**: Records are marked as inactive instead of deleted

## Entities

### UserEntity

- User profile information
- Authentication data
- Role-based access control

### AttendanceEntity

- Check-in/check-out times
- Location data (GPS coordinates)
- Face recognition integration
- Status tracking (present, late, absent, excused)

### SubjectEntity

- Course information
- Teacher assignments
- Class associations
- Academic year and semester

### ScheduleEntity

- Time slots for classes
- Room assignments
- Day of week scheduling
- Type classification (lecture, lab, tutorial, exam)

### ClassEntity

- Academic class information
- Student capacity
- Academic year and semester tracking

## Error Handling

### Failure Types

- `NetworkFailure`: Network connectivity issues
- `ServerFailure`: Server-side errors
- `ValidationFailure`: Data validation errors
- `AuthenticationFailure`: Authentication issues
- `AuthorizationFailure`: Permission denied
- `NotFoundFailure`: Resource not found

### Response Wrapper

Consistent API response handling with success/error states and metadata.

## Usage Examples

### Basic Operations

```dart
// Initialize dependencies
await DependencyInjection.init();

// Get repository
final attendanceRepo = Get.find<IAttendanceRepository>();

// Create attendance
final result = await attendanceRepo.createAttendance(
  userId: 'user-id',
  subjectId: 'subject-id',
  scheduleId: 'schedule-id',
  latitude: 37.7749,
  longitude: -122.4194,
);

// Handle response
result.fold(
  (failure) => print('Error: ${failure.message}'),
  (attendance) => print('Success: ${attendance.id}'),
);
```

### Error Handling

```dart
result.fold(
  (failure) {
    switch (failure.runtimeType) {
      case NetworkFailure:
        // Handle network errors
        break;
      case ValidationFailure:
        // Handle validation errors
        break;
      // ... other error types
    }
  },
  (data) {
    // Handle success
  },
);
```

## Security Features

### Row Level Security (RLS)

- Users can only access their own data
- Teachers can manage their classes and subjects
- Admins have full access
- Public read access for active records

### Data Validation

- Database-level constraints
- Application-level validation
- Type safety with Dart
- Input sanitization

## Performance Optimizations

### Database Indexes

- Primary key indexes
- Foreign key indexes
- Frequently queried columns
- Composite indexes for complex queries

### Query Optimization

- Efficient filtering
- Pagination support
- Lazy loading
- Caching strategies

## Testing

### Unit Tests

- Repository implementations
- Error handling
- Data transformations

### Integration Tests

- Supabase connectivity
- End-to-end workflows
- Error scenarios

## Deployment

### Environment Setup

1. Create Supabase project
2. Run database schema SQL
3. Configure RLS policies
4. Set up authentication
5. Deploy application

### Monitoring

- Error logging
- Performance metrics
- User activity tracking
- Database performance

## Future Enhancements

### Planned Features

- Real-time notifications
- Advanced reporting
- Mobile app integration
- API rate limiting
- Data backup strategies

### Scalability Considerations

- Database sharding
- Caching layers
- CDN integration
- Load balancing

## Troubleshooting

### Common Issues

1. **Authentication Errors**: Check Supabase credentials and RLS policies
2. **Database Errors**: Verify schema and constraints
3. **Network Errors**: Check connectivity and firewall settings
4. **Validation Errors**: Review data format and requirements

### Debug Mode

Enable debug logging for detailed error information and troubleshooting.

## Contributing

### Code Standards

- Follow Clean Architecture principles
- Use proper error handling
- Write comprehensive tests
- Document all public APIs

### Pull Request Process

1. Create feature branch
2. Implement changes
3. Add tests
4. Update documentation
5. Submit pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions:

- Create an issue in the repository
- Check the documentation
- Review the troubleshooting guide
- Contact the development team
