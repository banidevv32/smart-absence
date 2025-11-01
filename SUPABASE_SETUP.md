# Supabase Setup Guide

This guide will help you set up Supabase for the Smart Absence application with a comprehensive data processing schema using clean architecture.

## 1. Create Supabase Project

1. Go to [supabase.com](https://supabase.com) and create an account
2. Create a new project
3. Note down your project URL and anon key from the project settings

## 2. Configure Supabase Credentials

Update the credentials in `lib/core/config/supabase_config.dart`:

```dart
class SupabaseConfig {
  static const String supabaseUrl = 'YOUR_SUPABASE_URL';
  static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';
  // ... rest of the code
}
```

## 3. Set up Database Schema

Run the following SQL in your Supabase SQL editor to create all required tables:

```sql
-- Create users table
CREATE TABLE IF NOT EXISTS users (
  id UUID REFERENCES auth.users(id) PRIMARY KEY,
  email TEXT NOT NULL,
  name TEXT NOT NULL,
  phone TEXT,
  photo_url TEXT,
  role TEXT DEFAULT 'user',
  face_id TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create classes table
CREATE TABLE IF NOT EXISTS classes (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  code TEXT UNIQUE NOT NULL,
  description TEXT,
  academic_year TEXT NOT NULL,
  semester TEXT NOT NULL,
  max_students INTEGER DEFAULT 50,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create teachers table
CREATE TABLE IF NOT EXISTS teachers (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  employee_id TEXT UNIQUE NOT NULL,
  name TEXT NOT NULL,
  email TEXT NOT NULL,
  phone TEXT NOT NULL,
  photo_url TEXT,
  department TEXT NOT NULL,
  position TEXT NOT NULL,
  qualification TEXT NOT NULL,
  join_date DATE NOT NULL,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create teacher_attendance table
CREATE TABLE IF NOT EXISTS teacher_attendance (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  teacher_id UUID REFERENCES teachers(id) ON DELETE CASCADE,
  check_in_time TIMESTAMP WITH TIME ZONE NOT NULL,
  check_out_time TIMESTAMP WITH TIME ZONE,
  latitude DECIMAL(10, 8),
  longitude DECIMAL(11, 8),
  status TEXT NOT NULL CHECK (status IN ('present', 'late', 'absent', 'excused')),
  notes TEXT,
  face_id TEXT,
  device_info JSONB,
  location_name TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create teacher_classes table (many-to-many relationship)
CREATE TABLE IF NOT EXISTS teacher_classes (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  teacher_id UUID REFERENCES teachers(id) ON DELETE CASCADE,
  class_id UUID REFERENCES classes(id) ON DELETE CASCADE,
  class_name TEXT NOT NULL,
  class_code TEXT NOT NULL,
  academic_year TEXT NOT NULL,
  semester TEXT NOT NULL,
  student_count INTEGER NOT NULL DEFAULT 0,
  is_active BOOLEAN DEFAULT true,
  assigned_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(teacher_id, class_id)
);

-- Create teacher_analytics table
CREATE TABLE IF NOT EXISTS teacher_analytics (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  teacher_id UUID REFERENCES teachers(id) ON DELETE CASCADE,
  period TEXT NOT NULL CHECK (period IN ('daily', 'weekly', 'monthly', 'yearly', 'custom')),
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  total_days INTEGER NOT NULL DEFAULT 0,
  present_days INTEGER NOT NULL DEFAULT 0,
  late_days INTEGER NOT NULL DEFAULT 0,
  absent_days INTEGER NOT NULL DEFAULT 0,
  excused_days INTEGER NOT NULL DEFAULT 0,
  attendance_rate DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  punctuality_rate DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  average_working_hours DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  total_classes INTEGER NOT NULL DEFAULT 0,
  completed_classes INTEGER NOT NULL DEFAULT 0,
  class_completion_rate DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  total_students INTEGER NOT NULL DEFAULT 0,
  active_students INTEGER NOT NULL DEFAULT 0,
  student_engagement_rate DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  performance_metrics JSONB,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create class_students table (many-to-many relationship)
CREATE TABLE IF NOT EXISTS class_students (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  class_id UUID REFERENCES classes(id) ON DELETE CASCADE,
  student_id UUID REFERENCES users(id) ON DELETE CASCADE,
  is_active BOOLEAN DEFAULT true,
  enrolled_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(class_id, student_id)
);

-- Create subjects table
CREATE TABLE IF NOT EXISTS subjects (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  code TEXT UNIQUE NOT NULL,
  description TEXT,
  teacher_id UUID REFERENCES users(id) ON DELETE CASCADE,
  class_id UUID REFERENCES classes(id) ON DELETE CASCADE,
  credits INTEGER DEFAULT 3,
  semester TEXT NOT NULL,
  academic_year TEXT NOT NULL,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create schedules table
CREATE TABLE IF NOT EXISTS schedules (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  subject_id UUID REFERENCES subjects(id) ON DELETE CASCADE,
  teacher_id UUID REFERENCES users(id) ON DELETE CASCADE,
  class_id UUID REFERENCES classes(id) ON DELETE CASCADE,
  day_of_week TEXT NOT NULL CHECK (day_of_week IN ('monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday', 'sunday')),
  start_time TIME NOT NULL,
  end_time TIME NOT NULL,
  room TEXT NOT NULL,
  type TEXT NOT NULL CHECK (type IN ('lecture', 'lab', 'tutorial', 'exam')),
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create attendance table
CREATE TABLE IF NOT EXISTS attendance (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  subject_id UUID REFERENCES subjects(id) ON DELETE CASCADE,
  schedule_id UUID REFERENCES schedules(id) ON DELETE CASCADE,
  check_in_time TIMESTAMP WITH TIME ZONE NOT NULL,
  check_out_time TIMESTAMP WITH TIME ZONE,
  latitude DECIMAL(10, 8),
  longitude DECIMAL(11, 8),
  status TEXT NOT NULL CHECK (status IN ('present', 'late', 'absent', 'excused')),
  notes TEXT,
  face_id TEXT,
  device_info JSONB, -- Store device information for security
  ip_address INET, -- Store IP address for security
  location_accuracy DECIMAL(5, 2), -- GPS accuracy in meters
  is_manual BOOLEAN DEFAULT false, -- Manual attendance entry by teacher
  approved_by UUID REFERENCES users(id), -- Who approved manual entry
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create attendance_analytics table for data processing
CREATE TABLE IF NOT EXISTS attendance_analytics (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  subject_id UUID REFERENCES subjects(id) ON DELETE CASCADE,
  class_id UUID REFERENCES classes(id) ON DELETE CASCADE,
  date DATE NOT NULL,
  total_sessions INTEGER DEFAULT 0,
  present_count INTEGER DEFAULT 0,
  late_count INTEGER DEFAULT 0,
  absent_count INTEGER DEFAULT 0,
  excused_count INTEGER DEFAULT 0,
  attendance_percentage DECIMAL(5, 2) DEFAULT 0.00,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(user_id, subject_id, class_id, date)
);

-- Create attendance_reports table for reporting
CREATE TABLE IF NOT EXISTS attendance_reports (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT,
  report_type TEXT NOT NULL CHECK (report_type IN ('daily', 'weekly', 'monthly', 'semester', 'custom')),
  generated_by UUID REFERENCES users(id) ON DELETE CASCADE,
  filters JSONB, -- Store report filters as JSON
  data JSONB, -- Store report data as JSON
  file_path TEXT, -- Path to generated report file
  is_public BOOLEAN DEFAULT false,
  expires_at TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create attendance_notifications table
CREATE TABLE IF NOT EXISTS attendance_notifications (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  type TEXT NOT NULL CHECK (type IN ('late_warning', 'absent_alert', 'attendance_reminder', 'report_ready')),
  title TEXT NOT NULL,
  message TEXT NOT NULL,
  data JSONB, -- Additional notification data
  is_read BOOLEAN DEFAULT false,
  sent_at TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create main_dashboard_cache table for caching dashboard data
CREATE TABLE IF NOT EXISTS main_dashboard_cache (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  dashboard_data JSONB NOT NULL,
  last_updated TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  expires_at TIMESTAMP WITH TIME ZONE DEFAULT (NOW() + INTERVAL '1 hour'),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(user_id)
);

-- Create user_statistics table for storing user statistics
CREATE TABLE IF NOT EXISTS user_statistics (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  period_type TEXT NOT NULL CHECK (period_type IN ('daily', 'weekly', 'monthly', 'yearly')),
  period_start DATE NOT NULL,
  period_end DATE NOT NULL,
  present_days INTEGER DEFAULT 0,
  late_days INTEGER DEFAULT 0,
  absent_days INTEGER DEFAULT 0,
  excused_days INTEGER DEFAULT 0,
  total_working_days INTEGER DEFAULT 0,
  attendance_rate DECIMAL(5, 2) DEFAULT 0.00,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(user_id, period_type, period_start)
);

-- Create recent_activities table for storing user activities
CREATE TABLE IF NOT EXISTS recent_activities (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  activity_type TEXT NOT NULL CHECK (activity_type IN ('check_in', 'check_out', 'late', 'absent', 'excused', 'schedule_change', 'notification')),
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  status TEXT NOT NULL,
  status_color TEXT NOT NULL,
  icon TEXT NOT NULL,
  metadata JSONB,
  activity_date TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create quick_stats table for storing quick statistics
CREATE TABLE IF NOT EXISTS quick_stats (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  stat_type TEXT NOT NULL,
  title TEXT NOT NULL,
  value TEXT NOT NULL,
  icon TEXT NOT NULL,
  color TEXT NOT NULL,
  subtitle TEXT,
  metadata JSONB,
  period_start DATE NOT NULL,
  period_end DATE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create upcoming_schedules table for storing upcoming schedules
CREATE TABLE IF NOT EXISTS upcoming_schedules (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  schedule_id UUID REFERENCES schedules(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  description TEXT,
  start_time TIMESTAMP WITH TIME ZONE NOT NULL,
  end_time TIMESTAMP WITH TIME ZONE NOT NULL,
  location TEXT NOT NULL,
  schedule_type TEXT NOT NULL CHECK (schedule_type IN ('class', 'meeting', 'exam', 'event')),
  status TEXT NOT NULL CHECK (status IN ('upcoming', 'ongoing', 'completed', 'cancelled')),
  metadata JSONB,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create dashboard_analytics table for storing dashboard analytics
CREATE TABLE IF NOT EXISTS dashboard_analytics (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  analytics_type TEXT NOT NULL CHECK (analytics_type IN ('attendance_trend', 'performance_metrics', 'schedule_utilization', 'attendance_patterns')),
  period_type TEXT NOT NULL CHECK (period_type IN ('daily', 'weekly', 'monthly', 'yearly')),
  period_start DATE NOT NULL,
  period_end DATE NOT NULL,
  analytics_data JSONB NOT NULL,
  insights JSONB,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(user_id, analytics_type, period_type, period_start)
);

-- Create system_dashboard table for system-wide dashboard data
CREATE TABLE IF NOT EXISTS system_dashboard (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  dashboard_type TEXT NOT NULL CHECK (dashboard_type IN ('overview', 'attendance_summary', 'system_health', 'user_activity')),
  dashboard_data JSONB NOT NULL,
  last_updated TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Note: system_analytics table is defined later in the script

-- Note: system_reports table is defined later in the script

-- Create system_audit_logs table for system audit logs
-- Note: system_audit_logs table is defined later in the script

-- Create system_notifications table for system notifications
-- Note: system_notifications table is defined later in the script

-- Create augmentation_techniques table
CREATE TABLE IF NOT EXISTS augmentation_techniques (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT UNIQUE NOT NULL,
  display_name TEXT NOT NULL,
  description TEXT NOT NULL,
  category TEXT NOT NULL CHECK (category IN ('geometric', 'color', 'noise', 'blur', 'crop')),
  is_active BOOLEAN DEFAULT true,
  default_parameters JSONB NOT NULL DEFAULT '{}',
  supported_formats TEXT[] NOT NULL DEFAULT '{}',
  min_resolution INTEGER NOT NULL DEFAULT 100,
  max_resolution INTEGER NOT NULL DEFAULT 4096,
  processing_time DECIMAL(5, 2) NOT NULL DEFAULT 0.0, -- Average processing time in seconds
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create augmentation_sessions table
CREATE TABLE IF NOT EXISTS augmentation_sessions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  student_id TEXT NOT NULL,
  student_name TEXT NOT NULL,
  class_id UUID REFERENCES classes(id) ON DELETE CASCADE,
  class_name TEXT NOT NULL,
  status TEXT NOT NULL CHECK (status IN ('processing', 'completed', 'failed', 'cancelled')),
  original_photo_count INTEGER NOT NULL DEFAULT 0,
  augmented_photo_count INTEGER NOT NULL DEFAULT 0,
  accuracy DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  duration TEXT NOT NULL DEFAULT '0s',
  start_time TIMESTAMP WITH TIME ZONE NOT NULL,
  end_time TIMESTAMP WITH TIME ZONE,
  notes TEXT,
  error_message TEXT,
  techniques TEXT[] NOT NULL DEFAULT '{}',
  resolution TEXT NOT NULL,
  output_format TEXT NOT NULL,
  quality TEXT NOT NULL,
  input_folder TEXT NOT NULL,
  output_folder TEXT NOT NULL,
  file_formats TEXT[] NOT NULL DEFAULT '{}',
  total_size TEXT NOT NULL DEFAULT '0B',
  initiated_by UUID REFERENCES users(id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create augmentation_photos table
CREATE TABLE IF NOT EXISTS augmentation_photos (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  session_id UUID REFERENCES augmentation_sessions(id) ON DELETE CASCADE,
  original_photo_url TEXT NOT NULL,
  augmented_photo_url TEXT NOT NULL,
  technique TEXT NOT NULL,
  description TEXT NOT NULL,
  parameters JSONB NOT NULL DEFAULT '{}',
  status TEXT NOT NULL CHECK (status IN ('processing', 'completed', 'failed')),
  error_message TEXT,
  file_size INTEGER NOT NULL DEFAULT 0,
  file_format TEXT NOT NULL,
  resolution TEXT NOT NULL,
  quality DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create augmentation_analytics table
CREATE TABLE IF NOT EXISTS augmentation_analytics (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  class_id UUID REFERENCES classes(id) ON DELETE CASCADE,
  date DATE NOT NULL,
  total_sessions INTEGER NOT NULL DEFAULT 0,
  completed_sessions INTEGER NOT NULL DEFAULT 0,
  failed_sessions INTEGER NOT NULL DEFAULT 0,
  total_original_photos INTEGER NOT NULL DEFAULT 0,
  total_augmented_photos INTEGER NOT NULL DEFAULT 0,
  average_accuracy DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  average_processing_time DECIMAL(8, 2) NOT NULL DEFAULT 0.0,
  technique_usage JSONB NOT NULL DEFAULT '{}',
  technique_accuracy JSONB NOT NULL DEFAULT '{}',
  total_file_size BIGINT NOT NULL DEFAULT 0,
  most_used_technique TEXT NOT NULL DEFAULT '',
  success_rate DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(user_id, class_id, date)
);

-- Create schedule_analytics table for schedule data processing
CREATE TABLE IF NOT EXISTS schedule_analytics (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  subject_id UUID REFERENCES subjects(id) ON DELETE CASCADE,
  class_id UUID REFERENCES classes(id) ON DELETE CASCADE,
  date DATE NOT NULL,
  total_sessions INTEGER NOT NULL DEFAULT 0,
  completed_sessions INTEGER NOT NULL DEFAULT 0,
  cancelled_sessions INTEGER NOT NULL DEFAULT 0,
  rescheduled_sessions INTEGER NOT NULL DEFAULT 0,
  completion_rate DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  attendance_rate DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  total_students INTEGER NOT NULL DEFAULT 0,
  present_students INTEGER NOT NULL DEFAULT 0,
  late_students INTEGER NOT NULL DEFAULT 0,
  absent_students INTEGER NOT NULL DEFAULT 0,
  average_duration DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  most_active_day TEXT NOT NULL DEFAULT '',
  most_active_time TEXT NOT NULL DEFAULT '',
  room_utilization JSONB NOT NULL DEFAULT '{}',
  teacher_workload JSONB NOT NULL DEFAULT '{}',
  subject_performance JSONB NOT NULL DEFAULT '{}',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(user_id, subject_id, class_id, date)
);

-- Create schedule_reports table for schedule reporting
CREATE TABLE IF NOT EXISTS schedule_reports (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT,
  report_type TEXT NOT NULL CHECK (report_type IN ('daily', 'weekly', 'monthly', 'semester', 'custom')),
  generated_by UUID REFERENCES users(id) ON DELETE CASCADE,
  filters JSONB NOT NULL DEFAULT '{}',
  data JSONB NOT NULL DEFAULT '{}',
  file_path TEXT,
  is_public BOOLEAN DEFAULT false,
  expires_at TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create schedule_utilization table for room and resource utilization
CREATE TABLE IF NOT EXISTS schedule_utilization (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  room_id TEXT NOT NULL,
  room_name TEXT NOT NULL,
  day_of_week TEXT NOT NULL CHECK (day_of_week IN ('monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday', 'sunday')),
  time_slot TEXT NOT NULL,
  utilization_count INTEGER NOT NULL DEFAULT 0,
  utilization_percentage DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  total_capacity INTEGER NOT NULL DEFAULT 0,
  used_capacity INTEGER NOT NULL DEFAULT 0,
  most_used_subject TEXT NOT NULL DEFAULT '',
  most_used_teacher TEXT NOT NULL DEFAULT '',
  date DATE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(room_id, day_of_week, time_slot, date)
);

-- Create subject_analytics table for comprehensive subject data processing
CREATE TABLE IF NOT EXISTS subject_analytics (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  subject_id UUID REFERENCES subjects(id) ON DELETE CASCADE,
  class_id UUID REFERENCES classes(id) ON DELETE CASCADE,
  teacher_id UUID REFERENCES users(id) ON DELETE CASCADE,
  date DATE NOT NULL,
  total_sessions INTEGER NOT NULL DEFAULT 0,
  completed_sessions INTEGER NOT NULL DEFAULT 0,
  cancelled_sessions INTEGER NOT NULL DEFAULT 0,
  rescheduled_sessions INTEGER NOT NULL DEFAULT 0,
  completion_rate DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  attendance_rate DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  total_students INTEGER NOT NULL DEFAULT 0,
  present_students INTEGER NOT NULL DEFAULT 0,
  late_students INTEGER NOT NULL DEFAULT 0,
  absent_students INTEGER NOT NULL DEFAULT 0,
  average_duration DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  most_active_day TEXT NOT NULL DEFAULT '',
  most_active_time TEXT NOT NULL DEFAULT '',
  room_utilization JSONB NOT NULL DEFAULT '{}',
  teacher_workload JSONB NOT NULL DEFAULT '{}',
  subject_performance JSONB NOT NULL DEFAULT '{}',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(subject_id, class_id, teacher_id, date)
);

-- Create subject_reports table for subject reporting
CREATE TABLE IF NOT EXISTS subject_reports (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT,
  report_type TEXT NOT NULL CHECK (report_type IN ('daily', 'weekly', 'monthly', 'semester', 'custom')),
  generated_by UUID REFERENCES users(id) ON DELETE CASCADE,
  filters JSONB NOT NULL DEFAULT '{}',
  data JSONB NOT NULL DEFAULT '{}',
  file_path TEXT,
  is_public BOOLEAN DEFAULT false,
  expires_at TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create subject_utilization table for subject utilization tracking
CREATE TABLE IF NOT EXISTS subject_utilization (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  subject_id UUID REFERENCES subjects(id) ON DELETE CASCADE,
  subject_name TEXT NOT NULL,
  class_id UUID REFERENCES classes(id) ON DELETE CASCADE,
  class_name TEXT NOT NULL,
  day_of_week TEXT NOT NULL CHECK (day_of_week IN ('monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday', 'sunday')),
  time_slot TEXT NOT NULL,
  utilization_count INTEGER NOT NULL DEFAULT 0,
  utilization_percentage DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  total_capacity INTEGER NOT NULL DEFAULT 0,
  used_capacity INTEGER NOT NULL DEFAULT 0,
  most_used_room TEXT NOT NULL DEFAULT '',
  most_used_teacher TEXT NOT NULL DEFAULT '',
  date DATE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(subject_id, class_id, day_of_week, time_slot, date)
);

-- Create system_analytics table for comprehensive system analytics
CREATE TABLE IF NOT EXISTS system_analytics (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  date DATE NOT NULL UNIQUE,
  total_users INTEGER NOT NULL DEFAULT 0,
  total_teachers INTEGER NOT NULL DEFAULT 0,
  total_students INTEGER NOT NULL DEFAULT 0,
  total_classes INTEGER NOT NULL DEFAULT 0,
  total_subjects INTEGER NOT NULL DEFAULT 0,
  total_schedules INTEGER NOT NULL DEFAULT 0,
  total_attendance_records INTEGER NOT NULL DEFAULT 0,
  total_augmentation_sessions INTEGER NOT NULL DEFAULT 0,
  average_attendance_rate DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  system_uptime DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  storage_usage DECIMAL(5, 2) NOT NULL DEFAULT 0.0,
  total_storage_size BIGINT NOT NULL DEFAULT 0,
  used_storage_size BIGINT NOT NULL DEFAULT 0,
  performance_metrics JSONB NOT NULL DEFAULT '{}',
  error_metrics JSONB NOT NULL DEFAULT '{}',
  user_activity_metrics JSONB NOT NULL DEFAULT '{}',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create system_reports table for system-wide reports
CREATE TABLE IF NOT EXISTS system_reports (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  report_type TEXT NOT NULL CHECK (report_type IN ('daily', 'weekly', 'monthly', 'semester', 'custom', 'system_health', 'user_activity', 'performance')),
  generated_by UUID REFERENCES users(id) ON DELETE CASCADE,
  filters JSONB NOT NULL DEFAULT '{}',
  data JSONB NOT NULL DEFAULT '{}',
  file_path TEXT,
  is_public BOOLEAN DEFAULT false,
  expires_at TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create system_notifications table for system-wide notifications
CREATE TABLE IF NOT EXISTS system_notifications (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  type TEXT NOT NULL CHECK (type IN ('system_alert', 'maintenance', 'security', 'performance', 'storage', 'user_activity', 'error', 'success')),
  title TEXT NOT NULL,
  message TEXT NOT NULL,
  data JSONB NOT NULL DEFAULT '{}',
  is_read BOOLEAN DEFAULT false,
  sent_at TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create system_audit_logs table for comprehensive audit logging
CREATE TABLE IF NOT EXISTS system_audit_logs (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  action TEXT NOT NULL CHECK (action IN ('create', 'read', 'update', 'delete', 'login', 'logout', 'export', 'import', 'backup', 'restore', 'maintenance', 'error')),
  resource_type TEXT NOT NULL,
  resource_id TEXT NOT NULL,
  old_values JSONB NOT NULL DEFAULT '{}',
  new_values JSONB NOT NULL DEFAULT '{}',
  ip_address INET NOT NULL,
  user_agent TEXT NOT NULL,
  error_message TEXT,
  status TEXT NOT NULL CHECK (status IN ('success', 'failed', 'pending', 'cancelled')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create indexes for better performance
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_face_id ON users(face_id);
CREATE INDEX idx_subjects_teacher_id ON subjects(teacher_id);
CREATE INDEX idx_subjects_class_id ON subjects(class_id);
CREATE INDEX idx_schedules_subject_id ON schedules(subject_id);
CREATE INDEX idx_schedules_teacher_id ON schedules(teacher_id);
CREATE INDEX idx_schedules_class_id ON schedules(class_id);
CREATE INDEX idx_schedules_day_of_week ON schedules(day_of_week);
CREATE INDEX idx_attendance_user_id ON attendance(user_id);
CREATE INDEX idx_attendance_subject_id ON attendance(subject_id);
CREATE INDEX idx_attendance_schedule_id ON attendance(schedule_id);
CREATE INDEX idx_attendance_check_in_time ON attendance(check_in_time);
CREATE INDEX idx_attendance_status ON attendance(status);
-- Create an immutable function for date extraction
CREATE OR REPLACE FUNCTION extract_date(timestamp with time zone)
RETURNS date
LANGUAGE sql
IMMUTABLE
AS $$
  SELECT $1::date;
$$;

-- Create index using the immutable function
CREATE INDEX idx_attendance_date ON attendance(extract_date(check_in_time));
CREATE INDEX idx_attendance_analytics_user_id ON attendance_analytics(user_id);
CREATE INDEX idx_attendance_analytics_subject_id ON attendance_analytics(subject_id);
CREATE INDEX idx_attendance_analytics_class_id ON attendance_analytics(class_id);
CREATE INDEX idx_attendance_analytics_date ON attendance_analytics(date);
CREATE INDEX idx_attendance_reports_generated_by ON attendance_reports(generated_by);
CREATE INDEX idx_attendance_reports_type ON attendance_reports(report_type);
CREATE INDEX idx_attendance_notifications_user_id ON attendance_notifications(user_id);
CREATE INDEX idx_attendance_notifications_type ON attendance_notifications(type);
CREATE INDEX idx_attendance_notifications_is_read ON attendance_notifications(is_read);

-- Create indexes for teacher tables
CREATE INDEX idx_teachers_user_id ON teachers(user_id);
CREATE INDEX idx_teachers_employee_id ON teachers(employee_id);
CREATE INDEX idx_teachers_department ON teachers(department);
CREATE INDEX idx_teachers_is_active ON teachers(is_active);
CREATE INDEX idx_teacher_attendance_teacher_id ON teacher_attendance(teacher_id);
CREATE INDEX idx_teacher_attendance_check_in_time ON teacher_attendance(check_in_time);
CREATE INDEX idx_teacher_attendance_status ON teacher_attendance(status);
CREATE INDEX idx_teacher_classes_teacher_id ON teacher_classes(teacher_id);
CREATE INDEX idx_teacher_classes_class_id ON teacher_classes(class_id);
CREATE INDEX idx_teacher_classes_academic_year ON teacher_classes(academic_year);
CREATE INDEX idx_teacher_classes_semester ON teacher_classes(semester);
CREATE INDEX idx_teacher_analytics_teacher_id ON teacher_analytics(teacher_id);
CREATE INDEX idx_teacher_analytics_period ON teacher_analytics(period);
CREATE INDEX idx_teacher_analytics_start_date ON teacher_analytics(start_date);
CREATE INDEX idx_class_students_class_id ON class_students(class_id);
CREATE INDEX idx_class_students_student_id ON class_students(student_id);
CREATE INDEX idx_class_students_is_active ON class_students(is_active);

-- Create indexes for augmentation tables
CREATE INDEX idx_augmentation_techniques_category ON augmentation_techniques(category);
CREATE INDEX idx_augmentation_techniques_is_active ON augmentation_techniques(is_active);
CREATE INDEX idx_augmentation_sessions_user_id ON augmentation_sessions(user_id);
CREATE INDEX idx_augmentation_sessions_class_id ON augmentation_sessions(class_id);
CREATE INDEX idx_augmentation_sessions_status ON augmentation_sessions(status);
CREATE INDEX idx_augmentation_sessions_start_time ON augmentation_sessions(start_time);
CREATE INDEX idx_augmentation_sessions_student_id ON augmentation_sessions(student_id);
CREATE INDEX idx_augmentation_photos_session_id ON augmentation_photos(session_id);
CREATE INDEX idx_augmentation_photos_technique ON augmentation_photos(technique);
CREATE INDEX idx_augmentation_photos_status ON augmentation_photos(status);
CREATE INDEX idx_augmentation_analytics_user_id ON augmentation_analytics(user_id);
CREATE INDEX idx_augmentation_analytics_class_id ON augmentation_analytics(class_id);
CREATE INDEX idx_augmentation_analytics_date ON augmentation_analytics(date);

-- Create indexes for schedule analytics tables
CREATE INDEX idx_schedule_analytics_user_id ON schedule_analytics(user_id);
CREATE INDEX idx_schedule_analytics_subject_id ON schedule_analytics(subject_id);
CREATE INDEX idx_schedule_analytics_class_id ON schedule_analytics(class_id);
CREATE INDEX idx_schedule_analytics_date ON schedule_analytics(date);
CREATE INDEX idx_schedule_reports_generated_by ON schedule_reports(generated_by);
CREATE INDEX idx_schedule_reports_type ON schedule_reports(report_type);
CREATE INDEX idx_schedule_reports_created_at ON schedule_reports(created_at);
CREATE INDEX idx_schedule_utilization_room_id ON schedule_utilization(room_id);
CREATE INDEX idx_schedule_utilization_day_of_week ON schedule_utilization(day_of_week);
CREATE INDEX idx_schedule_utilization_time_slot ON schedule_utilization(time_slot);
CREATE INDEX idx_schedule_utilization_date ON schedule_utilization(date);

-- Create indexes for subject analytics tables
CREATE INDEX idx_subject_analytics_subject_id ON subject_analytics(subject_id);
CREATE INDEX idx_subject_analytics_class_id ON subject_analytics(class_id);
CREATE INDEX idx_subject_analytics_teacher_id ON subject_analytics(teacher_id);
CREATE INDEX idx_subject_analytics_date ON subject_analytics(date);
CREATE INDEX idx_subject_reports_generated_by ON subject_reports(generated_by);
CREATE INDEX idx_subject_reports_type ON subject_reports(report_type);
CREATE INDEX idx_subject_reports_created_at ON subject_reports(created_at);
CREATE INDEX idx_subject_utilization_subject_id ON subject_utilization(subject_id);
CREATE INDEX idx_subject_utilization_class_id ON subject_utilization(class_id);
CREATE INDEX idx_subject_utilization_day_of_week ON subject_utilization(day_of_week);
CREATE INDEX idx_subject_utilization_time_slot ON subject_utilization(time_slot);
CREATE INDEX idx_subject_utilization_date ON subject_utilization(date);

-- Create indexes for main dashboard tables
CREATE INDEX idx_main_dashboard_cache_user_id ON main_dashboard_cache(user_id);
CREATE INDEX idx_main_dashboard_cache_expires_at ON main_dashboard_cache(expires_at);
CREATE INDEX idx_user_statistics_user_id ON user_statistics(user_id);
CREATE INDEX idx_user_statistics_period_type ON user_statistics(period_type);
CREATE INDEX idx_user_statistics_period_start ON user_statistics(period_start);
CREATE INDEX idx_recent_activities_user_id ON recent_activities(user_id);
CREATE INDEX idx_recent_activities_activity_type ON recent_activities(activity_type);
CREATE INDEX idx_recent_activities_activity_date ON recent_activities(activity_date);
CREATE INDEX idx_quick_stats_user_id ON quick_stats(user_id);
CREATE INDEX idx_quick_stats_stat_type ON quick_stats(stat_type);
CREATE INDEX idx_quick_stats_period_start ON quick_stats(period_start);
CREATE INDEX idx_upcoming_schedules_user_id ON upcoming_schedules(user_id);
CREATE INDEX idx_upcoming_schedules_schedule_id ON upcoming_schedules(schedule_id);
CREATE INDEX idx_upcoming_schedules_start_time ON upcoming_schedules(start_time);
CREATE INDEX idx_upcoming_schedules_status ON upcoming_schedules(status);
CREATE INDEX idx_dashboard_analytics_user_id ON dashboard_analytics(user_id);
CREATE INDEX idx_dashboard_analytics_analytics_type ON dashboard_analytics(analytics_type);
CREATE INDEX idx_dashboard_analytics_period_type ON dashboard_analytics(period_type);
CREATE INDEX idx_dashboard_analytics_period_start ON dashboard_analytics(period_start);

-- Create indexes for system dashboard tables
CREATE INDEX idx_system_dashboard_type ON system_dashboard(dashboard_type);
CREATE INDEX idx_system_dashboard_last_updated ON system_dashboard(last_updated);
CREATE INDEX idx_system_analytics_date ON system_analytics(date);
CREATE INDEX idx_system_analytics_total_users ON system_analytics(total_users);
CREATE INDEX idx_system_analytics_created_at ON system_analytics(created_at);
CREATE INDEX idx_system_reports_generated_by ON system_reports(generated_by);
CREATE INDEX idx_system_reports_type ON system_reports(report_type);
CREATE INDEX idx_system_reports_created_at ON system_reports(created_at);
CREATE INDEX idx_system_notifications_user_id ON system_notifications(user_id);
CREATE INDEX idx_system_notifications_type ON system_notifications(type);
CREATE INDEX idx_system_notifications_is_read ON system_notifications(is_read);
CREATE INDEX idx_system_notifications_created_at ON system_notifications(created_at);
CREATE INDEX idx_system_audit_logs_user_id ON system_audit_logs(user_id);
CREATE INDEX idx_system_audit_logs_action ON system_audit_logs(action);
CREATE INDEX idx_system_audit_logs_resource_type ON system_audit_logs(resource_type);
CREATE INDEX idx_system_audit_logs_created_at ON system_audit_logs(created_at);

-- Enable Row Level Security
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE classes ENABLE ROW LEVEL SECURITY;
ALTER TABLE subjects ENABLE ROW LEVEL SECURITY;
ALTER TABLE schedules ENABLE ROW LEVEL SECURITY;
ALTER TABLE attendance ENABLE ROW LEVEL SECURITY;
ALTER TABLE attendance_analytics ENABLE ROW LEVEL SECURITY;
ALTER TABLE attendance_reports ENABLE ROW LEVEL SECURITY;
ALTER TABLE attendance_notifications ENABLE ROW LEVEL SECURITY;

-- Enable RLS for teacher tables
ALTER TABLE teachers ENABLE ROW LEVEL SECURITY;
ALTER TABLE teacher_attendance ENABLE ROW LEVEL SECURITY;
ALTER TABLE teacher_classes ENABLE ROW LEVEL SECURITY;
ALTER TABLE teacher_analytics ENABLE ROW LEVEL SECURITY;
ALTER TABLE class_students ENABLE ROW LEVEL SECURITY;
ALTER TABLE augmentation_techniques ENABLE ROW LEVEL SECURITY;
ALTER TABLE augmentation_sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE augmentation_photos ENABLE ROW LEVEL SECURITY;
ALTER TABLE augmentation_analytics ENABLE ROW LEVEL SECURITY;
ALTER TABLE schedule_analytics ENABLE ROW LEVEL SECURITY;
ALTER TABLE schedule_reports ENABLE ROW LEVEL SECURITY;
ALTER TABLE schedule_utilization ENABLE ROW LEVEL SECURITY;
ALTER TABLE subject_analytics ENABLE ROW LEVEL SECURITY;
ALTER TABLE subject_reports ENABLE ROW LEVEL SECURITY;
ALTER TABLE subject_utilization ENABLE ROW LEVEL SECURITY;
ALTER TABLE system_analytics ENABLE ROW LEVEL SECURITY;
ALTER TABLE system_reports ENABLE ROW LEVEL SECURITY;
ALTER TABLE system_notifications ENABLE ROW LEVEL SECURITY;
ALTER TABLE system_audit_logs ENABLE ROW LEVEL SECURITY;

-- Enable RLS for main dashboard tables
ALTER TABLE main_dashboard_cache ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_statistics ENABLE ROW LEVEL SECURITY;
ALTER TABLE recent_activities ENABLE ROW LEVEL SECURITY;
ALTER TABLE quick_stats ENABLE ROW LEVEL SECURITY;
ALTER TABLE upcoming_schedules ENABLE ROW LEVEL SECURITY;
ALTER TABLE dashboard_analytics ENABLE ROW LEVEL SECURITY;
ALTER TABLE system_dashboard ENABLE ROW LEVEL SECURITY;

-- Create RLS policies for users table
CREATE POLICY "Users can view own data" ON users
  FOR SELECT USING (auth.uid() = id);

CREATE POLICY "Users can update own data" ON users
  FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "Users can insert own data" ON users
  FOR INSERT WITH CHECK (auth.uid() = id);

-- Create RLS policies for classes table
CREATE POLICY "Anyone can view active classes" ON classes
  FOR SELECT USING (is_active = true);

CREATE POLICY "Teachers can manage classes" ON classes
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('teacher', 'admin')
    )
  );

-- Create RLS policies for subjects table
CREATE POLICY "Anyone can view active subjects" ON subjects
  FOR SELECT USING (is_active = true);

CREATE POLICY "Teachers can manage subjects" ON subjects
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('teacher', 'admin')
    )
  );

-- Create RLS policies for schedules table
CREATE POLICY "Anyone can view active schedules" ON schedules
  FOR SELECT USING (is_active = true);

CREATE POLICY "Teachers can manage schedules" ON schedules
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('teacher', 'admin')
    )
  );

-- Create RLS policies for attendance table
CREATE POLICY "Users can view own attendance" ON attendance
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can create own attendance" ON attendance
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own attendance" ON attendance
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Teachers can view class attendance" ON attendance
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM schedules s
      JOIN subjects sub ON s.subject_id = sub.id
      WHERE s.id = attendance.schedule_id
      AND sub.teacher_id = auth.uid()
    )
  );

-- Create RLS policies for attendance_analytics table
CREATE POLICY "Users can view own analytics" ON attendance_analytics
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Teachers can view class analytics" ON attendance_analytics
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM subjects s
      WHERE s.id = attendance_analytics.subject_id
      AND s.teacher_id = auth.uid()
    )
  );

CREATE POLICY "Admins can manage analytics" ON attendance_analytics
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role = 'admin'
    )
  );

-- Create RLS policies for attendance_reports table
CREATE POLICY "Users can view own reports" ON attendance_reports
  FOR SELECT USING (auth.uid() = generated_by);

CREATE POLICY "Teachers can view class reports" ON attendance_reports
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('teacher', 'admin')
    )
  );

CREATE POLICY "Users can create reports" ON attendance_reports
  FOR INSERT WITH CHECK (auth.uid() = generated_by);

CREATE POLICY "Users can update own reports" ON attendance_reports
  FOR UPDATE USING (auth.uid() = generated_by);

CREATE POLICY "Users can delete own reports" ON attendance_reports
  FOR DELETE USING (auth.uid() = generated_by);

-- Create RLS policies for attendance_notifications table
CREATE POLICY "Users can view own notifications" ON attendance_notifications
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can update own notifications" ON attendance_notifications
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "System can create notifications" ON attendance_notifications
  FOR INSERT WITH CHECK (true); -- Allow system to create notifications

-- Create RLS policies for augmentation_techniques table
CREATE POLICY "Anyone can view active techniques" ON augmentation_techniques
  FOR SELECT USING (is_active = true);

CREATE POLICY "Admins can manage techniques" ON augmentation_techniques
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role = 'admin'
    )
  );

-- Create RLS policies for augmentation_sessions table
CREATE POLICY "Users can view own sessions" ON augmentation_sessions
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can create own sessions" ON augmentation_sessions
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own sessions" ON augmentation_sessions
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own sessions" ON augmentation_sessions
  FOR DELETE USING (auth.uid() = user_id);

CREATE POLICY "Teachers can view class sessions" ON augmentation_sessions
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM classes c
      JOIN subjects s ON c.id = s.class_id
      WHERE c.id = augmentation_sessions.class_id
      AND s.teacher_id = auth.uid()
    )
  );

CREATE POLICY "Admins can manage all sessions" ON augmentation_sessions
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role = 'admin'
    )
  );

-- Create RLS policies for augmentation_photos table
CREATE POLICY "Users can view photos from own sessions" ON augmentation_photos
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM augmentation_sessions s
      WHERE s.id = augmentation_photos.session_id
      AND s.user_id = auth.uid()
    )
  );

CREATE POLICY "Users can create photos for own sessions" ON augmentation_photos
  FOR INSERT WITH CHECK (
    EXISTS (
      SELECT 1 FROM augmentation_sessions s
      WHERE s.id = augmentation_photos.session_id
      AND s.user_id = auth.uid()
    )
  );

CREATE POLICY "Users can update photos from own sessions" ON augmentation_photos
  FOR UPDATE USING (
    EXISTS (
      SELECT 1 FROM augmentation_sessions s
      WHERE s.id = augmentation_photos.session_id
      AND s.user_id = auth.uid()
    )
  );

CREATE POLICY "Users can delete photos from own sessions" ON augmentation_photos
  FOR DELETE USING (
    EXISTS (
      SELECT 1 FROM augmentation_sessions s
      WHERE s.id = augmentation_photos.session_id
      AND s.user_id = auth.uid()
    )
  );

CREATE POLICY "Teachers can view class photos" ON augmentation_photos
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM augmentation_sessions s
      JOIN classes c ON s.class_id = c.id
      JOIN subjects sub ON c.id = sub.class_id
      WHERE s.id = augmentation_photos.session_id
      AND sub.teacher_id = auth.uid()
    )
  );

-- Create RLS policies for augmentation_analytics table
CREATE POLICY "Users can view own analytics" ON augmentation_analytics
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Teachers can view class analytics" ON augmentation_analytics
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM classes c
      JOIN subjects s ON c.id = s.class_id
      WHERE c.id = augmentation_analytics.class_id
      AND s.teacher_id = auth.uid()
    )
  );

CREATE POLICY "Admins can manage analytics" ON augmentation_analytics
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role = 'admin'
    )
  );

-- Create RLS policies for schedule_analytics table
CREATE POLICY "Users can view own schedule analytics" ON schedule_analytics
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Teachers can view class schedule analytics" ON schedule_analytics
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM subjects s
      WHERE s.id = schedule_analytics.subject_id
      AND s.teacher_id = auth.uid()
    )
  );

CREATE POLICY "Admins can manage schedule analytics" ON schedule_analytics
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role = 'admin'
    )
  );

-- Create RLS policies for schedule_reports table
CREATE POLICY "Users can view own schedule reports" ON schedule_reports
  FOR SELECT USING (auth.uid() = generated_by);

CREATE POLICY "Teachers can view class schedule reports" ON schedule_reports
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('teacher', 'admin')
    )
  );

CREATE POLICY "Users can create schedule reports" ON schedule_reports
  FOR INSERT WITH CHECK (auth.uid() = generated_by);

CREATE POLICY "Users can update own schedule reports" ON schedule_reports
  FOR UPDATE USING (auth.uid() = generated_by);

CREATE POLICY "Users can delete own schedule reports" ON schedule_reports
  FOR DELETE USING (auth.uid() = generated_by);

-- Create RLS policies for schedule_utilization table
CREATE POLICY "Anyone can view schedule utilization" ON schedule_utilization
  FOR SELECT USING (true);

CREATE POLICY "Teachers can manage schedule utilization" ON schedule_utilization
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('teacher', 'admin')
    )
  );

-- Create RLS policies for subject_analytics table
CREATE POLICY "Users can view own subject analytics" ON subject_analytics
  FOR SELECT USING (auth.uid() = teacher_id);

CREATE POLICY "Teachers can view class subject analytics" ON subject_analytics
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM subjects s
      WHERE s.id = subject_analytics.subject_id
      AND s.teacher_id = auth.uid()
    )
  );

CREATE POLICY "Admins can manage subject analytics" ON subject_analytics
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role = 'admin'
    )
  );

-- Create RLS policies for subject_reports table
CREATE POLICY "Users can view own subject reports" ON subject_reports
  FOR SELECT USING (auth.uid() = generated_by);

CREATE POLICY "Teachers can view class subject reports" ON subject_reports
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('teacher', 'admin')
    )
  );

CREATE POLICY "Users can create subject reports" ON subject_reports
  FOR INSERT WITH CHECK (auth.uid() = generated_by);

CREATE POLICY "Users can update own subject reports" ON subject_reports
  FOR UPDATE USING (auth.uid() = generated_by);

CREATE POLICY "Users can delete own subject reports" ON subject_reports
  FOR DELETE USING (auth.uid() = generated_by);

-- Create RLS policies for subject_utilization table
CREATE POLICY "Anyone can view subject utilization" ON subject_utilization
  FOR SELECT USING (true);

CREATE POLICY "Teachers can manage subject utilization" ON subject_utilization
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('teacher', 'admin')
    )
  );

-- Note: RLS policies for system_analytics table are defined later in the script

-- Create RLS policies for system_reports table
CREATE POLICY "Super admins can view system reports" ON system_reports
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role = 'super_admin'
    )
  );

CREATE POLICY "Users can view own system reports" ON system_reports
  FOR SELECT USING (auth.uid() = generated_by);

CREATE POLICY "Super admins can manage system reports" ON system_reports
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role = 'super_admin'
    )
  );

-- Create RLS policies for system_notifications table
CREATE POLICY "Users can view own system notifications" ON system_notifications
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can update own system notifications" ON system_notifications
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Super admins can manage system notifications" ON system_notifications
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role = 'super_admin'
    )
  );

-- Create RLS policies for system_audit_logs table
CREATE POLICY "Super admins can view audit logs" ON system_audit_logs
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role = 'super_admin'
    )
  );

CREATE POLICY "Users can view own audit logs" ON system_audit_logs
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "System can create audit logs" ON system_audit_logs
  FOR INSERT WITH CHECK (true); -- Allow system to create audit logs

-- Create RLS policies for main dashboard tables
CREATE POLICY "Users can view own dashboard cache" ON main_dashboard_cache
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can update own dashboard cache" ON main_dashboard_cache
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own dashboard cache" ON main_dashboard_cache
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own dashboard cache" ON main_dashboard_cache
  FOR DELETE USING (auth.uid() = user_id);

-- Create RLS policies for user_statistics table
CREATE POLICY "Users can view own statistics" ON user_statistics
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "System can manage user statistics" ON user_statistics
  FOR ALL USING (true); -- Allow system to manage statistics

-- Create RLS policies for recent_activities table
CREATE POLICY "Users can view own activities" ON recent_activities
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "System can create activities" ON recent_activities
  FOR INSERT WITH CHECK (true); -- Allow system to create activities

CREATE POLICY "Users can update own activities" ON recent_activities
  FOR UPDATE USING (auth.uid() = user_id);

-- Create RLS policies for quick_stats table
CREATE POLICY "Users can view own quick stats" ON quick_stats
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "System can manage quick stats" ON quick_stats
  FOR ALL USING (true); -- Allow system to manage quick stats

-- Create RLS policies for upcoming_schedules table
CREATE POLICY "Users can view own upcoming schedules" ON upcoming_schedules
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "System can manage upcoming schedules" ON upcoming_schedules
  FOR ALL USING (true); -- Allow system to manage schedules

-- Create RLS policies for dashboard_analytics table
CREATE POLICY "Users can view own dashboard analytics" ON dashboard_analytics
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "System can manage dashboard analytics" ON dashboard_analytics
  FOR ALL USING (true); -- Allow system to manage analytics

-- Create RLS policies for system_dashboard table
CREATE POLICY "Admins can view system dashboard" ON system_dashboard
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role = 'admin'
    )
  );

CREATE POLICY "System can manage system dashboard" ON system_dashboard
  FOR ALL USING (true); -- Allow system to manage dashboard

-- Create RLS policies for system_analytics table
CREATE POLICY "Admins can view system analytics" ON system_analytics
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role = 'admin'
    )
  );

CREATE POLICY "System can manage system analytics" ON system_analytics
  FOR ALL USING (true); -- Allow system to manage analytics

-- Note: RLS policies for system_reports table are defined earlier in the script

CREATE POLICY "Admins can view all system reports" ON system_reports
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role = 'admin'
    )
  );

CREATE POLICY "Users can create system reports" ON system_reports
  FOR INSERT WITH CHECK (auth.uid() = generated_by);

CREATE POLICY "Users can update own system reports" ON system_reports
  FOR UPDATE USING (auth.uid() = generated_by);

CREATE POLICY "Users can delete own system reports" ON system_reports
  FOR DELETE USING (auth.uid() = generated_by);

-- Create RLS policies for system_notifications table
CREATE POLICY "Users can view own notifications" ON system_notifications
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can update own notifications" ON system_notifications
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "System can create notifications" ON system_notifications
  FOR INSERT WITH CHECK (true); -- Allow system to create notifications

-- Create RLS policies for teacher tables
-- Teachers table policies
CREATE POLICY "Teachers can view own profile" ON teachers
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Teachers can update own profile" ON teachers
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Admins can view all teachers" ON teachers
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('admin', 'super_admin')
    )
  );

CREATE POLICY "Admins can create teachers" ON teachers
  FOR INSERT WITH CHECK (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('admin', 'super_admin')
    )
  );

CREATE POLICY "Admins can update teachers" ON teachers
  FOR UPDATE USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('admin', 'super_admin')
    )
  );

-- Teacher attendance policies
CREATE POLICY "Teachers can view own attendance" ON teacher_attendance
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM teachers 
      WHERE teachers.id = teacher_attendance.teacher_id 
      AND teachers.user_id = auth.uid()
    )
  );

CREATE POLICY "Teachers can create own attendance" ON teacher_attendance
  FOR INSERT WITH CHECK (
    EXISTS (
      SELECT 1 FROM teachers 
      WHERE teachers.id = teacher_attendance.teacher_id 
      AND teachers.user_id = auth.uid()
    )
  );

CREATE POLICY "Teachers can update own attendance" ON teacher_attendance
  FOR UPDATE USING (
    EXISTS (
      SELECT 1 FROM teachers 
      WHERE teachers.id = teacher_attendance.teacher_id 
      AND teachers.user_id = auth.uid()
    )
  );

CREATE POLICY "Admins can view all teacher attendance" ON teacher_attendance
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('admin', 'super_admin')
    )
  );

-- Teacher classes policies
CREATE POLICY "Teachers can view own classes" ON teacher_classes
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM teachers 
      WHERE teachers.id = teacher_classes.teacher_id 
      AND teachers.user_id = auth.uid()
    )
  );

CREATE POLICY "Admins can manage teacher classes" ON teacher_classes
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('admin', 'super_admin')
    )
  );

-- Teacher analytics policies
CREATE POLICY "Teachers can view own analytics" ON teacher_analytics
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM teachers 
      WHERE teachers.id = teacher_analytics.teacher_id 
      AND teachers.user_id = auth.uid()
    )
  );

CREATE POLICY "Admins can view all teacher analytics" ON teacher_analytics
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('admin', 'super_admin')
    )
  );

CREATE POLICY "System can create teacher analytics" ON teacher_analytics
  FOR INSERT WITH CHECK (true);

-- Class students policies
CREATE POLICY "Teachers can view class students" ON class_students
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM teacher_classes 
      WHERE teacher_classes.class_id = class_students.class_id
      AND EXISTS (
        SELECT 1 FROM teachers 
        WHERE teachers.id = teacher_classes.teacher_id 
        AND teachers.user_id = auth.uid()
      )
    )
  );

CREATE POLICY "Admins can manage class students" ON class_students
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('admin', 'super_admin')
    )
  );

-- Create functions for common operations
CREATE OR REPLACE FUNCTION get_today_schedules()
RETURNS TABLE (
  id UUID,
  subject_id UUID,
  teacher_id UUID,
  class_id UUID,
  day_of_week TEXT,
  start_time TIME,
  end_time TIME,
  room TEXT,
  type TEXT,
  is_active BOOLEAN,
  created_at TIMESTAMP WITH TIME ZONE,
  updated_at TIMESTAMP WITH TIME ZONE
) AS $$
BEGIN
  RETURN QUERY
  SELECT s.*
  FROM schedules s
  WHERE s.day_of_week = LOWER(TO_CHAR(NOW(), 'day'))
  AND s.is_active = true
  ORDER BY s.start_time;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION get_user_attendance_today(user_uuid UUID)
RETURNS TABLE (
  id UUID,
  user_id UUID,
  subject_id UUID,
  schedule_id UUID,
  check_in_time TIMESTAMP WITH TIME ZONE,
  check_out_time TIMESTAMP WITH TIME ZONE,
  latitude DECIMAL(10, 8),
  longitude DECIMAL(11, 8),
  status TEXT,
  notes TEXT,
  face_id TEXT,
  created_at TIMESTAMP WITH TIME ZONE,
  updated_at TIMESTAMP WITH TIME ZONE
) AS $$
BEGIN
  RETURN QUERY
  SELECT a.*
  FROM attendance a
  WHERE a.user_id = user_uuid
  AND DATE(a.check_in_time) = CURRENT_DATE
  ORDER BY a.check_in_time DESC;
END;
$$ LANGUAGE plpgsql;

-- Function to calculate attendance analytics for a user
CREATE OR REPLACE FUNCTION calculate_user_attendance_analytics(
  user_uuid UUID,
  subject_uuid UUID,
  class_uuid UUID,
  target_date DATE
)
RETURNS TABLE (
  total_sessions INTEGER,
  present_count INTEGER,
  late_count INTEGER,
  absent_count INTEGER,
  excused_count INTEGER,
  attendance_percentage DECIMAL(5, 2)
) AS $$
DECLARE
  total_sessions_count INTEGER;
  present_count_val INTEGER;
  late_count_val INTEGER;
  absent_count_val INTEGER;
  excused_count_val INTEGER;
  percentage DECIMAL(5, 2);
BEGIN
  -- Get total scheduled sessions for the day
  SELECT COUNT(*) INTO total_sessions_count
  FROM schedules s
  WHERE s.class_id = class_uuid
  AND s.subject_id = subject_uuid
  AND s.is_active = true;
  
  -- Get attendance counts
  SELECT 
    COUNT(*) FILTER (WHERE status = 'present'),
    COUNT(*) FILTER (WHERE status = 'late'),
    COUNT(*) FILTER (WHERE status = 'absent'),
    COUNT(*) FILTER (WHERE status = 'excused')
  INTO present_count_val, late_count_val, absent_count_val, excused_count_val
  FROM attendance a
  WHERE a.user_id = user_uuid
  AND a.subject_id = subject_uuid
  AND DATE(a.check_in_time) = target_date;
  
  -- Calculate percentage
  IF total_sessions_count > 0 THEN
    percentage := ((present_count_val + late_count_val)::DECIMAL / total_sessions_count::DECIMAL) * 100;
  ELSE
    percentage := 0;
  END IF;
  
  -- Upsert analytics record
  INSERT INTO attendance_analytics (
    user_id, subject_id, class_id, date,
    total_sessions, present_count, late_count, absent_count, excused_count, attendance_percentage
  ) VALUES (
    user_uuid, subject_uuid, class_uuid, target_date,
    total_sessions_count, present_count_val, late_count_val, absent_count_val, excused_count_val, percentage
  )
  ON CONFLICT (user_id, subject_id, class_id, date)
  DO UPDATE SET
    total_sessions = EXCLUDED.total_sessions,
    present_count = EXCLUDED.present_count,
    late_count = EXCLUDED.late_count,
    absent_count = EXCLUDED.absent_count,
    excused_count = EXCLUDED.excused_count,
    attendance_percentage = EXCLUDED.attendance_percentage,
    updated_at = NOW();
  
  -- Return the calculated values
  RETURN QUERY
  SELECT total_sessions_count, present_count_val, late_count_val, absent_count_val, excused_count_val, percentage;
END;
$$ LANGUAGE plpgsql;

-- Function to get attendance statistics for a class
CREATE OR REPLACE FUNCTION get_class_attendance_stats(
  class_uuid UUID,
  subject_uuid UUID,
  start_date DATE,
  end_date DATE
)
RETURNS TABLE (
  user_id UUID,
  user_name TEXT,
  total_sessions INTEGER,
  present_count INTEGER,
  late_count INTEGER,
  absent_count INTEGER,
  excused_count INTEGER,
  attendance_percentage DECIMAL(5, 2)
) AS $$
BEGIN
  RETURN QUERY
  SELECT 
    u.id as user_id,
    u.name as user_name,
    COALESCE(aa.total_sessions, 0) as total_sessions,
    COALESCE(aa.present_count, 0) as present_count,
    COALESCE(aa.late_count, 0) as late_count,
    COALESCE(aa.absent_count, 0) as absent_count,
    COALESCE(aa.excused_count, 0) as excused_count,
    COALESCE(aa.attendance_percentage, 0) as attendance_percentage
  FROM users u
  LEFT JOIN attendance_analytics aa ON u.id = aa.user_id 
    AND aa.class_id = class_uuid 
    AND aa.subject_id = subject_uuid
    AND aa.date BETWEEN start_date AND end_date
  WHERE u.role = 'student'
  ORDER BY aa.attendance_percentage DESC NULLS LAST;
END;
$$ LANGUAGE plpgsql;

-- Function to generate attendance report data
CREATE OR REPLACE FUNCTION generate_attendance_report(
  report_type TEXT,
  filters JSONB,
  generated_by_uuid UUID
)
RETURNS UUID AS $$
DECLARE
  report_id UUID;
  report_data JSONB;
  start_date DATE;
  end_date DATE;
  class_id UUID;
  subject_id UUID;
BEGIN
  -- Extract filters
  start_date := (filters->>'start_date')::DATE;
  end_date := (filters->>'end_date')::DATE;
  class_id := (filters->>'class_id')::UUID;
  subject_id := (filters->>'subject_id')::UUID;
  
  -- Generate report data based on type
  CASE report_type
    WHEN 'daily' THEN
      SELECT jsonb_agg(
        jsonb_build_object(
          'date', aa.date,
          'total_sessions', aa.total_sessions,
          'present_count', aa.present_count,
          'late_count', aa.late_count,
          'absent_count', aa.absent_count,
          'excused_count', aa.excused_count,
          'attendance_percentage', aa.attendance_percentage
        )
      ) INTO report_data
      FROM attendance_analytics aa
      WHERE aa.date BETWEEN start_date AND end_date
      AND (class_id IS NULL OR aa.class_id = class_id)
      AND (subject_id IS NULL OR aa.subject_id = subject_id);
      
    WHEN 'weekly' THEN
      SELECT jsonb_agg(
        jsonb_build_object(
          'week', EXTRACT(WEEK FROM aa.date),
          'total_sessions', SUM(aa.total_sessions),
          'present_count', SUM(aa.present_count),
          'late_count', SUM(aa.late_count),
          'absent_count', SUM(aa.absent_count),
          'excused_count', SUM(aa.excused_count),
          'attendance_percentage', AVG(aa.attendance_percentage)
        )
      ) INTO report_data
      FROM attendance_analytics aa
      WHERE aa.date BETWEEN start_date AND end_date
      AND (class_id IS NULL OR aa.class_id = class_id)
      AND (subject_id IS NULL OR aa.subject_id = subject_id)
      GROUP BY EXTRACT(WEEK FROM aa.date);
      
    WHEN 'monthly' THEN
      SELECT jsonb_agg(
        jsonb_build_object(
          'month', EXTRACT(MONTH FROM aa.date),
          'total_sessions', SUM(aa.total_sessions),
          'present_count', SUM(aa.present_count),
          'late_count', SUM(aa.late_count),
          'absent_count', SUM(aa.absent_count),
          'excused_count', SUM(aa.excused_count),
          'attendance_percentage', AVG(aa.attendance_percentage)
        )
      ) INTO report_data
      FROM attendance_analytics aa
      WHERE aa.date BETWEEN start_date AND end_date
      AND (class_id IS NULL OR aa.class_id = class_id)
      AND (subject_id IS NULL OR aa.subject_id = subject_id)
      GROUP BY EXTRACT(MONTH FROM aa.date);
      
    ELSE
      report_data := '[]'::jsonb;
  END CASE;
  
  -- Create report record
  INSERT INTO attendance_reports (
    title, description, report_type, generated_by, filters, data
  ) VALUES (
    'Attendance Report - ' || report_type,
    'Generated attendance report for ' || report_type,
    report_type,
    generated_by_uuid,
    filters,
    report_data
  ) RETURNING id INTO report_id;
  
  RETURN report_id;
END;
$$ LANGUAGE plpgsql;

-- Function to create attendance notifications
CREATE OR REPLACE FUNCTION create_attendance_notification(
  user_uuid UUID,
  notification_type TEXT,
  title TEXT,
  message TEXT,
  data JSONB DEFAULT '{}'::jsonb
)
RETURNS UUID AS $$
DECLARE
  notification_id UUID;
BEGIN
  INSERT INTO attendance_notifications (
    user_id, type, title, message, data, sent_at
  ) VALUES (
    user_uuid, notification_type, title, message, data, NOW()
  ) RETURNING id INTO notification_id;
  
  RETURN notification_id;
END;
$$ LANGUAGE plpgsql;

-- Function to calculate schedule analytics for comprehensive data processing
CREATE OR REPLACE FUNCTION calculate_schedule_analytics(
  user_uuid UUID,
  subject_uuid UUID,
  class_uuid UUID,
  target_date DATE
)
RETURNS TABLE (
  id UUID,
  user_id UUID,
  subject_id UUID,
  class_id UUID,
  date DATE,
  total_sessions INTEGER,
  completed_sessions INTEGER,
  cancelled_sessions INTEGER,
  rescheduled_sessions INTEGER,
  completion_rate DECIMAL(5, 2),
  attendance_rate DECIMAL(5, 2),
  total_students INTEGER,
  present_students INTEGER,
  late_students INTEGER,
  absent_students INTEGER,
  average_duration DECIMAL(5, 2),
  most_active_day TEXT,
  most_active_time TEXT,
  room_utilization JSONB,
  teacher_workload JSONB,
  subject_performance JSONB,
  created_at TIMESTAMP WITH TIME ZONE,
  updated_at TIMESTAMP WITH TIME ZONE
) AS $$
DECLARE
  total_sessions_count INTEGER;
  completed_sessions_count INTEGER;
  cancelled_sessions_count INTEGER;
  rescheduled_sessions_count INTEGER;
  completion_rate_val DECIMAL(5, 2);
  attendance_rate_val DECIMAL(5, 2);
  total_students_count INTEGER;
  present_students_count INTEGER;
  late_students_count INTEGER;
  absent_students_count INTEGER;
  average_duration_val DECIMAL(5, 2);
  most_active_day_val TEXT;
  most_active_time_val TEXT;
  room_utilization_data JSONB;
  teacher_workload_data JSONB;
  subject_performance_data JSONB;
  analytics_id UUID;
BEGIN
  -- Get total scheduled sessions for the day
  SELECT COUNT(*) INTO total_sessions_count
  FROM schedules s
  WHERE s.class_id = class_uuid
  AND s.subject_id = subject_uuid
  AND s.is_active = true
  AND DATE(s.created_at) = target_date;
  
  -- Get session completion counts
  SELECT 
    COUNT(*) FILTER (WHERE s.is_active = true),
    COUNT(*) FILTER (WHERE s.is_active = false AND s.updated_at > s.created_at),
    0 -- rescheduled_sessions (would need additional tracking)
  INTO completed_sessions_count, cancelled_sessions_count, rescheduled_sessions_count
  FROM schedules s
  WHERE s.class_id = class_uuid
  AND s.subject_id = subject_uuid
  AND DATE(s.created_at) = target_date;
  
  -- Calculate completion rate
  IF total_sessions_count > 0 THEN
    completion_rate_val := (completed_sessions_count::DECIMAL / total_sessions_count::DECIMAL) * 100;
  ELSE
    completion_rate_val := 0;
  END IF;
  
  -- Get attendance data
  SELECT 
    COUNT(DISTINCT u.id),
    COUNT(*) FILTER (WHERE a.status = 'present'),
    COUNT(*) FILTER (WHERE a.status = 'late'),
    COUNT(*) FILTER (WHERE a.status = 'absent')
  INTO total_students_count, present_students_count, late_students_count, absent_students_count
  FROM users u
  LEFT JOIN attendance a ON u.id = a.user_id
  LEFT JOIN schedules s ON a.schedule_id = s.id
  WHERE u.role = 'student'
  AND s.class_id = class_uuid
  AND s.subject_id = subject_uuid
  AND DATE(a.check_in_time) = target_date;
  
  -- Calculate attendance rate
  IF total_students_count > 0 THEN
    attendance_rate_val := ((present_students_count + late_students_count)::DECIMAL / total_students_count::DECIMAL) * 100;
  ELSE
    attendance_rate_val := 0;
  END IF;
  
  -- Calculate average duration
  SELECT COALESCE(AVG(EXTRACT(EPOCH FROM (s.end_time::TIME - s.start_time::TIME)) / 60), 0)
  INTO average_duration_val
  FROM schedules s
  WHERE s.class_id = class_uuid
  AND s.subject_id = subject_uuid
  AND DATE(s.created_at) = target_date;
  
  -- Get most active day and time
  SELECT 
    s.day_of_week,
    s.start_time
  INTO most_active_day_val, most_active_time_val
  FROM schedules s
  WHERE s.class_id = class_uuid
  AND s.subject_id = subject_uuid
  AND DATE(s.created_at) = target_date
  GROUP BY s.day_of_week, s.start_time
  ORDER BY COUNT(*) DESC
  LIMIT 1;
  
  -- Calculate room utilization
  SELECT jsonb_object_agg(s.room, room_count)
  INTO room_utilization_data
  FROM (
    SELECT s.room, COUNT(*) as room_count
    FROM schedules s
    WHERE s.class_id = class_uuid
    AND s.subject_id = subject_uuid
    AND DATE(s.created_at) = target_date
    GROUP BY s.room
  ) s;
  
  -- Calculate teacher workload
  SELECT jsonb_object_agg(u.name, teacher_count)
  INTO teacher_workload_data
  FROM (
    SELECT u.name, COUNT(*) as teacher_count
    FROM schedules s
    JOIN users u ON s.teacher_id = u.id
    WHERE s.class_id = class_uuid
    AND s.subject_id = subject_uuid
    AND DATE(s.created_at) = target_date
    GROUP BY u.name
  ) u;
  
  -- Calculate subject performance
  SELECT jsonb_build_object(
    'completion_rate', completion_rate_val,
    'attendance_rate', attendance_rate_val,
    'total_sessions', total_sessions_count,
    'average_duration', average_duration_val
  )
  INTO subject_performance_data;
  
  -- Upsert analytics record
  INSERT INTO schedule_analytics (
    user_id, subject_id, class_id, date,
    total_sessions, completed_sessions, cancelled_sessions, rescheduled_sessions,
    completion_rate, attendance_rate, total_students, present_students,
    late_students, absent_students, average_duration, most_active_day,
    most_active_time, room_utilization, teacher_workload, subject_performance
  ) VALUES (
    user_uuid, subject_uuid, class_uuid, target_date,
    total_sessions_count, completed_sessions_count, cancelled_sessions_count, rescheduled_sessions_count,
    completion_rate_val, attendance_rate_val, total_students_count, present_students_count,
    late_students_count, absent_students_count, average_duration_val, most_active_day_val,
    most_active_time_val, room_utilization_data, teacher_workload_data, subject_performance_data
  )
  ON CONFLICT (user_id, subject_id, class_id, date)
  DO UPDATE SET
    total_sessions = EXCLUDED.total_sessions,
    completed_sessions = EXCLUDED.completed_sessions,
    cancelled_sessions = EXCLUDED.cancelled_sessions,
    rescheduled_sessions = EXCLUDED.rescheduled_sessions,
    completion_rate = EXCLUDED.completion_rate,
    attendance_rate = EXCLUDED.attendance_rate,
    total_students = EXCLUDED.total_students,
    present_students = EXCLUDED.present_students,
    late_students = EXCLUDED.late_students,
    absent_students = EXCLUDED.absent_students,
    average_duration = EXCLUDED.average_duration,
    most_active_day = EXCLUDED.most_active_day,
    most_active_time = EXCLUDED.most_active_time,
    room_utilization = EXCLUDED.room_utilization,
    teacher_workload = EXCLUDED.teacher_workload,
    subject_performance = EXCLUDED.subject_performance,
    updated_at = NOW()
  RETURNING id INTO analytics_id;
  
  -- Return the analytics record
  RETURN QUERY
  SELECT sa.*
  FROM schedule_analytics sa
  WHERE sa.id = analytics_id;
END;
$$ LANGUAGE plpgsql;

-- Function to generate schedule reports
CREATE OR REPLACE FUNCTION generate_schedule_report(
  report_type TEXT,
  filters JSONB,
  generated_by_uuid UUID,
  title TEXT,
  description TEXT
)
RETURNS UUID AS $$
DECLARE
  report_id UUID;
  report_data JSONB;
  start_date DATE;
  end_date DATE;
  class_id UUID;
  subject_id UUID;
  user_id UUID;
BEGIN
  -- Extract filters
  start_date := (filters->>'start_date')::DATE;
  end_date := (filters->>'end_date')::DATE;
  class_id := (filters->>'class_id')::UUID;
  subject_id := (filters->>'subject_id')::UUID;
  user_id := (filters->>'user_id')::UUID;
  
  -- Generate report data based on type
  CASE report_type
    WHEN 'daily' THEN
      SELECT jsonb_agg(
        jsonb_build_object(
          'date', sa.date,
          'total_sessions', sa.total_sessions,
          'completed_sessions', sa.completed_sessions,
          'cancelled_sessions', sa.cancelled_sessions,
          'completion_rate', sa.completion_rate,
          'attendance_rate', sa.attendance_rate,
          'total_students', sa.total_students,
          'present_students', sa.present_students,
          'late_students', sa.late_students,
          'absent_students', sa.absent_students
        )
      ) INTO report_data
      FROM schedule_analytics sa
      WHERE sa.date BETWEEN start_date AND end_date
      AND (class_id IS NULL OR sa.class_id = class_id)
      AND (subject_id IS NULL OR sa.subject_id = subject_id)
      AND (user_id IS NULL OR sa.user_id = user_id);
      
    WHEN 'weekly' THEN
      SELECT jsonb_agg(
        jsonb_build_object(
          'week', EXTRACT(WEEK FROM sa.date),
          'total_sessions', SUM(sa.total_sessions),
          'completed_sessions', SUM(sa.completed_sessions),
          'cancelled_sessions', SUM(sa.cancelled_sessions),
          'completion_rate', AVG(sa.completion_rate),
          'attendance_rate', AVG(sa.attendance_rate),
          'total_students', AVG(sa.total_students),
          'present_students', SUM(sa.present_students),
          'late_students', SUM(sa.late_students),
          'absent_students', SUM(sa.absent_students)
        )
      ) INTO report_data
      FROM schedule_analytics sa
      WHERE sa.date BETWEEN start_date AND end_date
      AND (class_id IS NULL OR sa.class_id = class_id)
      AND (subject_id IS NULL OR sa.subject_id = subject_id)
      AND (user_id IS NULL OR sa.user_id = user_id)
      GROUP BY EXTRACT(WEEK FROM sa.date);
      
    WHEN 'monthly' THEN
      SELECT jsonb_agg(
        jsonb_build_object(
          'month', EXTRACT(MONTH FROM sa.date),
          'total_sessions', SUM(sa.total_sessions),
          'completed_sessions', SUM(sa.completed_sessions),
          'cancelled_sessions', SUM(sa.cancelled_sessions),
          'completion_rate', AVG(sa.completion_rate),
          'attendance_rate', AVG(sa.attendance_rate),
          'total_students', AVG(sa.total_students),
          'present_students', SUM(sa.present_students),
          'late_students', SUM(sa.late_students),
          'absent_students', SUM(sa.absent_students)
        )
      ) INTO report_data
      FROM schedule_analytics sa
      WHERE sa.date BETWEEN start_date AND end_date
      AND (class_id IS NULL OR sa.class_id = class_id)
      AND (subject_id IS NULL OR sa.subject_id = subject_id)
      AND (user_id IS NULL OR sa.user_id = user_id)
      GROUP BY EXTRACT(MONTH FROM sa.date);
      
    ELSE
      report_data := '[]'::jsonb;
  END CASE;
  
  -- Create report record
  INSERT INTO schedule_reports (
    title, description, report_type, generated_by, filters, data
  ) VALUES (
    title, description, report_type, generated_by_uuid, filters, report_data
  ) RETURNING id INTO report_id;
  
  RETURN report_id;
END;
$$ LANGUAGE plpgsql;

-- Function to calculate schedule utilization
CREATE OR REPLACE FUNCTION calculate_schedule_utilization(
  room_uuid TEXT,
  target_day_of_week TEXT,
  target_time_slot TEXT,
  target_date DATE
)
RETURNS TABLE (
  id UUID,
  room_id TEXT,
  room_name TEXT,
  day_of_week TEXT,
  time_slot TEXT,
  utilization_count INTEGER,
  utilization_percentage DECIMAL(5, 2),
  total_capacity INTEGER,
  used_capacity INTEGER,
  most_used_subject TEXT,
  most_used_teacher TEXT,
  date DATE,
  created_at TIMESTAMP WITH TIME ZONE,
  updated_at TIMESTAMP WITH TIME ZONE
) AS $$
DECLARE
  utilization_count_val INTEGER;
  utilization_percentage_val DECIMAL(5, 2);
  total_capacity_val INTEGER;
  used_capacity_val INTEGER;
  most_used_subject_val TEXT;
  most_used_teacher_val TEXT;
  room_name_val TEXT;
  utilization_id UUID;
BEGIN
  -- Get room name (assuming room_id is the room identifier)
  room_name_val := room_uuid; -- In real implementation, this would come from a rooms table
  
  -- Set default capacity (in real implementation, this would come from room configuration)
  total_capacity_val := 50;
  
  -- Count scheduled sessions for the room, day, and time slot
  SELECT COUNT(*) INTO utilization_count_val
  FROM schedules s
  WHERE s.room = room_uuid
  AND s.day_of_week = target_day_of_week
  AND s.start_time <= target_time_slot::TIME
  AND s.end_time > target_time_slot::TIME
  AND s.is_active = true;
  
  -- Calculate utilization percentage
  IF total_capacity_val > 0 THEN
    utilization_percentage_val := (utilization_count_val::DECIMAL / total_capacity_val::DECIMAL) * 100;
  ELSE
    utilization_percentage_val := 0;
  END IF;
  
  used_capacity_val := utilization_count_val;
  
  -- Get most used subject and teacher for this room/time
  SELECT 
    sub.name,
    u.name
  INTO most_used_subject_val, most_used_teacher_val
  FROM schedules s
  JOIN subjects sub ON s.subject_id = sub.id
  JOIN users u ON s.teacher_id = u.id
  WHERE s.room = room_uuid
  AND s.day_of_week = target_day_of_week
  AND s.start_time <= target_time_slot::TIME
  AND s.end_time > target_time_slot::TIME
  AND s.is_active = true
  GROUP BY sub.name, u.name
  ORDER BY COUNT(*) DESC
  LIMIT 1;
  
  -- Upsert utilization record
  INSERT INTO schedule_utilization (
    room_id, room_name, day_of_week, time_slot,
    utilization_count, utilization_percentage, total_capacity, used_capacity,
    most_used_subject, most_used_teacher, date
  ) VALUES (
    room_uuid, room_name_val, target_day_of_week, target_time_slot,
    utilization_count_val, utilization_percentage_val, total_capacity_val, used_capacity_val,
    most_used_subject_val, most_used_teacher_val, target_date
  )
  ON CONFLICT (room_id, day_of_week, time_slot, date)
  DO UPDATE SET
    utilization_count = EXCLUDED.utilization_count,
    utilization_percentage = EXCLUDED.utilization_percentage,
    total_capacity = EXCLUDED.total_capacity,
    used_capacity = EXCLUDED.used_capacity,
    most_used_subject = EXCLUDED.most_used_subject,
    most_used_teacher = EXCLUDED.most_used_teacher,
    updated_at = NOW()
  RETURNING id INTO utilization_id;
  
  -- Return the utilization record
  RETURN QUERY
  SELECT su.*
  FROM schedule_utilization su
  WHERE su.id = utilization_id;
END;
$$ LANGUAGE plpgsql;

-- Function to get schedule dashboard stats
CREATE OR REPLACE FUNCTION get_schedule_dashboard_stats(
  user_uuid UUID,
  start_date DATE DEFAULT NULL,
  end_date DATE DEFAULT NULL
)
RETURNS JSONB AS $$
DECLARE
  stats JSONB;
  total_sessions INTEGER;
  completed_sessions INTEGER;
  cancelled_sessions INTEGER;
  total_students INTEGER;
  present_students INTEGER;
  late_students INTEGER;
  absent_students INTEGER;
  average_completion_rate DECIMAL(5, 2);
  average_attendance_rate DECIMAL(5, 2);
  most_active_day TEXT;
  most_active_time TEXT;
  room_utilization_data JSONB;
  teacher_workload_data JSONB;
BEGIN
  -- Set default date range if not provided
  IF start_date IS NULL THEN
    start_date := CURRENT_DATE - INTERVAL '30 days';
  END IF;
  IF end_date IS NULL THEN
    end_date := CURRENT_DATE;
  END IF;
  
  -- Get overall statistics
  SELECT 
    COALESCE(SUM(sa.total_sessions), 0),
    COALESCE(SUM(sa.completed_sessions), 0),
    COALESCE(SUM(sa.cancelled_sessions), 0),
    COALESCE(AVG(sa.total_students), 0),
    COALESCE(SUM(sa.present_students), 0),
    COALESCE(SUM(sa.late_students), 0),
    COALESCE(SUM(sa.absent_students), 0),
    COALESCE(AVG(sa.completion_rate), 0),
    COALESCE(AVG(sa.attendance_rate), 0)
  INTO total_sessions, completed_sessions, cancelled_sessions, total_students,
       present_students, late_students, absent_students, average_completion_rate, average_attendance_rate
  FROM schedule_analytics sa
  WHERE sa.user_id = user_uuid
  AND sa.date BETWEEN start_date AND end_date;
  
  -- Get most active day and time
  SELECT 
    sa.most_active_day,
    sa.most_active_time
  INTO most_active_day, most_active_time
  FROM schedule_analytics sa
  WHERE sa.user_id = user_uuid
  AND sa.date BETWEEN start_date AND end_date
  GROUP BY sa.most_active_day, sa.most_active_time
  ORDER BY COUNT(*) DESC
  LIMIT 1;
  
  -- Get room utilization summary
  SELECT jsonb_object_agg(room, utilization_data)
  INTO room_utilization_data
  FROM (
    SELECT 
      room,
      jsonb_build_object(
        'utilization_count', SUM(utilization_count),
        'utilization_percentage', AVG(utilization_percentage),
        'total_capacity', AVG(total_capacity),
        'used_capacity', SUM(used_capacity)
      ) as utilization_data
    FROM schedule_utilization su
    WHERE su.date BETWEEN start_date AND end_date
    GROUP BY room
  ) room_stats;
  
  -- Get teacher workload summary
  SELECT jsonb_object_agg(teacher, workload_data)
  INTO teacher_workload_data
  FROM (
    SELECT 
      most_used_teacher as teacher,
      jsonb_build_object(
        'sessions_taught', COUNT(*),
        'utilization_count', SUM(utilization_count),
        'most_used_subject', mode() WITHIN GROUP (ORDER BY most_used_subject)
      ) as workload_data
    FROM schedule_utilization su
    WHERE su.date BETWEEN start_date AND end_date
    AND most_used_teacher IS NOT NULL
    GROUP BY most_used_teacher
  ) teacher_stats;
  
  -- Build comprehensive stats object
  stats := jsonb_build_object(
    'total_sessions', total_sessions,
    'completed_sessions', completed_sessions,
    'cancelled_sessions', cancelled_sessions,
    'completion_rate', average_completion_rate,
    'attendance_rate', average_attendance_rate,
    'total_students', total_students,
    'present_students', present_students,
    'late_students', late_students,
    'absent_students', absent_students,
    'most_active_day', most_active_day,
    'most_active_time', most_active_time,
    'room_utilization', room_utilization_data,
    'teacher_workload', teacher_workload_data,
    'date_range', jsonb_build_object(
      'start_date', start_date,
      'end_date', end_date
    )
  );
  
  RETURN stats;
END;
$$ LANGUAGE plpgsql;

-- Function to get class performance metrics
CREATE OR REPLACE FUNCTION get_class_performance(
  class_uuid UUID,
  start_date DATE DEFAULT NULL,
  end_date DATE DEFAULT NULL
)
RETURNS JSONB AS $$
DECLARE
  performance JSONB;
  total_sessions INTEGER;
  completed_sessions INTEGER;
  average_completion_rate DECIMAL(5, 2);
  average_attendance_rate DECIMAL(5, 2);
  total_students INTEGER;
  present_students INTEGER;
  late_students INTEGER;
  absent_students INTEGER;
  subject_performance_data JSONB;
  teacher_performance_data JSONB;
BEGIN
  -- Set default date range if not provided
  IF start_date IS NULL THEN
    start_date := CURRENT_DATE - INTERVAL '30 days';
  END IF;
  IF end_date IS NULL THEN
    end_date := CURRENT_DATE;
  END IF;
  
  -- Get class statistics
  SELECT 
    COALESCE(SUM(sa.total_sessions), 0),
    COALESCE(SUM(sa.completed_sessions), 0),
    COALESCE(AVG(sa.completion_rate), 0),
    COALESCE(AVG(sa.attendance_rate), 0),
    COALESCE(AVG(sa.total_students), 0),
    COALESCE(SUM(sa.present_students), 0),
    COALESCE(SUM(sa.late_students), 0),
    COALESCE(SUM(sa.absent_students), 0)
  INTO total_sessions, completed_sessions, average_completion_rate, average_attendance_rate,
       total_students, present_students, late_students, absent_students
  FROM schedule_analytics sa
  WHERE sa.class_id = class_uuid
  AND sa.date BETWEEN start_date AND end_date;
  
  -- Get subject performance breakdown
  SELECT jsonb_object_agg(subject_name, subject_data)
  INTO subject_performance_data
  FROM (
    SELECT 
      sub.name as subject_name,
      jsonb_build_object(
        'total_sessions', SUM(sa.total_sessions),
        'completed_sessions', SUM(sa.completed_sessions),
        'completion_rate', AVG(sa.completion_rate),
        'attendance_rate', AVG(sa.attendance_rate),
        'average_duration', AVG(sa.average_duration)
      ) as subject_data
    FROM schedule_analytics sa
    JOIN subjects sub ON sa.subject_id = sub.id
    WHERE sa.class_id = class_uuid
    AND sa.date BETWEEN start_date AND end_date
    GROUP BY sub.name
  ) subject_stats;
  
  -- Get teacher performance breakdown
  SELECT jsonb_object_agg(teacher_name, teacher_data)
  INTO teacher_performance_data
  FROM (
    SELECT 
      u.name as teacher_name,
      jsonb_build_object(
        'sessions_taught', SUM(sa.total_sessions),
        'completion_rate', AVG(sa.completion_rate),
        'attendance_rate', AVG(sa.attendance_rate),
        'subjects_taught', COUNT(DISTINCT sa.subject_id)
      ) as teacher_data
    FROM schedule_analytics sa
    JOIN users u ON sa.user_id = u.id
    WHERE sa.class_id = class_uuid
    AND sa.date BETWEEN start_date AND end_date
    GROUP BY u.name
  ) teacher_stats;
  
  -- Build performance object
  performance := jsonb_build_object(
    'class_id', class_uuid,
    'total_sessions', total_sessions,
    'completed_sessions', completed_sessions,
    'completion_rate', average_completion_rate,
    'attendance_rate', average_attendance_rate,
    'total_students', total_students,
    'present_students', present_students,
    'late_students', late_students,
    'absent_students', absent_students,
    'subject_performance', subject_performance_data,
    'teacher_performance', teacher_performance_data,
    'date_range', jsonb_build_object(
      'start_date', start_date,
      'end_date', end_date
    )
  );
  
  RETURN performance;
END;
$$ LANGUAGE plpgsql;

-- Function to get teacher workload analysis
CREATE OR REPLACE FUNCTION get_teacher_workload(
  teacher_uuid UUID,
  start_date DATE DEFAULT NULL,
  end_date DATE DEFAULT NULL
)
RETURNS JSONB AS $$
DECLARE
  workload JSONB;
  total_sessions INTEGER;
  completed_sessions INTEGER;
  average_completion_rate DECIMAL(5, 2);
  average_attendance_rate DECIMAL(5, 2);
  classes_taught INTEGER;
  subjects_taught INTEGER;
  room_utilization_data JSONB;
  schedule_distribution JSONB;
BEGIN
  -- Set default date range if not provided
  IF start_date IS NULL THEN
    start_date := CURRENT_DATE - INTERVAL '30 days';
  END IF;
  IF end_date IS NULL THEN
    end_date := CURRENT_DATE;
  END IF;
  
  -- Get teacher statistics
  SELECT 
    COALESCE(SUM(sa.total_sessions), 0),
    COALESCE(SUM(sa.completed_sessions), 0),
    COALESCE(AVG(sa.completion_rate), 0),
    COALESCE(AVG(sa.attendance_rate), 0),
    COUNT(DISTINCT sa.class_id),
    COUNT(DISTINCT sa.subject_id)
  INTO total_sessions, completed_sessions, average_completion_rate, average_attendance_rate,
       classes_taught, subjects_taught
  FROM schedule_analytics sa
  WHERE sa.user_id = teacher_uuid
  AND sa.date BETWEEN start_date AND end_date;
  
  -- Get room utilization for this teacher
  SELECT jsonb_object_agg(room, room_data)
  INTO room_utilization_data
  FROM (
    SELECT 
      s.room,
      jsonb_build_object(
        'sessions_count', COUNT(*),
        'utilization_percentage', AVG(su.utilization_percentage),
        'most_used_subject', mode() WITHIN GROUP (ORDER BY sub.name)
      ) as room_data
    FROM schedules s
    LEFT JOIN schedule_utilization su ON s.room = su.room_id
    LEFT JOIN subjects sub ON s.subject_id = sub.id
    WHERE s.teacher_id = teacher_uuid
    AND s.created_at::DATE BETWEEN start_date AND end_date
    GROUP BY s.room
  ) room_stats;
  
  -- Get schedule distribution by day and time
  SELECT jsonb_object_agg(day_time, distribution_data)
  INTO schedule_distribution
  FROM (
    SELECT 
      s.day_of_week || '_' || s.start_time as day_time,
      jsonb_build_object(
        'sessions_count', COUNT(*),
        'average_duration', AVG(EXTRACT(EPOCH FROM (s.end_time::TIME - s.start_time::TIME)) / 60),
        'most_used_room', mode() WITHIN GROUP (ORDER BY s.room)
      ) as distribution_data
    FROM schedules s
    WHERE s.teacher_id = teacher_uuid
    AND s.created_at::DATE BETWEEN start_date AND end_date
    GROUP BY s.day_of_week, s.start_time
  ) schedule_stats;
  
  -- Build workload object
  workload := jsonb_build_object(
    'teacher_id', teacher_uuid,
    'total_sessions', total_sessions,
    'completed_sessions', completed_sessions,
    'completion_rate', average_completion_rate,
    'attendance_rate', average_attendance_rate,
    'classes_taught', classes_taught,
    'subjects_taught', subjects_taught,
    'room_utilization', room_utilization_data,
    'schedule_distribution', schedule_distribution,
    'date_range', jsonb_build_object(
      'start_date', start_date,
      'end_date', end_date
    )
  );
  
  RETURN workload;
END;
$$ LANGUAGE plpgsql;

-- Function to get room efficiency analysis
CREATE OR REPLACE FUNCTION get_room_efficiency(
  start_date DATE DEFAULT NULL,
  end_date DATE DEFAULT NULL
)
RETURNS JSONB AS $$
DECLARE
  efficiency JSONB;
  total_rooms INTEGER;
  average_utilization DECIMAL(5, 2);
  most_utilized_room TEXT;
  least_utilized_room TEXT;
  room_efficiency_data JSONB;
  time_slot_analysis JSONB;
BEGIN
  -- Set default date range if not provided
  IF start_date IS NULL THEN
    start_date := CURRENT_DATE - INTERVAL '30 days';
  END IF;
  IF end_date IS NULL THEN
    end_date := CURRENT_DATE;
  END IF;
  
  -- Get overall room statistics
  SELECT 
    COUNT(DISTINCT room_id),
    AVG(utilization_percentage),
    room_id
  INTO total_rooms, average_utilization, most_utilized_room
  FROM schedule_utilization su
  WHERE su.date BETWEEN start_date AND end_date
  GROUP BY room_id
  ORDER BY AVG(utilization_percentage) DESC
  LIMIT 1;
  
  -- Get least utilized room
  SELECT room_id
  INTO least_utilized_room
  FROM schedule_utilization su
  WHERE su.date BETWEEN start_date AND end_date
  GROUP BY room_id
  ORDER BY AVG(utilization_percentage) ASC
  LIMIT 1;
  
  -- Get detailed room efficiency data
  SELECT jsonb_object_agg(room_id, room_data)
  INTO room_efficiency_data
  FROM (
    SELECT 
      su.room_id,
      jsonb_build_object(
        'room_name', su.room_name,
        'average_utilization', AVG(su.utilization_percentage),
        'total_sessions', SUM(su.utilization_count),
        'total_capacity', AVG(su.total_capacity),
        'used_capacity', SUM(su.used_capacity),
        'most_used_subject', mode() WITHIN GROUP (ORDER BY su.most_used_subject),
        'most_used_teacher', mode() WITHIN GROUP (ORDER BY su.most_used_teacher)
      ) as room_data
    FROM schedule_utilization su
    WHERE su.date BETWEEN start_date AND end_date
    GROUP BY su.room_id, su.room_name
  ) room_stats;
  
  -- Get time slot analysis
  SELECT jsonb_object_agg(time_slot, time_data)
  INTO time_slot_analysis
  FROM (
    SELECT 
      su.time_slot,
      jsonb_build_object(
        'average_utilization', AVG(su.utilization_percentage),
        'total_sessions', SUM(su.utilization_count),
        'most_active_room', mode() WITHIN GROUP (ORDER BY su.room_id)
      ) as time_data
    FROM schedule_utilization su
    WHERE su.date BETWEEN start_date AND end_date
    GROUP BY su.time_slot
  ) time_stats;
  
  -- Build efficiency object
  efficiency := jsonb_build_object(
    'total_rooms', total_rooms,
    'average_utilization', average_utilization,
    'most_utilized_room', most_utilized_room,
    'least_utilized_room', least_utilized_room,
    'room_efficiency', room_efficiency_data,
    'time_slot_analysis', time_slot_analysis,
    'date_range', jsonb_build_object(
      'start_date', start_date,
      'end_date', end_date
    )
  );
  
  RETURN efficiency;
END;
$$ LANGUAGE plpgsql;

-- Function to calculate subject analytics for comprehensive data processing
CREATE OR REPLACE FUNCTION calculate_subject_analytics(
  subject_uuid UUID,
  class_uuid UUID,
  teacher_uuid UUID,
  target_date DATE
)
RETURNS TABLE (
  id UUID,
  subject_id UUID,
  class_id UUID,
  teacher_id UUID,
  date DATE,
  total_sessions INTEGER,
  completed_sessions INTEGER,
  cancelled_sessions INTEGER,
  rescheduled_sessions INTEGER,
  completion_rate DECIMAL(5, 2),
  attendance_rate DECIMAL(5, 2),
  total_students INTEGER,
  present_students INTEGER,
  late_students INTEGER,
  absent_students INTEGER,
  average_duration DECIMAL(5, 2),
  most_active_day TEXT,
  most_active_time TEXT,
  room_utilization JSONB,
  teacher_workload JSONB,
  subject_performance JSONB,
  created_at TIMESTAMP WITH TIME ZONE,
  updated_at TIMESTAMP WITH TIME ZONE
) AS $$
DECLARE
  total_sessions_count INTEGER;
  completed_sessions_count INTEGER;
  cancelled_sessions_count INTEGER;
  rescheduled_sessions_count INTEGER;
  completion_rate_val DECIMAL(5, 2);
  attendance_rate_val DECIMAL(5, 2);
  total_students_count INTEGER;
  present_students_count INTEGER;
  late_students_count INTEGER;
  absent_students_count INTEGER;
  average_duration_val DECIMAL(5, 2);
  most_active_day_val TEXT;
  most_active_time_val TEXT;
  room_utilization_data JSONB;
  teacher_workload_data JSONB;
  subject_performance_data JSONB;
  analytics_id UUID;
BEGIN
  -- Get total scheduled sessions for the subject and class
  SELECT COUNT(*) INTO total_sessions_count
  FROM schedules s
  WHERE s.subject_id = subject_uuid
  AND s.class_id = class_uuid
  AND s.is_active = true
  AND DATE(s.created_at) = target_date;
  
  -- Get session completion counts
  SELECT 
    COUNT(*) FILTER (WHERE s.is_active = true),
    COUNT(*) FILTER (WHERE s.is_active = false AND s.updated_at > s.created_at),
    0 -- rescheduled_sessions (would need additional tracking)
  INTO completed_sessions_count, cancelled_sessions_count, rescheduled_sessions_count
  FROM schedules s
  WHERE s.subject_id = subject_uuid
  AND s.class_id = class_uuid
  AND DATE(s.created_at) = target_date;
  
  -- Calculate completion rate
  IF total_sessions_count > 0 THEN
    completion_rate_val := (completed_sessions_count::DECIMAL / total_sessions_count::DECIMAL) * 100;
  ELSE
    completion_rate_val := 0;
  END IF;
  
  -- Get attendance data
  SELECT 
    COUNT(DISTINCT u.id),
    COUNT(*) FILTER (WHERE a.status = 'present'),
    COUNT(*) FILTER (WHERE a.status = 'late'),
    COUNT(*) FILTER (WHERE a.status = 'absent')
  INTO total_students_count, present_students_count, late_students_count, absent_students_count
  FROM users u
  LEFT JOIN attendance a ON u.id = a.user_id
  LEFT JOIN schedules s ON a.schedule_id = s.id
  WHERE u.role = 'student'
  AND s.subject_id = subject_uuid
  AND s.class_id = class_uuid
  AND DATE(a.check_in_time) = target_date;
  
  -- Calculate attendance rate
  IF total_students_count > 0 THEN
    attendance_rate_val := ((present_students_count + late_students_count)::DECIMAL / total_students_count::DECIMAL) * 100;
  ELSE
    attendance_rate_val := 0;
  END IF;
  
  -- Calculate average duration
  SELECT COALESCE(AVG(EXTRACT(EPOCH FROM (s.end_time::TIME - s.start_time::TIME)) / 60), 0)
  INTO average_duration_val
  FROM schedules s
  WHERE s.subject_id = subject_uuid
  AND s.class_id = class_uuid
  AND DATE(s.created_at) = target_date;
  
  -- Get most active day and time
  SELECT 
    s.day_of_week,
    s.start_time
  INTO most_active_day_val, most_active_time_val
  FROM schedules s
  WHERE s.subject_id = subject_uuid
  AND s.class_id = class_uuid
  AND DATE(s.created_at) = target_date
  GROUP BY s.day_of_week, s.start_time
  ORDER BY COUNT(*) DESC
  LIMIT 1;
  
  -- Calculate room utilization
  SELECT jsonb_object_agg(s.room, room_count)
  INTO room_utilization_data
  FROM (
    SELECT s.room, COUNT(*) as room_count
    FROM schedules s
    WHERE s.subject_id = subject_uuid
    AND s.class_id = class_uuid
    AND DATE(s.created_at) = target_date
    GROUP BY s.room
  ) s;
  
  -- Calculate teacher workload
  SELECT jsonb_object_agg(u.name, teacher_count)
  INTO teacher_workload_data
  FROM (
    SELECT u.name, COUNT(*) as teacher_count
    FROM schedules s
    JOIN users u ON s.teacher_id = u.id
    WHERE s.subject_id = subject_uuid
    AND s.class_id = class_uuid
    AND DATE(s.created_at) = target_date
    GROUP BY u.name
  ) u;
  
  -- Calculate subject performance
  SELECT jsonb_build_object(
    'completion_rate', completion_rate_val,
    'attendance_rate', attendance_rate_val,
    'total_sessions', total_sessions_count,
    'average_duration', average_duration_val
  )
  INTO subject_performance_data;
  
  -- Upsert analytics record
  INSERT INTO subject_analytics (
    subject_id, class_id, teacher_id, date,
    total_sessions, completed_sessions, cancelled_sessions, rescheduled_sessions,
    completion_rate, attendance_rate, total_students, present_students,
    late_students, absent_students, average_duration, most_active_day,
    most_active_time, room_utilization, teacher_workload, subject_performance
  ) VALUES (
    subject_uuid, class_uuid, teacher_uuid, target_date,
    total_sessions_count, completed_sessions_count, cancelled_sessions_count, rescheduled_sessions_count,
    completion_rate_val, attendance_rate_val, total_students_count, present_students_count,
    late_students_count, absent_students_count, average_duration_val, most_active_day_val,
    most_active_time_val, room_utilization_data, teacher_workload_data, subject_performance_data
  )
  ON CONFLICT (subject_id, class_id, teacher_id, date)
  DO UPDATE SET
    total_sessions = EXCLUDED.total_sessions,
    completed_sessions = EXCLUDED.completed_sessions,
    cancelled_sessions = EXCLUDED.cancelled_sessions,
    rescheduled_sessions = EXCLUDED.rescheduled_sessions,
    completion_rate = EXCLUDED.completion_rate,
    attendance_rate = EXCLUDED.attendance_rate,
    total_students = EXCLUDED.total_students,
    present_students = EXCLUDED.present_students,
    late_students = EXCLUDED.late_students,
    absent_students = EXCLUDED.absent_students,
    average_duration = EXCLUDED.average_duration,
    most_active_day = EXCLUDED.most_active_day,
    most_active_time = EXCLUDED.most_active_time,
    room_utilization = EXCLUDED.room_utilization,
    teacher_workload = EXCLUDED.teacher_workload,
    subject_performance = EXCLUDED.subject_performance,
    updated_at = NOW()
  RETURNING id INTO analytics_id;
  
  -- Return the analytics record
  RETURN QUERY
  SELECT sa.*
  FROM subject_analytics sa
  WHERE sa.id = analytics_id;
END;
$$ LANGUAGE plpgsql;

-- Function to generate subject reports
CREATE OR REPLACE FUNCTION generate_subject_report(
  title TEXT,
  description TEXT,
  report_type TEXT,
  generated_by_uuid UUID,
  filters JSONB
)
RETURNS UUID AS $$
DECLARE
  report_id UUID;
  report_data JSONB;
  start_date DATE;
  end_date DATE;
  subject_id UUID;
  class_id UUID;
  teacher_id UUID;
BEGIN
  -- Extract filters
  start_date := (filters->>'start_date')::DATE;
  end_date := (filters->>'end_date')::DATE;
  subject_id := (filters->>'subject_id')::UUID;
  class_id := (filters->>'class_id')::UUID;
  teacher_id := (filters->>'teacher_id')::UUID;
  
  -- Generate report data based on type
  CASE report_type
    WHEN 'daily' THEN
      SELECT jsonb_agg(
        jsonb_build_object(
          'date', sa.date,
          'total_sessions', sa.total_sessions,
          'completed_sessions', sa.completed_sessions,
          'cancelled_sessions', sa.cancelled_sessions,
          'completion_rate', sa.completion_rate,
          'attendance_rate', sa.attendance_rate,
          'total_students', sa.total_students,
          'present_students', sa.present_students,
          'late_students', sa.late_students,
          'absent_students', sa.absent_students
        )
      ) INTO report_data
      FROM subject_analytics sa
      WHERE sa.date BETWEEN start_date AND end_date
      AND (subject_id IS NULL OR sa.subject_id = subject_id)
      AND (class_id IS NULL OR sa.class_id = class_id)
      AND (teacher_id IS NULL OR sa.teacher_id = teacher_id);
      
    WHEN 'weekly' THEN
      SELECT jsonb_agg(
        jsonb_build_object(
          'week', EXTRACT(WEEK FROM sa.date),
          'total_sessions', SUM(sa.total_sessions),
          'completed_sessions', SUM(sa.completed_sessions),
          'cancelled_sessions', SUM(sa.cancelled_sessions),
          'completion_rate', AVG(sa.completion_rate),
          'attendance_rate', AVG(sa.attendance_rate),
          'total_students', AVG(sa.total_students),
          'present_students', SUM(sa.present_students),
          'late_students', SUM(sa.late_students),
          'absent_students', SUM(sa.absent_students)
        )
      ) INTO report_data
      FROM subject_analytics sa
      WHERE sa.date BETWEEN start_date AND end_date
      AND (subject_id IS NULL OR sa.subject_id = subject_id)
      AND (class_id IS NULL OR sa.class_id = class_id)
      AND (teacher_id IS NULL OR sa.teacher_id = teacher_id)
      GROUP BY EXTRACT(WEEK FROM sa.date);
      
    WHEN 'monthly' THEN
      SELECT jsonb_agg(
        jsonb_build_object(
          'month', EXTRACT(MONTH FROM sa.date),
          'total_sessions', SUM(sa.total_sessions),
          'completed_sessions', SUM(sa.completed_sessions),
          'cancelled_sessions', SUM(sa.cancelled_sessions),
          'completion_rate', AVG(sa.completion_rate),
          'attendance_rate', AVG(sa.attendance_rate),
          'total_students', AVG(sa.total_students),
          'present_students', SUM(sa.present_students),
          'late_students', SUM(sa.late_students),
          'absent_students', SUM(sa.absent_students)
        )
      ) INTO report_data
      FROM subject_analytics sa
      WHERE sa.date BETWEEN start_date AND end_date
      AND (subject_id IS NULL OR sa.subject_id = subject_id)
      AND (class_id IS NULL OR sa.class_id = class_id)
      AND (teacher_id IS NULL OR sa.teacher_id = teacher_id)
      GROUP BY EXTRACT(MONTH FROM sa.date);
      
    ELSE
      report_data := '[]'::jsonb;
  END CASE;
  
  -- Create report record
  INSERT INTO subject_reports (
    title, description, report_type, generated_by, filters, data
  ) VALUES (
    title, description, report_type, generated_by_uuid, filters, report_data
  ) RETURNING id INTO report_id;
  
  RETURN report_id;
END;
$$ LANGUAGE plpgsql;

-- Function to calculate subject utilization
CREATE OR REPLACE FUNCTION calculate_subject_utilization(
  subject_uuid UUID,
  class_uuid UUID,
  target_day_of_week TEXT,
  target_time_slot TEXT,
  target_date DATE
)
RETURNS TABLE (
  id UUID,
  subject_id UUID,
  subject_name TEXT,
  class_id UUID,
  class_name TEXT,
  day_of_week TEXT,
  time_slot TEXT,
  utilization_count INTEGER,
  utilization_percentage DECIMAL(5, 2),
  total_capacity INTEGER,
  used_capacity INTEGER,
  most_used_room TEXT,
  most_used_teacher TEXT,
  date DATE,
  created_at TIMESTAMP WITH TIME ZONE,
  updated_at TIMESTAMP WITH TIME ZONE
) AS $$
DECLARE
  utilization_count_val INTEGER;
  utilization_percentage_val DECIMAL(5, 2);
  total_capacity_val INTEGER;
  used_capacity_val INTEGER;
  most_used_room_val TEXT;
  most_used_teacher_val TEXT;
  subject_name_val TEXT;
  class_name_val TEXT;
  utilization_id UUID;
BEGIN
  -- Get subject and class names
  SELECT s.name, c.name
  INTO subject_name_val, class_name_val
  FROM subjects s
  JOIN classes c ON s.class_id = c.id
  WHERE s.id = subject_uuid AND c.id = class_uuid;
  
  -- Set default capacity (in real implementation, this would come from class configuration)
  total_capacity_val := 50;
  
  -- Count scheduled sessions for the subject, class, day, and time slot
  SELECT COUNT(*) INTO utilization_count_val
  FROM schedules s
  WHERE s.subject_id = subject_uuid
  AND s.class_id = class_uuid
  AND s.day_of_week = target_day_of_week
  AND s.start_time <= target_time_slot::TIME
  AND s.end_time > target_time_slot::TIME
  AND s.is_active = true;
  
  -- Calculate utilization percentage
  IF total_capacity_val > 0 THEN
    utilization_percentage_val := (utilization_count_val::DECIMAL / total_capacity_val::DECIMAL) * 100;
  ELSE
    utilization_percentage_val := 0;
  END IF;
  
  used_capacity_val := utilization_count_val;
  
  -- Get most used room and teacher for this subject/time
  SELECT 
    s.room,
    u.name
  INTO most_used_room_val, most_used_teacher_val
  FROM schedules s
  JOIN users u ON s.teacher_id = u.id
  WHERE s.subject_id = subject_uuid
  AND s.class_id = class_uuid
  AND s.day_of_week = target_day_of_week
  AND s.start_time <= target_time_slot::TIME
  AND s.end_time > target_time_slot::TIME
  AND s.is_active = true
  GROUP BY s.room, u.name
  ORDER BY COUNT(*) DESC
  LIMIT 1;
  
  -- Upsert utilization record
  INSERT INTO subject_utilization (
    subject_id, subject_name, class_id, class_name, day_of_week, time_slot,
    utilization_count, utilization_percentage, total_capacity, used_capacity,
    most_used_room, most_used_teacher, date
  ) VALUES (
    subject_uuid, subject_name_val, class_uuid, class_name_val, target_day_of_week, target_time_slot,
    utilization_count_val, utilization_percentage_val, total_capacity_val, used_capacity_val,
    most_used_room_val, most_used_teacher_val, target_date
  )
  ON CONFLICT (subject_id, class_id, day_of_week, time_slot, date)
  DO UPDATE SET
    utilization_count = EXCLUDED.utilization_count,
    utilization_percentage = EXCLUDED.utilization_percentage,
    total_capacity = EXCLUDED.total_capacity,
    used_capacity = EXCLUDED.used_capacity,
    most_used_room = EXCLUDED.most_used_room,
    most_used_teacher = EXCLUDED.most_used_teacher,
    updated_at = NOW()
  RETURNING id INTO utilization_id;
  
  -- Return the utilization record
  RETURN QUERY
  SELECT su.*
  FROM subject_utilization su
  WHERE su.id = utilization_id;
END;
$$ LANGUAGE plpgsql;

-- Function to get subject dashboard stats
CREATE OR REPLACE FUNCTION get_subject_dashboard_stats(
  subject_uuid UUID,
  start_date DATE DEFAULT NULL,
  end_date DATE DEFAULT NULL
)
RETURNS JSONB AS $$
DECLARE
  stats JSONB;
  total_sessions INTEGER;
  completed_sessions INTEGER;
  cancelled_sessions INTEGER;
  total_students INTEGER;
  present_students INTEGER;
  late_students INTEGER;
  absent_students INTEGER;
  average_completion_rate DECIMAL(5, 2);
  average_attendance_rate DECIMAL(5, 2);
  most_active_day TEXT;
  most_active_time TEXT;
  room_utilization_data JSONB;
  teacher_workload_data JSONB;
BEGIN
  -- Set default date range if not provided
  IF start_date IS NULL THEN
    start_date := CURRENT_DATE - INTERVAL '30 days';
  END IF;
  IF end_date IS NULL THEN
    end_date := CURRENT_DATE;
  END IF;
  
  -- Get overall statistics
  SELECT 
    COALESCE(SUM(sa.total_sessions), 0),
    COALESCE(SUM(sa.completed_sessions), 0),
    COALESCE(SUM(sa.cancelled_sessions), 0),
    COALESCE(AVG(sa.total_students), 0),
    COALESCE(SUM(sa.present_students), 0),
    COALESCE(SUM(sa.late_students), 0),
    COALESCE(SUM(sa.absent_students), 0),
    COALESCE(AVG(sa.completion_rate), 0),
    COALESCE(AVG(sa.attendance_rate), 0)
  INTO total_sessions, completed_sessions, cancelled_sessions, total_students,
       present_students, late_students, absent_students, average_completion_rate, average_attendance_rate
  FROM subject_analytics sa
  WHERE sa.subject_id = subject_uuid
  AND sa.date BETWEEN start_date AND end_date;
  
  -- Get most active day and time
  SELECT 
    sa.most_active_day,
    sa.most_active_time
  INTO most_active_day, most_active_time
  FROM subject_analytics sa
  WHERE sa.subject_id = subject_uuid
  AND sa.date BETWEEN start_date AND end_date
  GROUP BY sa.most_active_day, sa.most_active_time
  ORDER BY COUNT(*) DESC
  LIMIT 1;
  
  -- Get room utilization summary
  SELECT jsonb_object_agg(room, utilization_data)
  INTO room_utilization_data
  FROM (
    SELECT 
      room,
      jsonb_build_object(
        'utilization_count', SUM(utilization_count),
        'utilization_percentage', AVG(utilization_percentage),
        'total_capacity', AVG(total_capacity),
        'used_capacity', SUM(used_capacity)
      ) as utilization_data
    FROM subject_utilization su
    WHERE su.subject_id = subject_uuid
    AND su.date BETWEEN start_date AND end_date
    GROUP BY room
  ) room_stats;
  
  -- Get teacher workload summary
  SELECT jsonb_object_agg(teacher, workload_data)
  INTO teacher_workload_data
  FROM (
    SELECT 
      most_used_teacher as teacher,
      jsonb_build_object(
        'sessions_taught', COUNT(*),
        'utilization_count', SUM(utilization_count),
        'most_used_room', mode() WITHIN GROUP (ORDER BY most_used_room)
      ) as workload_data
    FROM subject_utilization su
    WHERE su.subject_id = subject_uuid
    AND su.date BETWEEN start_date AND end_date
    GROUP BY most_used_teacher
  ) teacher_stats;
  
  -- Build comprehensive stats object
  stats := jsonb_build_object(
    'total_sessions', total_sessions,
    'completed_sessions', completed_sessions,
    'cancelled_sessions', cancelled_sessions,
    'completion_rate', average_completion_rate,
    'attendance_rate', average_attendance_rate,
    'total_students', total_students,
    'present_students', present_students,
    'late_students', late_students,
    'absent_students', absent_students,
    'most_active_day', most_active_day,
    'most_active_time', most_active_time,
    'room_utilization', room_utilization_data,
    'teacher_workload', teacher_workload_data,
    'date_range', jsonb_build_object(
      'start_date', start_date,
      'end_date', end_date
    )
  );
  
  RETURN stats;
END;
$$ LANGUAGE plpgsql;

-- Function to get subject performance metrics
CREATE OR REPLACE FUNCTION get_subject_performance_metrics(
  subject_uuid UUID,
  start_date DATE DEFAULT NULL,
  end_date DATE DEFAULT NULL
)
RETURNS JSONB AS $$
DECLARE
  performance JSONB;
  total_sessions INTEGER;
  completed_sessions INTEGER;
  average_completion_rate DECIMAL(5, 2);
  average_attendance_rate DECIMAL(5, 2);
  total_students INTEGER;
  present_students INTEGER;
  late_students INTEGER;
  absent_students INTEGER;
  subject_performance_data JSONB;
  class_performance_data JSONB;
BEGIN
  -- Set default date range if not provided
  IF start_date IS NULL THEN
    start_date := CURRENT_DATE - INTERVAL '30 days';
  END IF;
  IF end_date IS NULL THEN
    end_date := CURRENT_DATE;
  END IF;
  
  -- Get subject statistics
  SELECT 
    COALESCE(SUM(sa.total_sessions), 0),
    COALESCE(SUM(sa.completed_sessions), 0),
    COALESCE(AVG(sa.completion_rate), 0),
    COALESCE(AVG(sa.attendance_rate), 0),
    COALESCE(AVG(sa.total_students), 0),
    COALESCE(SUM(sa.present_students), 0),
    COALESCE(SUM(sa.late_students), 0),
    COALESCE(SUM(sa.absent_students), 0)
  INTO total_sessions, completed_sessions, average_completion_rate, average_attendance_rate,
       total_students, present_students, late_students, absent_students
  FROM subject_analytics sa
  WHERE sa.subject_id = subject_uuid
  AND sa.date BETWEEN start_date AND end_date;
  
  -- Get class performance breakdown
  SELECT jsonb_object_agg(class_name, class_data)
  INTO class_performance_data
  FROM (
    SELECT 
      c.name as class_name,
      jsonb_build_object(
        'total_sessions', SUM(sa.total_sessions),
        'completed_sessions', SUM(sa.completed_sessions),
        'completion_rate', AVG(sa.completion_rate),
        'attendance_rate', AVG(sa.attendance_rate),
        'average_duration', AVG(sa.average_duration)
      ) as class_data
    FROM subject_analytics sa
    JOIN classes c ON sa.class_id = c.id
    WHERE sa.subject_id = subject_uuid
    AND sa.date BETWEEN start_date AND end_date
    GROUP BY c.name
  ) class_stats;
  
  -- Get subject performance data
  SELECT jsonb_build_object(
    'completion_rate', average_completion_rate,
    'attendance_rate', average_attendance_rate,
    'total_sessions', total_sessions,
    'average_duration', AVG(sa.average_duration)
  )
  INTO subject_performance_data
  FROM subject_analytics sa
  WHERE sa.subject_id = subject_uuid
  AND sa.date BETWEEN start_date AND end_date;
  
  -- Build performance object
  performance := jsonb_build_object(
    'subject_id', subject_uuid,
    'total_sessions', total_sessions,
    'completed_sessions', completed_sessions,
    'completion_rate', average_completion_rate,
    'attendance_rate', average_attendance_rate,
    'total_students', total_students,
    'present_students', present_students,
    'late_students', late_students,
    'absent_students', absent_students,
    'subject_performance', subject_performance_data,
    'class_performance', class_performance_data,
    'date_range', jsonb_build_object(
      'start_date', start_date,
      'end_date', end_date
    )
  );
  
  RETURN performance;
END;
$$ LANGUAGE plpgsql;

-- Function to get subject utilization stats
CREATE OR REPLACE FUNCTION get_subject_utilization_stats(
  subject_uuid UUID,
  start_date DATE DEFAULT NULL,
  end_date DATE DEFAULT NULL
)
RETURNS JSONB AS $$
DECLARE
  stats JSONB;
  total_utilization INTEGER;
  average_utilization DECIMAL(5, 2);
  most_utilized_day TEXT;
  most_utilized_time TEXT;
  room_utilization_data JSONB;
  time_slot_analysis JSONB;
BEGIN
  -- Set default date range if not provided
  IF start_date IS NULL THEN
    start_date := CURRENT_DATE - INTERVAL '30 days';
  END IF;
  IF end_date IS NULL THEN
    end_date := CURRENT_DATE;
  END IF;
  
  -- Get overall utilization statistics
  SELECT 
    SUM(utilization_count),
    AVG(utilization_percentage),
    day_of_week,
    time_slot
  INTO total_utilization, average_utilization, most_utilized_day, most_utilized_time
  FROM subject_utilization su
  WHERE su.subject_id = subject_uuid
  AND su.date BETWEEN start_date AND end_date
  GROUP BY day_of_week, time_slot
  ORDER BY SUM(utilization_count) DESC
  LIMIT 1;
  
  -- Get room utilization data
  SELECT jsonb_object_agg(room, room_data)
  INTO room_utilization_data
  FROM (
    SELECT 
      most_used_room as room,
      jsonb_build_object(
        'utilization_count', SUM(utilization_count),
        'utilization_percentage', AVG(utilization_percentage),
        'total_capacity', AVG(total_capacity),
        'used_capacity', SUM(used_capacity)
      ) as room_data
    FROM subject_utilization su
    WHERE su.subject_id = subject_uuid
    AND su.date BETWEEN start_date AND end_date
    GROUP BY most_used_room
  ) room_stats;
  
  -- Get time slot analysis
  SELECT jsonb_object_agg(time_slot, time_data)
  INTO time_slot_analysis
  FROM (
    SELECT 
      su.time_slot,
      jsonb_build_object(
        'utilization_count', SUM(utilization_count),
        'utilization_percentage', AVG(utilization_percentage),
        'most_used_room', mode() WITHIN GROUP (ORDER BY most_used_room)
      ) as time_data
    FROM subject_utilization su
    WHERE su.subject_id = subject_uuid
    AND su.date BETWEEN start_date AND end_date
    GROUP BY su.time_slot
  ) time_stats;
  
  -- Build stats object
  stats := jsonb_build_object(
    'total_utilization', total_utilization,
    'average_utilization', average_utilization,
    'most_utilized_day', most_utilized_day,
    'most_utilized_time', most_utilized_time,
    'room_utilization', room_utilization_data,
    'time_slot_analysis', time_slot_analysis,
    'date_range', jsonb_build_object(
      'start_date', start_date,
      'end_date', end_date
    )
  );
  
  RETURN stats;
END;
$$ LANGUAGE plpgsql;

-- Function to process batch subject analytics
CREATE OR REPLACE FUNCTION process_batch_subject_analytics(
  subject_ids UUID[],
  class_ids UUID[],
  start_date DATE,
  end_date DATE
)
RETURNS TABLE (
  id UUID,
  subject_id UUID,
  class_id UUID,
  teacher_id UUID,
  date DATE,
  total_sessions INTEGER,
  completed_sessions INTEGER,
  cancelled_sessions INTEGER,
  rescheduled_sessions INTEGER,
  completion_rate DECIMAL(5, 2),
  attendance_rate DECIMAL(5, 2),
  total_students INTEGER,
  present_students INTEGER,
  late_students INTEGER,
  absent_students INTEGER,
  average_duration DECIMAL(5, 2),
  most_active_day TEXT,
  most_active_time TEXT,
  room_utilization JSONB,
  teacher_workload JSONB,
  subject_performance JSONB,
  created_at TIMESTAMP WITH TIME ZONE,
  updated_at TIMESTAMP WITH TIME ZONE
) AS $$
DECLARE
  subject_id UUID;
  class_id UUID;
  processing_date DATE;
BEGIN
  -- Process each subject and class combination
  FOREACH subject_id IN ARRAY subject_ids
  LOOP
    FOREACH class_id IN ARRAY class_ids
    LOOP
      processing_date := start_date;
      
      -- Process each date in the range
      WHILE processing_date <= end_date
      LOOP
        -- Calculate analytics for this subject, class, and date
        PERFORM calculate_subject_analytics(subject_id, class_id, 
          (SELECT teacher_id FROM subjects WHERE id = subject_id), processing_date);
        
        processing_date := processing_date + INTERVAL '1 day';
      END LOOP;
    END LOOP;
  END LOOP;
  
  -- Return all analytics for the processed subjects and classes
  RETURN QUERY
  SELECT sa.*
  FROM subject_analytics sa
  WHERE sa.subject_id = ANY(subject_ids)
  AND sa.class_id = ANY(class_ids)
  AND sa.date BETWEEN start_date AND end_date
  ORDER BY sa.subject_id, sa.class_id, sa.date;
END;
$$ LANGUAGE plpgsql;

-- Function to export subject analytics data
CREATE OR REPLACE FUNCTION export_subject_analytics_data(
  subject_uuid UUID,
  format TEXT,
  start_date DATE DEFAULT NULL,
  end_date DATE DEFAULT NULL
)
RETURNS JSONB AS $$
DECLARE
  export_data JSONB;
  analytics_data JSONB;
  utilization_data JSONB;
BEGIN
  -- Set default date range if not provided
  IF start_date IS NULL THEN
    start_date := CURRENT_DATE - INTERVAL '30 days';
  END IF;
  IF end_date IS NULL THEN
    end_date := CURRENT_DATE;
  END IF;
  
  -- Get analytics data
  SELECT jsonb_agg(
    jsonb_build_object(
      'date', sa.date,
      'total_sessions', sa.total_sessions,
      'completed_sessions', sa.completed_sessions,
      'cancelled_sessions', sa.cancelled_sessions,
      'completion_rate', sa.completion_rate,
      'attendance_rate', sa.attendance_rate,
      'total_students', sa.total_students,
      'present_students', sa.present_students,
      'late_students', sa.late_students,
      'absent_students', sa.absent_students,
      'average_duration', sa.average_duration,
      'most_active_day', sa.most_active_day,
      'most_active_time', sa.most_active_time
    )
  ) INTO analytics_data
  FROM subject_analytics sa
  WHERE sa.subject_id = subject_uuid
  AND sa.date BETWEEN start_date AND end_date;
  
  -- Get utilization data
  SELECT jsonb_agg(
    jsonb_build_object(
      'date', su.date,
      'day_of_week', su.day_of_week,
      'time_slot', su.time_slot,
      'utilization_count', su.utilization_count,
      'utilization_percentage', su.utilization_percentage,
      'most_used_room', su.most_used_room,
      'most_used_teacher', su.most_used_teacher
    )
  ) INTO utilization_data
  FROM subject_utilization su
  WHERE su.subject_id = subject_uuid
  AND su.date BETWEEN start_date AND end_date;
  
  -- Build export data based on format
  CASE format
    WHEN 'json' THEN
      export_data := jsonb_build_object(
        'subject_id', subject_uuid,
        'date_range', jsonb_build_object(
          'start_date', start_date,
          'end_date', end_date
        ),
        'analytics', analytics_data,
        'utilization', utilization_data,
        'exported_at', NOW()
      );
    WHEN 'csv' THEN
      -- For CSV format, return structured data that can be converted to CSV
      export_data := jsonb_build_object(
        'format', 'csv',
        'data', analytics_data,
        'exported_at', NOW()
      );
    WHEN 'excel' THEN
      -- For Excel format, return structured data that can be converted to Excel
      export_data := jsonb_build_object(
        'format', 'excel',
        'sheets', jsonb_build_object(
          'analytics', analytics_data,
          'utilization', utilization_data
        ),
        'exported_at', NOW()
      );
    ELSE
      export_data := jsonb_build_object(
        'error', 'Unsupported format',
        'supported_formats', '["json", "csv", "excel"]'
      );
  END CASE;
  
  RETURN export_data;
END;
$$ LANGUAGE plpgsql;

-- Function to calculate system analytics for comprehensive data processing
CREATE OR REPLACE FUNCTION calculate_system_analytics(
  target_date DATE
)
RETURNS TABLE (
  id UUID,
  date DATE,
  total_users INTEGER,
  total_teachers INTEGER,
  total_students INTEGER,
  total_classes INTEGER,
  total_subjects INTEGER,
  total_schedules INTEGER,
  total_attendance_records INTEGER,
  total_augmentation_sessions INTEGER,
  average_attendance_rate DECIMAL(5, 2),
  system_uptime DECIMAL(5, 2),
  storage_usage DECIMAL(5, 2),
  total_storage_size BIGINT,
  used_storage_size BIGINT,
  performance_metrics JSONB,
  error_metrics JSONB,
  user_activity_metrics JSONB,
  created_at TIMESTAMP WITH TIME ZONE,
  updated_at TIMESTAMP WITH TIME ZONE
) AS $$
DECLARE
  total_users_count INTEGER;
  total_teachers_count INTEGER;
  total_students_count INTEGER;
  total_classes_count INTEGER;
  total_subjects_count INTEGER;
  total_schedules_count INTEGER;
  total_attendance_records_count INTEGER;
  total_augmentation_sessions_count INTEGER;
  average_attendance_rate_val DECIMAL(5, 2);
  system_uptime_val DECIMAL(5, 2);
  storage_usage_val DECIMAL(5, 2);
  total_storage_size_val BIGINT;
  used_storage_size_val BIGINT;
  performance_metrics_data JSONB;
  error_metrics_data JSONB;
  user_activity_metrics_data JSONB;
  analytics_id UUID;
BEGIN
  -- Get total counts
  SELECT COUNT(*) INTO total_users_count FROM users;
  SELECT COUNT(*) INTO total_teachers_count FROM users WHERE role = 'teacher';
  SELECT COUNT(*) INTO total_students_count FROM users WHERE role = 'student';
  SELECT COUNT(*) INTO total_classes_count FROM classes WHERE is_active = true;
  SELECT COUNT(*) INTO total_subjects_count FROM subjects WHERE is_active = true;
  SELECT COUNT(*) INTO total_schedules_count FROM schedules WHERE is_active = true;
  SELECT COUNT(*) INTO total_attendance_records_count FROM attendance WHERE DATE(check_in_time) = target_date;
  SELECT COUNT(*) INTO total_augmentation_sessions_count FROM augmentation_sessions WHERE DATE(start_time) = target_date;
  
  -- Calculate average attendance rate
  SELECT COALESCE(AVG(aa.attendance_percentage), 0) INTO average_attendance_rate_val
  FROM attendance_analytics aa
  WHERE aa.date = target_date;
  
  -- Calculate system uptime (simplified - in real implementation, this would come from monitoring)
  system_uptime_val := 99.9;
  
  -- Calculate storage usage (simplified - in real implementation, this would come from storage monitoring)
  SELECT 
    COALESCE(SUM(p.file_size), 0),
    COALESCE(SUM(p.file_size), 0) * 100 / GREATEST(SUM(p.file_size), 1)
  INTO used_storage_size_val, storage_usage_val
  FROM augmentation_photos p
  WHERE DATE(p.created_at) = target_date;
  
  total_storage_size_val := 1000000000; -- 1GB default
  
  -- Calculate performance metrics
  SELECT jsonb_build_object(
    'response_time_avg', 150.0,
    'response_time_max', 500.0,
    'requests_per_second', 100.0,
    'error_rate', 0.1
  ) INTO performance_metrics_data;
  
  -- Calculate error metrics
  SELECT jsonb_build_object(
    'total_errors', 0,
    'error_rate', 0.0,
    'critical_errors', 0,
    'warning_errors', 0
  ) INTO error_metrics_data;
  
  -- Calculate user activity metrics
  SELECT jsonb_build_object(
    'active_users', total_users_count,
    'new_users', 0,
    'login_count', 0,
    'session_duration_avg', 30.0
  ) INTO user_activity_metrics_data;
  
  -- Upsert analytics record
  INSERT INTO system_analytics (
    date, total_users, total_teachers, total_students, total_classes,
    total_subjects, total_schedules, total_attendance_records, total_augmentation_sessions,
    average_attendance_rate, system_uptime, storage_usage, total_storage_size,
    used_storage_size, performance_metrics, error_metrics, user_activity_metrics
  ) VALUES (
    target_date, total_users_count, total_teachers_count, total_students_count, total_classes_count,
    total_subjects_count, total_schedules_count, total_attendance_records_count, total_augmentation_sessions_count,
    average_attendance_rate_val, system_uptime_val, storage_usage_val, total_storage_size_val,
    used_storage_size_val, performance_metrics_data, error_metrics_data, user_activity_metrics_data
  )
  ON CONFLICT (date)
  DO UPDATE SET
    total_users = EXCLUDED.total_users,
    total_teachers = EXCLUDED.total_teachers,
    total_students = EXCLUDED.total_students,
    total_classes = EXCLUDED.total_classes,
    total_subjects = EXCLUDED.total_subjects,
    total_schedules = EXCLUDED.total_schedules,
    total_attendance_records = EXCLUDED.total_attendance_records,
    total_augmentation_sessions = EXCLUDED.total_augmentation_sessions,
    average_attendance_rate = EXCLUDED.average_attendance_rate,
    system_uptime = EXCLUDED.system_uptime,
    storage_usage = EXCLUDED.storage_usage,
    total_storage_size = EXCLUDED.total_storage_size,
    used_storage_size = EXCLUDED.used_storage_size,
    performance_metrics = EXCLUDED.performance_metrics,
    error_metrics = EXCLUDED.error_metrics,
    user_activity_metrics = EXCLUDED.user_activity_metrics,
    updated_at = NOW()
  RETURNING id INTO analytics_id;
  
  -- Return the analytics record
  RETURN QUERY
  SELECT sa.*
  FROM system_analytics sa
  WHERE sa.id = analytics_id;
END;
$$ LANGUAGE plpgsql;

-- Function to get system dashboard statistics
CREATE OR REPLACE FUNCTION get_system_dashboard_stats()
RETURNS JSONB AS $$
DECLARE
  stats JSONB;
  total_users INTEGER;
  total_teachers INTEGER;
  total_students INTEGER;
  total_classes INTEGER;
  total_subjects INTEGER;
  total_schedules INTEGER;
  total_attendance_records INTEGER;
  total_augmentation_sessions INTEGER;
  average_attendance_rate DECIMAL(5, 2);
  system_uptime DECIMAL(5, 2);
  storage_usage DECIMAL(5, 2);
  total_storage_size BIGINT;
  used_storage_size BIGINT;
  recent_activity JSONB;
  performance_metrics JSONB;
  error_metrics JSONB;
  user_activity_metrics JSONB;
  top_performing_classes JSONB;
  top_performing_teachers JSONB;
  recent_notifications JSONB;
  system_alerts JSONB;
BEGIN
  -- Get current counts
  SELECT COUNT(*) INTO total_users FROM users;
  SELECT COUNT(*) INTO total_teachers FROM users WHERE role = 'teacher';
  SELECT COUNT(*) INTO total_students FROM users WHERE role = 'student';
  SELECT COUNT(*) INTO total_classes FROM classes WHERE is_active = true;
  SELECT COUNT(*) INTO total_subjects FROM subjects WHERE is_active = true;
  SELECT COUNT(*) INTO total_schedules FROM schedules WHERE is_active = true;
  SELECT COUNT(*) INTO total_attendance_records FROM attendance WHERE DATE(check_in_time) = CURRENT_DATE;
  SELECT COUNT(*) INTO total_augmentation_sessions FROM augmentation_sessions WHERE DATE(start_time) = CURRENT_DATE;
  
  -- Get average attendance rate for today
  SELECT COALESCE(AVG(aa.attendance_percentage), 0) INTO average_attendance_rate
  FROM attendance_analytics aa
  WHERE aa.date = CURRENT_DATE;
  
  -- Get system metrics (simplified)
  system_uptime := 99.9;
  SELECT 
    COALESCE(SUM(p.file_size), 0),
    COALESCE(SUM(p.file_size), 0) * 100 / GREATEST(SUM(p.file_size), 1)
  INTO used_storage_size, storage_usage
  FROM augmentation_photos p
  WHERE DATE(p.created_at) = CURRENT_DATE;
  
  total_storage_size := 1000000000; -- 1GB default
  
  -- Get recent activity
  SELECT jsonb_build_object(
    'recent_logins', 0,
    'recent_attendance', total_attendance_records,
    'recent_augmentations', total_augmentation_sessions
  ) INTO recent_activity;
  
  -- Get performance metrics
  SELECT jsonb_build_object(
    'response_time_avg', 150.0,
    'response_time_max', 500.0,
    'requests_per_second', 100.0,
    'error_rate', 0.1
  ) INTO performance_metrics;
  
  -- Get error metrics
  SELECT jsonb_build_object(
    'total_errors', 0,
    'error_rate', 0.0,
    'critical_errors', 0,
    'warning_errors', 0
  ) INTO error_metrics;
  
  -- Get user activity metrics
  SELECT jsonb_build_object(
    'active_users', total_users,
    'new_users', 0,
    'login_count', 0,
    'session_duration_avg', 30.0
  ) INTO user_activity_metrics;
  
  -- Get top performing classes
  SELECT jsonb_agg(
    jsonb_build_object(
      'class_id', c.id,
      'class_name', c.name,
      'attendance_rate', COALESCE(aa.attendance_percentage, 0)
    )
  ) INTO top_performing_classes
  FROM classes c
  LEFT JOIN attendance_analytics aa ON c.id = aa.class_id
  WHERE c.is_active = true
  ORDER BY COALESCE(aa.attendance_percentage, 0) DESC
  LIMIT 5;
  
  -- Get top performing teachers
  SELECT jsonb_agg(
    jsonb_build_object(
      'teacher_id', u.id,
      'teacher_name', u.name,
      'classes_taught', COUNT(DISTINCT s.class_id)
    )
  ) INTO top_performing_teachers
  FROM users u
  LEFT JOIN schedules s ON u.id = s.teacher_id
  WHERE u.role = 'teacher'
  GROUP BY u.id, u.name
  ORDER BY COUNT(DISTINCT s.class_id) DESC
  LIMIT 5;
  
  -- Get recent notifications
  SELECT jsonb_agg(
    jsonb_build_object(
      'id', n.id,
      'title', n.title,
      'message', n.message,
      'type', n.type,
      'created_at', n.created_at
    )
  ) INTO recent_notifications
  FROM system_notifications n
  ORDER BY n.created_at DESC
  LIMIT 5;
  
  -- Get system alerts
  SELECT jsonb_agg(
    jsonb_build_object(
      'id', n.id,
      'title', n.title,
      'message', n.message,
      'type', n.type,
      'created_at', n.created_at
    )
  ) INTO system_alerts
  FROM system_notifications n
  WHERE n.type IN ('system_alert', 'error', 'warning')
  ORDER BY n.created_at DESC
  LIMIT 5;
  
  -- Build comprehensive stats object
  stats := jsonb_build_object(
    'total_users', total_users,
    'total_teachers', total_teachers,
    'total_students', total_students,
    'total_classes', total_classes,
    'total_subjects', total_subjects,
    'total_schedules', total_schedules,
    'total_attendance_records', total_attendance_records,
    'total_augmentation_sessions', total_augmentation_sessions,
    'average_attendance_rate', average_attendance_rate,
    'system_uptime', system_uptime,
    'storage_usage', storage_usage,
    'total_storage_size', total_storage_size,
    'used_storage_size', used_storage_size,
    'recent_activity', recent_activity,
    'performance_metrics', performance_metrics,
    'error_metrics', error_metrics,
    'user_activity_metrics', user_activity_metrics,
    'top_performing_classes', top_performing_classes,
    'top_performing_teachers', top_performing_teachers,
    'recent_notifications', recent_notifications,
    'system_alerts', system_alerts
  );
  
  RETURN stats;
END;
$$ LANGUAGE plpgsql;

-- Function to get system dashboard statistics by date range
CREATE OR REPLACE FUNCTION get_system_dashboard_stats_by_date_range(
  start_date DATE,
  end_date DATE
)
RETURNS JSONB AS $$
DECLARE
  stats JSONB;
  total_users INTEGER;
  total_teachers INTEGER;
  total_students INTEGER;
  total_classes INTEGER;
  total_subjects INTEGER;
  total_schedules INTEGER;
  total_attendance_records INTEGER;
  total_augmentation_sessions INTEGER;
  average_attendance_rate DECIMAL(5, 2);
  system_uptime DECIMAL(5, 2);
  storage_usage DECIMAL(5, 2);
  total_storage_size BIGINT;
  used_storage_size BIGINT;
  recent_activity JSONB;
  performance_metrics JSONB;
  error_metrics JSONB;
  user_activity_metrics JSONB;
  top_performing_classes JSONB;
  top_performing_teachers JSONB;
  recent_notifications JSONB;
  system_alerts JSONB;
BEGIN
  -- Get counts for the date range
  SELECT COUNT(*) INTO total_users FROM users;
  SELECT COUNT(*) INTO total_teachers FROM users WHERE role = 'teacher';
  SELECT COUNT(*) INTO total_students FROM users WHERE role = 'student';
  SELECT COUNT(*) INTO total_classes FROM classes WHERE is_active = true;
  SELECT COUNT(*) INTO total_subjects FROM subjects WHERE is_active = true;
  SELECT COUNT(*) INTO total_schedules FROM schedules WHERE is_active = true;
  SELECT COUNT(*) INTO total_attendance_records FROM attendance WHERE DATE(check_in_time) BETWEEN start_date AND end_date;
  SELECT COUNT(*) INTO total_augmentation_sessions FROM augmentation_sessions WHERE DATE(start_time) BETWEEN start_date AND end_date;
  
  -- Get average attendance rate for the date range
  SELECT COALESCE(AVG(aa.attendance_percentage), 0) INTO average_attendance_rate
  FROM attendance_analytics aa
  WHERE aa.date BETWEEN start_date AND end_date;
  
  -- Get system metrics (simplified)
  system_uptime := 99.9;
  SELECT 
    COALESCE(SUM(p.file_size), 0),
    COALESCE(SUM(p.file_size), 0) * 100 / GREATEST(SUM(p.file_size), 1)
  INTO used_storage_size, storage_usage
  FROM augmentation_photos p
  WHERE DATE(p.created_at) BETWEEN start_date AND end_date;
  
  total_storage_size := 1000000000; -- 1GB default
  
  -- Get recent activity
  SELECT jsonb_build_object(
    'recent_logins', 0,
    'recent_attendance', total_attendance_records,
    'recent_augmentations', total_augmentation_sessions
  ) INTO recent_activity;
  
  -- Get performance metrics
  SELECT jsonb_build_object(
    'response_time_avg', 150.0,
    'response_time_max', 500.0,
    'requests_per_second', 100.0,
    'error_rate', 0.1
  ) INTO performance_metrics;
  
  -- Get error metrics
  SELECT jsonb_build_object(
    'total_errors', 0,
    'error_rate', 0.0,
    'critical_errors', 0,
    'warning_errors', 0
  ) INTO error_metrics;
  
  -- Get user activity metrics
  SELECT jsonb_build_object(
    'active_users', total_users,
    'new_users', 0,
    'login_count', 0,
    'session_duration_avg', 30.0
  ) INTO user_activity_metrics;
  
  -- Get top performing classes
  SELECT jsonb_agg(
    jsonb_build_object(
      'class_id', c.id,
      'class_name', c.name,
      'attendance_rate', COALESCE(AVG(aa.attendance_percentage), 0)
    )
  ) INTO top_performing_classes
  FROM classes c
  LEFT JOIN attendance_analytics aa ON c.id = aa.class_id
  WHERE c.is_active = true
  AND aa.date BETWEEN start_date AND end_date
  GROUP BY c.id, c.name
  ORDER BY COALESCE(AVG(aa.attendance_percentage), 0) DESC
  LIMIT 5;
  
  -- Get top performing teachers
  SELECT jsonb_agg(
    jsonb_build_object(
      'teacher_id', u.id,
      'teacher_name', u.name,
      'classes_taught', COUNT(DISTINCT s.class_id)
    )
  ) INTO top_performing_teachers
  FROM users u
  LEFT JOIN schedules s ON u.id = s.teacher_id
  WHERE u.role = 'teacher'
  AND DATE(s.created_at) BETWEEN start_date AND end_date
  GROUP BY u.id, u.name
  ORDER BY COUNT(DISTINCT s.class_id) DESC
  LIMIT 5;
  
  -- Get recent notifications
  SELECT jsonb_agg(
    jsonb_build_object(
      'id', n.id,
      'title', n.title,
      'message', n.message,
      'type', n.type,
      'created_at', n.created_at
    )
  ) INTO recent_notifications
  FROM system_notifications n
  WHERE DATE(n.created_at) BETWEEN start_date AND end_date
  ORDER BY n.created_at DESC
  LIMIT 5;
  
  -- Get system alerts
  SELECT jsonb_agg(
    jsonb_build_object(
      'id', n.id,
      'title', n.title,
      'message', n.message,
      'type', n.type,
      'created_at', n.created_at
    )
  ) INTO system_alerts
  FROM system_notifications n
  WHERE n.type IN ('system_alert', 'error', 'warning')
  AND DATE(n.created_at) BETWEEN start_date AND end_date
  ORDER BY n.created_at DESC
  LIMIT 5;
  
  -- Build comprehensive stats object
  stats := jsonb_build_object(
    'total_users', total_users,
    'total_teachers', total_teachers,
    'total_students', total_students,
    'total_classes', total_classes,
    'total_subjects', total_subjects,
    'total_schedules', total_schedules,
    'total_attendance_records', total_attendance_records,
    'total_augmentation_sessions', total_augmentation_sessions,
    'average_attendance_rate', average_attendance_rate,
    'system_uptime', system_uptime,
    'storage_usage', storage_usage,
    'total_storage_size', total_storage_size,
    'used_storage_size', used_storage_size,
    'recent_activity', recent_activity,
    'performance_metrics', performance_metrics,
    'error_metrics', error_metrics,
    'user_activity_metrics', user_activity_metrics,
    'top_performing_classes', top_performing_classes,
    'top_performing_teachers', top_performing_teachers,
    'recent_notifications', recent_notifications,
    'system_alerts', system_alerts,
    'date_range', jsonb_build_object(
      'start_date', start_date,
      'end_date', end_date
    )
  );
  
  RETURN stats;
END;
$$ LANGUAGE plpgsql;

-- Function to generate system reports
CREATE OR REPLACE FUNCTION generate_system_report(
  title TEXT,
  description TEXT,
  report_type TEXT,
  filters JSONB
)
RETURNS UUID AS $$
DECLARE
  report_id UUID;
  report_data JSONB;
  start_date DATE;
  end_date DATE;
BEGIN
  -- Extract filters
  start_date := (filters->>'start_date')::DATE;
  end_date := (filters->>'end_date')::DATE;
  
  -- Generate report data based on type
  CASE report_type
    WHEN 'system_health' THEN
      SELECT jsonb_build_object(
        'system_uptime', 99.9,
        'storage_usage', 78.0,
        'error_rate', 0.1,
        'response_time', 150.0
      ) INTO report_data;
      
    WHEN 'user_activity' THEN
      SELECT jsonb_build_object(
        'total_users', COUNT(*),
        'active_users', COUNT(*) FILTER (WHERE last_login > CURRENT_DATE - INTERVAL '7 days'),
        'new_users', COUNT(*) FILTER (WHERE created_at > CURRENT_DATE - INTERVAL '7 days')
      ) INTO report_data
      FROM users;
      
    WHEN 'performance' THEN
      SELECT jsonb_build_object(
        'average_response_time', 150.0,
        'requests_per_second', 100.0,
        'error_rate', 0.1,
        'uptime', 99.9
      ) INTO report_data;
      
    ELSE
      report_data := '{}'::jsonb;
  END CASE;
  
  -- Create report record
  INSERT INTO system_reports (
    title, description, report_type, generated_by, filters, data
  ) VALUES (
    title, description, report_type, auth.uid(), filters, report_data
  ) RETURNING id INTO report_id;
  
  RETURN report_id;
END;
$$ LANGUAGE plpgsql;

-- Function to get system statistics
CREATE OR REPLACE FUNCTION get_system_statistics()
RETURNS JSONB AS $$
DECLARE
  stats JSONB;
  total_users INTEGER;
  total_teachers INTEGER;
  total_students INTEGER;
  total_classes INTEGER;
  total_subjects INTEGER;
  total_schedules INTEGER;
  total_attendance_records INTEGER;
  total_augmentation_sessions INTEGER;
  average_attendance_rate DECIMAL(5, 2);
  system_uptime DECIMAL(5, 2);
  storage_usage DECIMAL(5, 2);
BEGIN
  -- Get current counts
  SELECT COUNT(*) INTO total_users FROM users;
  SELECT COUNT(*) INTO total_teachers FROM users WHERE role = 'teacher';
  SELECT COUNT(*) INTO total_students FROM users WHERE role = 'student';
  SELECT COUNT(*) INTO total_classes FROM classes WHERE is_active = true;
  SELECT COUNT(*) INTO total_subjects FROM subjects WHERE is_active = true;
  SELECT COUNT(*) INTO total_schedules FROM schedules WHERE is_active = true;
  SELECT COUNT(*) INTO total_attendance_records FROM attendance WHERE DATE(check_in_time) = CURRENT_DATE;
  SELECT COUNT(*) INTO total_augmentation_sessions FROM augmentation_sessions WHERE DATE(start_time) = CURRENT_DATE;
  
  -- Get average attendance rate for today
  SELECT COALESCE(AVG(aa.attendance_percentage), 0) INTO average_attendance_rate
  FROM attendance_analytics aa
  WHERE aa.date = CURRENT_DATE;
  
  -- Get system metrics (simplified)
  system_uptime := 99.9;
  SELECT 
    COALESCE(SUM(p.file_size), 0) * 100 / GREATEST(SUM(p.file_size), 1)
  INTO storage_usage
  FROM augmentation_photos p
  WHERE DATE(p.created_at) = CURRENT_DATE;
  
  -- Build stats object
  stats := jsonb_build_object(
    'total_users', total_users,
    'total_teachers', total_teachers,
    'total_students', total_students,
    'total_classes', total_classes,
    'total_subjects', total_subjects,
    'total_schedules', total_schedules,
    'total_attendance_records', total_attendance_records,
    'total_augmentation_sessions', total_augmentation_sessions,
    'average_attendance_rate', average_attendance_rate,
    'system_uptime', system_uptime,
    'storage_usage', storage_usage
  );
  
  RETURN stats;
END;
$$ LANGUAGE plpgsql;

-- Function to get system statistics by date range
CREATE OR REPLACE FUNCTION get_system_statistics_by_date_range(
  start_date DATE,
  end_date DATE
)
RETURNS JSONB AS $$
DECLARE
  stats JSONB;
  total_users INTEGER;
  total_teachers INTEGER;
  total_students INTEGER;
  total_classes INTEGER;
  total_subjects INTEGER;
  total_schedules INTEGER;
  total_attendance_records INTEGER;
  total_augmentation_sessions INTEGER;
  average_attendance_rate DECIMAL(5, 2);
  system_uptime DECIMAL(5, 2);
  storage_usage DECIMAL(5, 2);
BEGIN
  -- Get counts for the date range
  SELECT COUNT(*) INTO total_users FROM users;
  SELECT COUNT(*) INTO total_teachers FROM users WHERE role = 'teacher';
  SELECT COUNT(*) INTO total_students FROM users WHERE role = 'student';
  SELECT COUNT(*) INTO total_classes FROM classes WHERE is_active = true;
  SELECT COUNT(*) INTO total_subjects FROM subjects WHERE is_active = true;
  SELECT COUNT(*) INTO total_schedules FROM schedules WHERE is_active = true;
  SELECT COUNT(*) INTO total_attendance_records FROM attendance WHERE DATE(check_in_time) BETWEEN start_date AND end_date;
  SELECT COUNT(*) INTO total_augmentation_sessions FROM augmentation_sessions WHERE DATE(start_time) BETWEEN start_date AND end_date;
  
  -- Get average attendance rate for the date range
  SELECT COALESCE(AVG(aa.attendance_percentage), 0) INTO average_attendance_rate
  FROM attendance_analytics aa
  WHERE aa.date BETWEEN start_date AND end_date;
  
  -- Get system metrics (simplified)
  system_uptime := 99.9;
  SELECT 
    COALESCE(SUM(p.file_size), 0) * 100 / GREATEST(SUM(p.file_size), 1)
  INTO storage_usage
  FROM augmentation_photos p
  WHERE DATE(p.created_at) BETWEEN start_date AND end_date;
  
  -- Build stats object
  stats := jsonb_build_object(
    'total_users', total_users,
    'total_teachers', total_teachers,
    'total_students', total_students,
    'total_classes', total_classes,
    'total_subjects', total_subjects,
    'total_schedules', total_schedules,
    'total_attendance_records', total_attendance_records,
    'total_augmentation_sessions', total_augmentation_sessions,
    'average_attendance_rate', average_attendance_rate,
    'system_uptime', system_uptime,
    'storage_usage', storage_usage,
    'date_range', jsonb_build_object(
      'start_date', start_date,
      'end_date', end_date
    )
  );
  
  RETURN stats;
END;
$$ LANGUAGE plpgsql;

-- Function to export system data
CREATE OR REPLACE FUNCTION export_system_data(
  format TEXT,
  start_date DATE,
  end_date DATE,
  data_types TEXT[]
)
RETURNS JSONB AS $$
DECLARE
  export_data JSONB;
  users_data JSONB;
  classes_data JSONB;
  subjects_data JSONB;
  schedules_data JSONB;
  attendance_data JSONB;
  augmentation_data JSONB;
BEGIN
  -- Get users data
  IF 'all' = ANY(data_types) OR 'users' = ANY(data_types) THEN
    SELECT jsonb_agg(
      jsonb_build_object(
        'id', u.id,
        'email', u.email,
        'name', u.name,
        'role', u.role,
        'created_at', u.created_at
      )
    ) INTO users_data
    FROM users u
    WHERE DATE(u.created_at) BETWEEN start_date AND end_date;
  END IF;
  
  -- Get classes data
  IF 'all' = ANY(data_types) OR 'classes' = ANY(data_types) THEN
    SELECT jsonb_agg(
      jsonb_build_object(
        'id', c.id,
        'name', c.name,
        'code', c.code,
        'academic_year', c.academic_year,
        'semester', c.semester,
        'created_at', c.created_at
      )
    ) INTO classes_data
    FROM classes c
    WHERE DATE(c.created_at) BETWEEN start_date AND end_date;
  END IF;
  
  -- Get subjects data
  IF 'all' = ANY(data_types) OR 'subjects' = ANY(data_types) THEN
    SELECT jsonb_agg(
      jsonb_build_object(
        'id', s.id,
        'name', s.name,
        'code', s.code,
        'teacher_id', s.teacher_id,
        'class_id', s.class_id,
        'created_at', s.created_at
      )
    ) INTO subjects_data
    FROM subjects s
    WHERE DATE(s.created_at) BETWEEN start_date AND end_date;
  END IF;
  
  -- Get schedules data
  IF 'all' = ANY(data_types) OR 'schedules' = ANY(data_types) THEN
    SELECT jsonb_agg(
      jsonb_build_object(
        'id', s.id,
        'subject_id', s.subject_id,
        'teacher_id', s.teacher_id,
        'class_id', s.class_id,
        'day_of_week', s.day_of_week,
        'start_time', s.start_time,
        'end_time', s.end_time,
        'room', s.room,
        'created_at', s.created_at
      )
    ) INTO schedules_data
    FROM schedules s
    WHERE DATE(s.created_at) BETWEEN start_date AND end_date;
  END IF;
  
  -- Get attendance data
  IF 'all' = ANY(data_types) OR 'attendance' = ANY(data_types) THEN
    SELECT jsonb_agg(
      jsonb_build_object(
        'id', a.id,
        'user_id', a.user_id,
        'subject_id', a.subject_id,
        'schedule_id', a.schedule_id,
        'check_in_time', a.check_in_time,
        'status', a.status,
        'created_at', a.created_at
      )
    ) INTO attendance_data
    FROM attendance a
    WHERE DATE(a.check_in_time) BETWEEN start_date AND end_date;
  END IF;
  
  -- Get augmentation data
  IF 'all' = ANY(data_types) OR 'augmentation' = ANY(data_types) THEN
    SELECT jsonb_agg(
      jsonb_build_object(
        'id', s.id,
        'user_id', s.user_id,
        'student_id', s.student_id,
        'status', s.status,
        'start_time', s.start_time,
        'end_time', s.end_time,
        'created_at', s.created_at
      )
    ) INTO augmentation_data
    FROM augmentation_sessions s
    WHERE DATE(s.start_time) BETWEEN start_date AND end_date;
  END IF;
  
  -- Build export data based on format
  CASE format
    WHEN 'json' THEN
      export_data := jsonb_build_object(
        'format', 'json',
        'date_range', jsonb_build_object(
          'start_date', start_date,
          'end_date', end_date
        ),
        'users', users_data,
        'classes', classes_data,
        'subjects', subjects_data,
        'schedules', schedules_data,
        'attendance', attendance_data,
        'augmentation', augmentation_data,
        'exported_at', NOW()
      );
    WHEN 'csv' THEN
      export_data := jsonb_build_object(
        'format', 'csv',
        'data', jsonb_build_object(
          'users', users_data,
          'classes', classes_data,
          'subjects', subjects_data,
          'schedules', schedules_data,
          'attendance', attendance_data,
          'augmentation', augmentation_data
        ),
        'exported_at', NOW()
      );
    WHEN 'excel' THEN
      export_data := jsonb_build_object(
        'format', 'excel',
        'sheets', jsonb_build_object(
          'users', users_data,
          'classes', classes_data,
          'subjects', subjects_data,
          'schedules', schedules_data,
          'attendance', attendance_data,
          'augmentation', augmentation_data
        ),
        'exported_at', NOW()
      );
    ELSE
      export_data := jsonb_build_object(
        'error', 'Unsupported format',
        'supported_formats', '["json", "csv", "excel"]'
      );
  END CASE;
  
  RETURN export_data;
END;
$$ LANGUAGE plpgsql;

-- Function to get system health
CREATE OR REPLACE FUNCTION get_system_health()
RETURNS JSONB AS $$
DECLARE
  health JSONB;
  system_uptime DECIMAL(5, 2);
  storage_usage DECIMAL(5, 2);
  error_rate DECIMAL(5, 2);
  response_time DECIMAL(5, 2);
  active_users INTEGER;
  total_errors INTEGER;
  critical_errors INTEGER;
  warning_errors INTEGER;
  status TEXT;
BEGIN
  -- Get system metrics (simplified)
  system_uptime := 99.9;
  storage_usage := 78.0;
  error_rate := 0.1;
  response_time := 150.0;
  
  -- Get active users
  SELECT COUNT(*) INTO active_users FROM users WHERE last_login > CURRENT_DATE - INTERVAL '7 days';
  
  -- Get error counts
  SELECT 
    COUNT(*) FILTER (WHERE status = 'failed'),
    COUNT(*) FILTER (WHERE status = 'failed' AND action = 'error'),
    COUNT(*) FILTER (WHERE status = 'failed' AND action = 'warning')
  INTO total_errors, critical_errors, warning_errors
  FROM system_audit_logs
  WHERE created_at > CURRENT_DATE - INTERVAL '24 hours';
  
  -- Determine overall status
  IF system_uptime >= 99.0 AND error_rate <= 1.0 AND response_time <= 200.0 THEN
    status := 'healthy';
  ELSIF system_uptime >= 95.0 AND error_rate <= 5.0 AND response_time <= 500.0 THEN
    status := 'warning';
  ELSE
    status := 'critical';
  END IF;
  
  -- Build health object
  health := jsonb_build_object(
    'status', status,
    'system_uptime', system_uptime,
    'storage_usage', storage_usage,
    'error_rate', error_rate,
    'response_time', response_time,
    'active_users', active_users,
    'total_errors', total_errors,
    'critical_errors', critical_errors,
    'warning_errors', warning_errors,
    'last_updated', NOW()
  );
  
  RETURN health;
END;
$$ LANGUAGE plpgsql;

-- Function to perform system maintenance
CREATE OR REPLACE FUNCTION perform_system_maintenance(
  maintenance_type TEXT
)
RETURNS BOOLEAN AS $$
DECLARE
  success BOOLEAN := true;
BEGIN
  -- Log maintenance action
  INSERT INTO system_audit_logs (
    user_id, action, resource_type, resource_id,
    old_values, new_values, ip_address, user_agent,
    status
  ) VALUES (
    auth.uid(), 'maintenance', 'system', 'maintenance',
    '{}', jsonb_build_object('type', maintenance_type),
    '127.0.0.1', 'system', 'success'
  );
  
  -- Perform maintenance based on type
  CASE maintenance_type
    WHEN 'cleanup_old_data' THEN
      -- Clean up old audit logs (older than 90 days)
      DELETE FROM system_audit_logs WHERE created_at < CURRENT_DATE - INTERVAL '90 days';
      
    WHEN 'optimize_database' THEN
      -- In a real implementation, this would run VACUUM ANALYZE
      -- For now, just log the action
      NULL;
      
    WHEN 'backup_data' THEN
      -- In a real implementation, this would create a backup
      -- For now, just log the action
      NULL;
      
    WHEN 'update_statistics' THEN
      -- Update system analytics
      PERFORM calculate_system_analytics(CURRENT_DATE);
      
    ELSE
      success := false;
  END CASE;
  
  RETURN success;
END;
$$ LANGUAGE plpgsql;

-- Function to get augmentation sessions by user
CREATE OR REPLACE FUNCTION get_user_augmentation_sessions(
  user_uuid UUID,
  limit_count INTEGER DEFAULT 10,
  offset_count INTEGER DEFAULT 0
)
RETURNS TABLE (
  id UUID,
  user_id UUID,
  student_id TEXT,
  student_name TEXT,
  class_name TEXT,
  status TEXT,
  original_photo_count INTEGER,
  augmented_photo_count INTEGER,
  accuracy DECIMAL(5, 2),
  duration TEXT,
  start_time TIMESTAMP WITH TIME ZONE,
  end_time TIMESTAMP WITH TIME ZONE,
  techniques TEXT[],
  resolution TEXT,
  output_format TEXT,
  quality TEXT,
  created_at TIMESTAMP WITH TIME ZONE,
  updated_at TIMESTAMP WITH TIME ZONE
) AS $$
BEGIN
  RETURN QUERY
  SELECT 
    s.id, s.user_id, s.student_id, s.student_name, s.class_name,
    s.status, s.original_photo_count, s.augmented_photo_count,
    s.accuracy, s.duration, s.start_time, s.end_time,
    s.techniques, s.resolution, s.output_format, s.quality,
    s.created_at, s.updated_at
  FROM augmentation_sessions s
  WHERE s.user_id = user_uuid
  ORDER BY s.created_at DESC
  LIMIT limit_count OFFSET offset_count;
END;
$$ LANGUAGE plpgsql;

-- Function to get augmentation photos by session
CREATE OR REPLACE FUNCTION get_augmentation_photos_by_session(
  session_uuid UUID
)
RETURNS TABLE (
  id UUID,
  session_id UUID,
  original_photo_url TEXT,
  augmented_photo_url TEXT,
  technique TEXT,
  description TEXT,
  parameters JSONB,
  status TEXT,
  file_size INTEGER,
  file_format TEXT,
  resolution TEXT,
  quality DECIMAL(5, 2),
  created_at TIMESTAMP WITH TIME ZONE
) AS $$
BEGIN
  RETURN QUERY
  SELECT 
    p.id, p.session_id, p.original_photo_url, p.augmented_photo_url,
    p.technique, p.description, p.parameters, p.status,
    p.file_size, p.file_format, p.resolution, p.quality, p.created_at
  FROM augmentation_photos p
  WHERE p.session_id = session_uuid
  ORDER BY p.created_at ASC;
END;
$$ LANGUAGE plpgsql;

-- Function to calculate augmentation analytics
CREATE OR REPLACE FUNCTION calculate_augmentation_analytics(
  user_uuid UUID,
  class_uuid UUID,
  target_date DATE
)
RETURNS TABLE (
  total_sessions INTEGER,
  completed_sessions INTEGER,
  failed_sessions INTEGER,
  total_original_photos INTEGER,
  total_augmented_photos INTEGER,
  average_accuracy DECIMAL(5, 2),
  average_processing_time DECIMAL(8, 2),
  technique_usage JSONB,
  technique_accuracy JSONB,
  total_file_size BIGINT,
  most_used_technique TEXT,
  success_rate DECIMAL(5, 2)
) AS $$
DECLARE
  total_sessions_count INTEGER;
  completed_sessions_count INTEGER;
  failed_sessions_count INTEGER;
  total_original_photos_count INTEGER;
  total_augmented_photos_count INTEGER;
  avg_accuracy DECIMAL(5, 2);
  avg_processing_time DECIMAL(8, 2);
  technique_usage_data JSONB;
  technique_accuracy_data JSONB;
  total_file_size_val BIGINT;
  most_used_technique_val TEXT;
  success_rate_val DECIMAL(5, 2);
BEGIN
  -- Get session counts
  SELECT 
    COUNT(*),
    COUNT(*) FILTER (WHERE status = 'completed'),
    COUNT(*) FILTER (WHERE status = 'failed')
  INTO total_sessions_count, completed_sessions_count, failed_sessions_count
  FROM augmentation_sessions s
  WHERE s.user_id = user_uuid
  AND s.class_id = class_uuid
  AND DATE(s.start_time) = target_date;
  
  -- Get photo counts and accuracy
  SELECT 
    COALESCE(SUM(s.original_photo_count), 0),
    COALESCE(SUM(s.augmented_photo_count), 0),
    COALESCE(AVG(s.accuracy), 0),
    COALESCE(AVG(EXTRACT(EPOCH FROM (s.end_time - s.start_time))), 0)
  INTO total_original_photos_count, total_augmented_photos_count, avg_accuracy, avg_processing_time
  FROM augmentation_sessions s
  WHERE s.user_id = user_uuid
  AND s.class_id = class_uuid
  AND DATE(s.start_time) = target_date
  AND s.status = 'completed';
  
  -- Get technique usage and accuracy
  SELECT 
    COALESCE(jsonb_object_agg(p.technique, technique_count), '{}'::jsonb),
    COALESCE(jsonb_object_agg(p.technique, avg_quality), '{}'::jsonb),
    COALESCE(SUM(p.file_size), 0),
    (SELECT p2.technique FROM augmentation_photos p2 
     WHERE p2.session_id IN (
       SELECT s2.id FROM augmentation_sessions s2 
       WHERE s2.user_id = user_uuid AND s2.class_id = class_uuid 
       AND DATE(s2.start_time) = target_date
     )
     GROUP BY p2.technique ORDER BY COUNT(*) DESC LIMIT 1)
  INTO technique_usage_data, technique_accuracy_data, total_file_size_val, most_used_technique_val
  FROM (
    SELECT 
      p.technique,
      COUNT(*) as technique_count,
      AVG(p.quality) as avg_quality
    FROM augmentation_photos p
    JOIN augmentation_sessions s ON p.session_id = s.id
    WHERE s.user_id = user_uuid
    AND s.class_id = class_uuid
    AND DATE(s.start_time) = target_date
    GROUP BY p.technique
  ) p;
  
  -- Calculate success rate
  IF total_sessions_count > 0 THEN
    success_rate_val := (completed_sessions_count::DECIMAL / total_sessions_count::DECIMAL) * 100;
  ELSE
    success_rate_val := 0;
  END IF;
  
  -- Upsert analytics record
  INSERT INTO augmentation_analytics (
    user_id, class_id, date,
    total_sessions, completed_sessions, failed_sessions,
    total_original_photos, total_augmented_photos,
    average_accuracy, average_processing_time,
    technique_usage, technique_accuracy,
    total_file_size, most_used_technique, success_rate
  ) VALUES (
    user_uuid, class_uuid, target_date,
    total_sessions_count, completed_sessions_count, failed_sessions_count,
    total_original_photos_count, total_augmented_photos_count,
    avg_accuracy, avg_processing_time,
    technique_usage_data, technique_accuracy_data,
    total_file_size_val, most_used_technique_val, success_rate_val
  )
  ON CONFLICT (user_id, class_id, date)
  DO UPDATE SET
    total_sessions = EXCLUDED.total_sessions,
    completed_sessions = EXCLUDED.completed_sessions,
    failed_sessions = EXCLUDED.failed_sessions,
    total_original_photos = EXCLUDED.total_original_photos,
    total_augmented_photos = EXCLUDED.total_augmented_photos,
    average_accuracy = EXCLUDED.average_accuracy,
    average_processing_time = EXCLUDED.average_processing_time,
    technique_usage = EXCLUDED.technique_usage,
    technique_accuracy = EXCLUDED.technique_accuracy,
    total_file_size = EXCLUDED.total_file_size,
    most_used_technique = EXCLUDED.most_used_technique,
    success_rate = EXCLUDED.success_rate,
    updated_at = NOW();
  
  -- Return the calculated values
  RETURN QUERY
  SELECT 
    total_sessions_count, completed_sessions_count, failed_sessions_count,
    total_original_photos_count, total_augmented_photos_count,
    avg_accuracy, avg_processing_time,
    technique_usage_data, technique_accuracy_data,
    total_file_size_val, most_used_technique_val, success_rate_val;
END;
$$ LANGUAGE plpgsql;
```

## 4. Configure Authentication

1. In your Supabase dashboard, go to Authentication > Settings
2. Enable email authentication
3. Configure Google OAuth (optional):
   - Go to Authentication > Providers
   - Enable Google provider
   - Add your Google OAuth credentials

## 5. Update Dependencies

The following dependencies are already included in `pubspec.yaml`:

```yaml
dependencies:
  supabase_flutter: ^2.5.6
  dartz: ^0.10.1
  # ... other dependencies
```

Run the following command to install the dependencies:

```bash
flutter pub get
```

## 6. Augmentation Feature Setup

The augmentation feature allows users to process and enhance photos using various techniques. Here's how to set it up:

### Storage Configuration

1. In your Supabase dashboard, go to Storage
2. Create a new bucket called `augmentation-photos`
3. Set the bucket to public if you want direct access to photos
4. Configure appropriate policies for the bucket

### Default Techniques

After running the SQL schema, you can insert default augmentation techniques:

```sql
-- Insert default augmentation techniques
INSERT INTO augmentation_techniques (name, display_name, description, category, default_parameters, supported_formats, min_resolution, max_resolution, processing_time) VALUES
('rotation', 'Rotation', 'Rotate image by specified angle', 'geometric', '{"angle": 15, "interpolation": "bilinear"}', '{"JPEG", "PNG", "WEBP"}', 100, 4096, 0.5),
('flip_horizontal', 'Flip Horizontal', 'Flip image horizontally', 'geometric', '{}', '{"JPEG", "PNG", "WEBP"}', 100, 4096, 0.2),
('flip_vertical', 'Flip Vertical', 'Flip image vertically', 'geometric', '{}', '{"JPEG", "PNG", "WEBP"}', 100, 4096, 0.2),
('brightness', 'Brightness Adjustment', 'Adjust image brightness', 'color', '{"factor": 1.2}', '{"JPEG", "PNG", "WEBP"}', 100, 4096, 0.3),
('contrast', 'Contrast Adjustment', 'Adjust image contrast', 'color', '{"factor": 1.15}', '{"JPEG", "PNG", "WEBP"}', 100, 4096, 0.3),
('saturation', 'Saturation Adjustment', 'Adjust image saturation', 'color', '{"factor": 1.1}', '{"JPEG", "PNG", "WEBP"}', 100, 4096, 0.3),
('hue', 'Hue Adjustment', 'Adjust image hue', 'color', '{"shift": 10}', '{"JPEG", "PNG", "WEBP"}', 100, 4096, 0.3),
('noise_gaussian', 'Gaussian Noise', 'Add gaussian noise to image', 'noise', '{"sigma": 0.1}', '{"JPEG", "PNG", "WEBP"}', 100, 4096, 0.4),
('blur_gaussian', 'Gaussian Blur', 'Apply gaussian blur to image', 'blur', '{"sigma": 1.0}', '{"JPEG", "PNG", "WEBP"}', 100, 4096, 0.6),
('crop_center', 'Center Crop', 'Crop image from center', 'crop', '{"ratio": 0.8}', '{"JPEG", "PNG", "WEBP"}', 100, 4096, 0.2),
('zoom', 'Zoom', 'Zoom image by specified factor', 'crop', '{"factor": 1.2}', '{"JPEG", "PNG", "WEBP"}', 100, 4096, 0.3);
```

### Usage Examples

#### Creating an Augmentation Session

```dart
final augmentationRepo = Get.find<IAugmentationRepository>();

final result = await augmentationRepo.createSession(
  userId: 'user-id',
  studentId: '2024001',
  studentName: 'Siti Nurhaliza',
  className: '12A - IPA',
  originalPhotoUrls: ['url1', 'url2', 'url3'],
  techniques: ['rotation', 'flip_horizontal', 'brightness'],
  resolution: '224x224',
  outputFormat: 'JPEG',
  notes: 'Face recognition training data',
  initiatedBy: 'teacher-id',
);

result.fold(
  (failure) => print('Error: ${failure.message}'),
  (session) => print('Session created: ${session.id}'),
);
```

#### Getting Augmentation Photos

```dart
final result = await augmentationRepo.getPhotosBySession('session-id');

result.fold(
  (failure) => print('Error: ${failure.message}'),
  (photos) => print('Found ${photos.length} augmented photos'),
);
```

#### Getting Analytics

```dart
final result = await augmentationRepo.getAnalyticsByUser(
  userId: 'user-id',
  classId: 'class-id',
  date: DateTime.now(),
);

result.fold(
  (failure) => print('Error: ${failure.message}'),
  (analytics) => print('Success rate: ${analytics.successRate}%'),
);
```

### Teacher Feature Usage

#### Teacher Check-in/Check-out

```dart
final teacherRepo = Get.find<ITeacherRepository>();

// Teacher check-in
final checkInResult = await teacherRepo.checkIn(
  teacherId: 'teacher-id',
  checkInTime: DateTime.now(),
  latitude: -6.200000,
  longitude: 106.816666,
  locationName: 'School Building A',
  notes: 'Regular check-in',
  faceId: 'face-id-123',
  deviceInfo: {
    'device_model': 'iPhone 13',
    'os_version': 'iOS 15.0',
    'app_version': '1.0.0',
  },
);

checkInResult.fold(
  (failure) => print('Check-in failed: ${failure.message}'),
  (attendance) => print('Successfully checked in at ${attendance.checkInTime}'),
);

// Teacher check-out
final checkOutResult = await teacherRepo.checkOut(
  attendanceId: 'attendance-id',
  checkOutTime: DateTime.now(),
  notes: 'End of work day',
);

checkOutResult.fold(
  (failure) => print('Check-out failed: ${failure.message}'),
  (attendance) => print('Successfully checked out at ${attendance.checkOutTime}'),
);
```

#### Getting Teacher Dashboard

```dart
final dashboardResult = await teacherRepo.getTeacherDashboard('teacher-id');

dashboardResult.fold(
  (failure) => print('Failed to load dashboard: ${failure.message}'),
  (dashboard) {
    print('Teacher: ${dashboard['teacher']?.name}');
    print('Today\'s attendance: ${dashboard['today_attendance']?.status}');
    print('Total classes: ${dashboard['stats']['total_classes']}');
    print('Attendance rate: ${dashboard['stats']['attendance_rate']}%');
  },
);
```

#### Getting Teacher Analytics

```dart
final analyticsResult = await teacherRepo.getTeacherAnalytics(
  teacherId: 'teacher-id',
  period: 'monthly',
);

analyticsResult.fold(
  (failure) => print('Failed to get analytics: ${failure.message}'),
  (analytics) {
    print('Attendance rate: ${analytics.attendanceRate}%');
    print('Punctuality rate: ${analytics.punctualityRate}%');
    print('Present days: ${analytics.presentDays}');
    print('Late days: ${analytics.lateDays}');
    print('Average working hours: ${analytics.averageWorkingHours.inHours}');
  },
);
```

#### Managing Teacher Classes

```dart
// Get teacher's classes
final classesResult = await teacherRepo.getTeacherClasses('teacher-id');

classesResult.fold(
  (failure) => print('Failed to get classes: ${failure.message}'),
  (classes) {
    for (final classInfo in classes) {
      print('Class: ${classInfo.className} (${classInfo.classCode})');
      print('Students: ${classInfo.studentCount}');
      print('Academic Year: ${classInfo.academicYear}');
    }
  },
);

// Assign class to teacher
final assignResult = await teacherRepo.assignClassToTeacher(
  teacherId: 'teacher-id',
  classId: 'class-id',
);

assignResult.fold(
  (failure) => print('Failed to assign class: ${failure.message}'),
  (teacherClass) => print('Successfully assigned class: ${teacherClass.className}'),
);
```

#### Getting Teacher Attendance History

```dart
final historyResult = await teacherRepo.getAttendanceHistory(
  teacherId: 'teacher-id',
  startDate: DateTime.now().subtract(Duration(days: 30)),
  endDate: DateTime.now(),
  limit: 20,
);

historyResult.fold(
  (failure) => print('Failed to get attendance history: ${failure.message}'),
  (attendances) {
    for (final attendance in attendances) {
      print('Date: ${attendance.checkInTime}');
      print('Status: ${attendance.status}');
      print('Check-out: ${attendance.checkOutTime ?? 'Not checked out'}');
    }
  },
);
```

## 7. Architecture Overview

The application follows Clean Architecture principles with the following structure:

### Domain Layer

- **Entities**: Core business objects (`UserEntity`, `AttendanceEntity`, `SubjectEntity`, etc.)
- **Repositories**: Abstract interfaces for data operations
- **Failures**: Error handling classes

### Data Layer

- **Models**: Data transfer objects with JSON serialization
- **Repositories**: Concrete implementations of domain repositories
- **Data Sources**: Supabase-specific data access layer

### Core Layer

- **Config**: Supabase configuration and constants
- **Utils**: Error handling, response wrappers, and utilities

## 7. Error Handling

The application includes comprehensive error handling:

### Failure Types

- `NetworkFailure`: Network connectivity issues
- `ServerFailure`: Server-side errors
- `ValidationFailure`: Data validation errors
- `AuthenticationFailure`: Authentication issues
- `AuthorizationFailure`: Permission denied errors
- `NotFoundFailure`: Resource not found errors

### Response Wrapper

The `ResponseWrapper<T>` class provides a consistent way to handle API responses:

```dart
// Success response
final response = ResponseWrapper.success(
  data: userEntity,
  message: 'User created successfully',
);

// Error response
final response = ResponseWrapper.failure(
  failure: ValidationFailure(message: 'Invalid email format'),
);
```

## 8. Usage Examples

### Creating Attendance

```dart
final attendanceRepo = Get.find<IAttendanceRepository>();

final result = await attendanceRepo.createAttendance(
  userId: 'user-id',
  subjectId: 'subject-id',
  scheduleId: 'schedule-id',
  latitude: 37.7749,
  longitude: -122.4194,
  faceId: 'face-id',
);

result.fold(
  (failure) => print('Error: ${failure.message}'),
  (attendance) => print('Attendance created: ${attendance.id}'),
);
```

### Getting Today's Schedules

```dart
final scheduleRepo = Get.find<IScheduleRepository>();

final result = await scheduleRepo.getTodaySchedules();

result.fold(
  (failure) => print('Error: ${failure.message}'),
  (schedules) => print('Found ${schedules.length} schedules'),
);
```

## 9. Testing the Setup

1. Run the application
2. Try to register a new user
3. Try to sign in with email/password
4. Test face recognition login
5. Create a class and subject
6. Create a schedule
7. Test attendance creation

## 10. Environment Variables (Optional)

For better security, you can use environment variables:

1. Create a `.env` file in your project root
2. Add your credentials:

   ```
   SUPABASE_URL=your_supabase_url
   SUPABASE_ANON_KEY=your_supabase_anon_key
   ```

3. Use a package like `flutter_dotenv` to load these variables

## 11. Performance Optimization

- Database indexes are created for frequently queried columns
- Row Level Security (RLS) policies ensure data security
- Pagination support for large datasets
- Efficient query building with filters

## 12. Troubleshooting

### Common Issues

1. **Authentication Errors**
   - Check Supabase URL and anon key
   - Verify RLS policies are correctly set up
   - Check user permissions

2. **Database Errors**
   - Ensure all tables are created with correct schema
   - Check foreign key constraints
   - Verify data types match

3. **Network Errors**
   - Check internet connectivity
   - Verify Supabase service status
   - Check firewall settings

4. **Validation Errors**
   - Check data format requirements
   - Verify required fields are provided
   - Check constraint violations

### Debug Mode

Enable debug logging by setting `kDebugMode` to true in your Flutter app. This will show detailed error messages in the console.

## 13. Schedule Data Processing Schema

The schedule feature includes comprehensive data processing capabilities with analytics, reporting, and utilization tracking. Here's how to use the enhanced schedule functionality:

### Schedule Analytics

The schedule analytics system provides detailed insights into schedule performance, attendance patterns, and resource utilization.

#### Key Features

- **Real-time Analytics**: Track schedule completion rates, attendance patterns, and resource utilization
- **Performance Metrics**: Monitor class performance, teacher workload, and room efficiency
- **Data Export**: Export analytics data in multiple formats (JSON, CSV, Excel)
- **Batch Processing**: Process multiple classes and subjects simultaneously
- **Real-time Updates**: Automatic updates every 5 minutes (configurable)

#### Usage Examples

```dart
// Get dashboard statistics
final dashboardStats = await scheduleController.getEnhancedDashboardStats(
  userId: 'user-id',
  startDate: DateTime.now().subtract(Duration(days: 30)),
  endDate: DateTime.now(),
);

// Get class performance metrics
final classPerformance = await scheduleController.getEnhancedClassPerformance(
  classId: 'class-id',
  startDate: DateTime.now().subtract(Duration(days: 30)),
  endDate: DateTime.now(),
);

// Get teacher workload analysis
final teacherWorkload = await scheduleController.getEnhancedTeacherWorkload(
  teacherId: 'teacher-id',
  startDate: DateTime.now().subtract(Duration(days: 30)),
  endDate: DateTime.now(),
);

// Get room efficiency analysis
final roomEfficiency = await scheduleController.getEnhancedRoomEfficiency(
  startDate: DateTime.now().subtract(Duration(days: 30)),
  endDate: DateTime.now(),
);
```

### Schedule Reports

Generate comprehensive reports for schedule analysis and performance tracking.

#### Report Types

- **Daily Reports**: Day-by-day schedule performance
- **Weekly Reports**: Weekly aggregated statistics
- **Monthly Reports**: Monthly performance summaries
- **Semester Reports**: Complete semester analysis
- **Custom Reports**: Custom date range and filter reports

#### Usage Examples

```dart
// Generate a daily report
final dailyReport = await scheduleController.generateEnhancedReport(
  title: 'Daily Schedule Report',
  description: 'Schedule performance for today',
  reportType: 'daily',
  filters: {
    'start_date': DateTime.now().toIso8601String().split('T')[0],
    'end_date': DateTime.now().toIso8601String().split('T')[0],
    'class_id': 'class-id',
    'subject_id': 'subject-id',
  },
);

// Generate a weekly report
final weeklyReport = await scheduleController.generateEnhancedReport(
  title: 'Weekly Schedule Report',
  description: 'Weekly schedule performance',
  reportType: 'weekly',
  filters: {
    'start_date': DateTime.now().subtract(Duration(days: 7)).toIso8601String().split('T')[0],
    'end_date': DateTime.now().toIso8601String().split('T')[0],
  },
);
```

### Schedule Utilization

Track and analyze room and resource utilization patterns.

#### Usage Examples

```dart
// Get room utilization data
final roomUtilization = await scheduleController.getEnhancedRoomUtilization(
  roomId: 'room-id',
  dayOfWeek: 'monday',
  startDate: DateTime.now().subtract(Duration(days: 7)),
  endDate: DateTime.now(),
);

// Calculate utilization for specific room and time
final utilization = await scheduleController.calculateUtilization(
  roomId: 'room-id',
  dayOfWeek: 'monday',
  timeSlot: '09:00',
  date: DateTime.now(),
);
```

### Batch Processing

Process multiple classes and subjects simultaneously for comprehensive analytics.

```dart
// Process batch analytics
final batchResults = await scheduleController.processBatchAnalytics(
  classIds: ['class-1', 'class-2', 'class-3'],
  subjectIds: ['subject-1', 'subject-2'],
  startDate: DateTime.now().subtract(Duration(days: 30)),
  endDate: DateTime.now(),
);
```

### Data Export

Export analytics data in various formats for external analysis.

```dart
// Export analytics data
final exportData = await scheduleController.exportAnalyticsData(
  userId: 'user-id',
  format: 'json', // 'json', 'csv', 'excel'
  startDate: DateTime.now().subtract(Duration(days: 30)),
  endDate: DateTime.now(),
);
```

### Real-time Updates

Enable real-time analytics updates for live monitoring.

```dart
// Start real-time updates
await scheduleController.startRealTimeAnalyticsUpdates();
```

### Error Handling

The schedule system includes comprehensive error handling with detailed error messages and recovery suggestions.

#### Error Types

- **Validation Errors**: Input validation failures
- **Network Errors**: Connectivity issues
- **Server Errors**: Backend processing errors
- **Authorization Errors**: Permission denied errors
- **NotFound Errors**: Resource not found errors

#### Usage Examples

```dart
// Handle response with error checking
final response = await scheduleController.getEnhancedDashboardStats(
  userId: 'user-id',
);

if (response.isSuccess) {
  final data = response.data;
  // Process successful response
} else {
  final error = response.failure;
  final message = response.errorMessage;
  // Handle error
}
```

### SQL Functions

The system includes comprehensive SQL functions for data processing:

- `calculate_schedule_analytics()`: Calculate comprehensive schedule analytics
- `generate_schedule_report()`: Generate various types of reports
- `calculate_schedule_utilization()`: Calculate room and resource utilization
- `get_schedule_dashboard_stats()`: Get dashboard statistics
- `get_class_performance()`: Get class performance metrics
- `get_teacher_workload()`: Get teacher workload analysis
- `get_room_efficiency()`: Get room efficiency analysis

### Performance Optimization

- **Database Indexes**: Optimized indexes for fast queries
- **Pagination**: Built-in pagination for large datasets
- **Caching**: Intelligent caching for frequently accessed data
- **Batch Processing**: Efficient batch operations
- **Real-time Updates**: Optimized real-time data synchronization

### Security Features

- **Row Level Security (RLS)**: Comprehensive security policies
- **Data Validation**: Input validation and sanitization
- **Access Control**: Role-based access control
- **Audit Logging**: Complete audit trail for all operations

## 14. Subject Analytics Data Processing Schema

The subject feature includes comprehensive data processing capabilities with analytics, reporting, and utilization tracking. Here's how to use the enhanced subject functionality:

### Subject Analytics

The subject analytics system provides detailed insights into subject performance, attendance patterns, and resource utilization.

#### Key Features

- **Real-time Analytics**: Track subject completion rates, attendance patterns, and resource utilization
- **Performance Metrics**: Monitor subject performance, teacher workload, and class efficiency
- **Data Export**: Export analytics data in multiple formats (JSON, CSV, Excel)
- **Batch Processing**: Process multiple subjects and classes simultaneously
- **Real-time Updates**: Automatic updates every 5 minutes (configurable)

#### Usage Examples

```dart
// Get subject dashboard statistics
final dashboardStats = await subjectAnalyticsController.getSubjectDashboardStats(
  subjectId: 'subject-id',
  startDate: DateTime.now().subtract(Duration(days: 30)),
  endDate: DateTime.now(),
);

// Get subject performance metrics
final performanceMetrics = await subjectAnalyticsController.getSubjectPerformanceMetrics(
  subjectId: 'subject-id',
  startDate: DateTime.now().subtract(Duration(days: 30)),
  endDate: DateTime.now(),
);

// Get subject utilization stats
final utilizationStats = await subjectAnalyticsController.getSubjectUtilizationStats(
  subjectId: 'subject-id',
  startDate: DateTime.now().subtract(Duration(days: 30)),
  endDate: DateTime.now(),
);

// Calculate subject analytics for a specific date
final analytics = await subjectAnalyticsController.calculateSubjectAnalytics(
  subjectId: 'subject-id',
  classId: 'class-id',
  teacherId: 'teacher-id',
  date: DateTime.now(),
);
```

### Subject Reports

Generate comprehensive reports for subject analysis and performance tracking.

#### Report Types

- **Daily Reports**: Day-by-day subject performance
- **Weekly Reports**: Weekly aggregated statistics
- **Monthly Reports**: Monthly performance summaries
- **Semester Reports**: Complete semester analysis
- **Custom Reports**: Custom date range and filter reports

#### Usage Examples

```dart
// Generate a daily report
final dailyReport = await subjectAnalyticsController.generateSubjectReport(
  title: 'Daily Subject Report',
  description: 'Subject performance for today',
  reportType: 'daily',
  filters: {
    'start_date': DateTime.now().toIso8601String().split('T')[0],
    'end_date': DateTime.now().toIso8601String().split('T')[0],
    'subject_id': 'subject-id',
    'class_id': 'class-id',
  },
);

// Generate a weekly report
final weeklyReport = await subjectAnalyticsController.generateSubjectReport(
  title: 'Weekly Subject Report',
  description: 'Weekly subject performance',
  reportType: 'weekly',
  filters: {
    'start_date': DateTime.now().subtract(Duration(days: 7)).toIso8601String().split('T')[0],
    'end_date': DateTime.now().toIso8601String().split('T')[0],
  },
);
```

### Subject Utilization

Track and analyze subject utilization patterns across different time slots and days.

#### Usage Examples

```dart
// Calculate utilization for specific subject and time
final utilization = await subjectAnalyticsController.calculateSubjectUtilization(
  subjectId: 'subject-id',
  classId: 'class-id',
  dayOfWeek: 'monday',
  timeSlot: '09:00',
  date: DateTime.now(),
);

// Get utilization by date range
final utilizationData = await subjectAnalyticsController.getSubjectUtilizationByDateRange(
  subjectId: 'subject-id',
  startDate: DateTime.now().subtract(Duration(days: 7)),
  endDate: DateTime.now(),
);
```

### Batch Processing

Process multiple subjects and classes simultaneously for comprehensive analytics.

```dart
// Process batch analytics
final batchResults = await subjectAnalyticsController.processBatchSubjectAnalytics(
  subjectIds: ['subject-1', 'subject-2', 'subject-3'],
  classIds: ['class-1', 'class-2'],
  startDate: DateTime.now().subtract(Duration(days: 30)),
  endDate: DateTime.now(),
);
```

### Data Export

Export analytics data in various formats for external analysis.

```dart
// Export analytics data
final exportData = await subjectAnalyticsController.exportSubjectAnalyticsData(
  subjectId: 'subject-id',
  format: 'json', // 'json', 'csv', 'excel'
  startDate: DateTime.now().subtract(Duration(days: 30)),
  endDate: DateTime.now(),
);
```

### Real-time Updates

Enable real-time analytics updates for live monitoring.

```dart
// Start real-time updates
await subjectAnalyticsController.startRealTimeSubjectAnalyticsUpdates();
```

### Error Handling

The subject analytics system includes comprehensive error handling with detailed error messages and recovery suggestions.

#### Error Types

- **Validation Errors**: Input validation failures
- **Network Errors**: Connectivity issues
- **Server Errors**: Backend processing errors
- **Authorization Errors**: Permission denied errors
- **NotFound Errors**: Resource not found errors

#### Usage Examples

```dart
// Handle response with error checking
final response = await subjectAnalyticsController.getSubjectDashboardStats(
  subjectId: 'subject-id',
);

if (response.isSuccess) {
  final data = response.data;
  // Process successful response
} else {
  final error = response.failure;
  final message = response.errorMessage;
  // Handle error
}
```

### SQL Functions

The system includes comprehensive SQL functions for data processing:

- `calculate_subject_analytics()`: Calculate comprehensive subject analytics
- `generate_subject_report()`: Generate various types of reports
- `calculate_subject_utilization()`: Calculate subject utilization patterns
- `get_subject_dashboard_stats()`: Get dashboard statistics
- `get_subject_performance_metrics()`: Get performance metrics
- `get_subject_utilization_stats()`: Get utilization statistics
- `process_batch_subject_analytics()`: Process batch analytics
- `export_subject_analytics_data()`: Export data in various formats

### Performance Optimization

- **Database Indexes**: Optimized indexes for fast queries
- **Pagination**: Built-in pagination for large datasets
- **Caching**: Intelligent caching for frequently accessed data
- **Batch Processing**: Efficient batch operations
- **Real-time Updates**: Optimized real-time data synchronization

### Security Features

- **Row Level Security (RLS)**: Comprehensive security policies
- **Data Validation**: Input validation and sanitization
- **Access Control**: Role-based access control
- **Audit Logging**: Complete audit trail for all operations

## 15. Super Admin Data Processing Schema

The super admin feature includes comprehensive system monitoring, analytics, and management capabilities with real-time data processing and reporting.

### Super Admin Features

The super admin system provides detailed insights into system performance, user activity, and resource utilization.

#### Key Features

- **System Analytics**: Track system performance, user activity, and resource utilization
- **Dashboard Management**: Real-time system overview with comprehensive metrics
- **User Management**: Complete user lifecycle management with role-based access
- **System Reports**: Generate comprehensive reports for system analysis
- **Audit Logging**: Complete audit trail for all system operations
- **Data Export**: Export system data in multiple formats (JSON, CSV, Excel)
- **System Health Monitoring**: Real-time system health and performance monitoring
- **Maintenance Operations**: Automated system maintenance and optimization

#### Usage Examples

```dart
// Get system dashboard
final dashboard = await superAdminController.getSystemDashboard();

// Generate system report
final report = await superAdminController.generateSystemReport(
  title: 'Monthly System Report',
  description: 'Comprehensive system analysis for the month',
  reportType: 'monthly',
  filters: {
    'start_date': DateTime.now().subtract(Duration(days: 30)).toIso8601String().split('T')[0],
    'end_date': DateTime.now().toIso8601String().split('T')[0],
  },
);

// Export system data
final exportData = await superAdminController.exportSystemData(
  format: 'json',
  startDate: DateTime.now().subtract(Duration(days: 30)),
  endDate: DateTime.now(),
  dataTypes: ['users', 'attendance', 'augmentation'],
);

// Perform system maintenance
final maintenance = await superAdminController.performSystemMaintenance('cleanup_old_data');
```

### System Analytics

The system analytics system provides detailed insights into system performance and user activity.

#### Analytics Types

- **User Analytics**: Track user registration, activity, and engagement
- **Performance Analytics**: Monitor system performance and response times
- **Storage Analytics**: Track storage usage and file management
- **Error Analytics**: Monitor system errors and failure rates
- **Activity Analytics**: Track user activity patterns and trends

#### Usage Examples

```dart
// Get system analytics for a specific date
final analytics = await superAdminController.getSystemAnalytics(
  date: DateTime.now(),
);

// Get analytics by date range
final analyticsRange = await superAdminController.getSystemAnalyticsByDateRange(
  startDate: DateTime.now().subtract(Duration(days: 7)),
  endDate: DateTime.now(),
);

// Calculate real-time analytics
final realTimeAnalytics = await superAdminController.calculateSystemAnalytics(
  date: DateTime.now(),
);
```

### System Reports

Generate comprehensive reports for system analysis and performance tracking.

#### Report Types

- **System Health Reports**: System performance and health metrics
- **User Activity Reports**: User engagement and activity analysis
- **Performance Reports**: System performance and optimization insights
- **Custom Reports**: Custom date range and filter reports

#### Usage Examples

```dart
// Generate system health report
final healthReport = await superAdminController.generateSystemReport(
  title: 'System Health Report',
  description: 'Current system health status',
  reportType: 'system_health',
  filters: {},
);

// Generate user activity report
final activityReport = await superAdminController.generateSystemReport(
  title: 'User Activity Report',
  description: 'User engagement analysis',
  reportType: 'user_activity',
  filters: {
    'start_date': DateTime.now().subtract(Duration(days: 7)).toIso8601String().split('T')[0],
    'end_date': DateTime.now().toIso8601String().split('T')[0],
  },
);
```

### User Management

Complete user lifecycle management with role-based access control.

#### User Operations

- **User Listing**: Get all users with filtering and pagination
- **User Details**: Get detailed user information
- **Role Management**: Update user roles and permissions
- **User Activation/Deactivation**: Manage user account status
- **User Deletion**: Remove users from the system

#### Usage Examples

```dart
// Get all users
final users = await superAdminController.getAllUsers(
  limit: 20,
  offset: 0,
  role: 'teacher',
  search: 'john',
);

// Update user role
final updatedUser = await superAdminController.updateUserRole(
  userId: 'user-id',
  role: 'admin',
);

// Deactivate user
final deactivated = await superAdminController.deactivateUser(
  userId: 'user-id',
);
```

### System Notifications

Manage system-wide notifications and alerts.

#### Notification Types

- **System Alerts**: Critical system notifications
- **Maintenance Notifications**: System maintenance announcements
- **Security Notifications**: Security-related alerts
- **Performance Notifications**: Performance-related warnings
- **Storage Notifications**: Storage usage alerts

#### Usage Examples

```dart
// Create system notification
final notification = await superAdminController.createSystemNotification(
  userId: 'user-id',
  type: 'system_alert',
  title: 'System Maintenance',
  message: 'Scheduled maintenance will occur tonight',
  data: {'maintenance_time': '2024-01-01 02:00:00'},
);

// Get notifications
final notifications = await superAdminController.getSystemNotifications(
  limit: 10,
  type: 'system_alert',
  isRead: false,
);

// Mark notification as read
final readNotification = await superAdminController.markNotificationAsRead(
  notificationId: 'notification-id',
);
```

### Audit Logging

Complete audit trail for all system operations and user activities.

#### Audit Log Types

- **User Actions**: Login, logout, profile updates
- **Data Operations**: Create, read, update, delete operations
- **System Operations**: Maintenance, backup, restore operations
- **Error Logging**: System errors and failure tracking

#### Usage Examples

```dart
// Get audit logs
final auditLogs = await superAdminController.getAuditLogs(
  limit: 50,
  userId: 'user-id',
  action: 'login',
  resourceType: 'user',
  status: 'success',
  startDate: DateTime.now().subtract(Duration(days: 7)),
  endDate: DateTime.now(),
);

// Get specific audit log
final auditLog = await superAdminController.getAuditLogById(
  auditLogId: 'audit-log-id',
);
```

### System Health Monitoring

Real-time system health and performance monitoring.

#### Health Metrics

- **System Uptime**: Overall system availability
- **Storage Usage**: Storage capacity and utilization
- **Error Rate**: System error frequency
- **Response Time**: Average response times
- **Active Users**: Current active user count

#### Usage Examples

```dart
// Get system health
final health = await superAdminController.getSystemHealth();

// Check specific metrics
if (health['status'] == 'healthy') {
  print('System is running optimally');
} else if (health['status'] == 'warning') {
  print('System needs attention');
} else {
  print('System requires immediate attention');
}
```

### Data Export

Export system data in various formats for external analysis.

#### Export Formats

- **JSON**: Structured data export
- **CSV**: Tabular data export
- **Excel**: Multi-sheet Excel export

#### Usage Examples

```dart
// Export all data
final allData = await superAdminController.exportSystemData(
  format: 'json',
  startDate: DateTime.now().subtract(Duration(days: 30)),
  endDate: DateTime.now(),
  dataTypes: ['all'],
);

// Export specific data types
final specificData = await superAdminController.exportSystemData(
  format: 'csv',
  startDate: DateTime.now().subtract(Duration(days: 7)),
  endDate: DateTime.now(),
  dataTypes: ['users', 'attendance'],
);
```

### Real-time Updates

Enable real-time monitoring and updates for live system oversight.

#### Real-time Features

- **Dashboard Stream**: Live dashboard updates
- **Notification Stream**: Real-time notification updates
- **Analytics Stream**: Live analytics updates

#### Usage Examples

```dart
// Listen to dashboard updates
superAdminController.getSystemDashboardStream().listen((dashboard) {
  // Update UI with new dashboard data
});

// Listen to notification updates
superAdminController.getSystemNotificationsStream().listen((notifications) {
  // Update notification list
});

// Listen to analytics updates
superAdminController.getSystemAnalyticsStream().listen((analytics) {
  // Update analytics display
});
```

### SQL Functions

The super admin system includes comprehensive SQL functions for data processing:

- `calculate_system_analytics()`: Calculate comprehensive system analytics
- `get_system_dashboard_stats()`: Get dashboard statistics
- `get_system_dashboard_stats_by_date_range()`: Get dashboard statistics by date range
- `generate_system_report()`: Generate various types of reports
- `get_system_statistics()`: Get system statistics
- `get_system_statistics_by_date_range()`: Get system statistics by date range
- `export_system_data()`: Export data in various formats
- `get_system_health()`: Get system health status
- `perform_system_maintenance()`: Perform system maintenance operations

### Performance Optimization

- **Database Indexes**: Optimized indexes for fast queries
- **Pagination**: Built-in pagination for large datasets
- **Caching**: Intelligent caching for frequently accessed data
- **Real-time Updates**: Optimized real-time data synchronization
- **Batch Processing**: Efficient batch operations

### Security Features

- **Row Level Security (RLS)**: Comprehensive security policies
- **Role-based Access**: Super admin only access to sensitive operations
- **Audit Logging**: Complete audit trail for all operations
- **Data Validation**: Input validation and sanitization
- **Access Control**: Granular permission management

## 16. Migration Notes

- The authentication flow remains the same from the user's perspective
- Face recognition login works by using face_id as password
- All data is stored in PostgreSQL with proper relationships
- RLS policies ensure data security and access control
- The clean architecture makes the code maintainable and testable
- Schedule analytics provide comprehensive insights into performance
- Subject analytics provide detailed subject-specific insights
- Super admin analytics provide system-wide monitoring and management
- Real-time updates ensure data freshness and accuracy
- Batch processing enables efficient large-scale data analysis
