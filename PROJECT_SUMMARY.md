# Time Tracking App - Project Summary

## Overview
A Flutter-based time tracking application that allows users to monitor time spent on different tasks and projects. The app uses local storage (SharedPreferences) to persist data across sessions.

## Features Implemented ✅

### 1. **View Time Entries**
- ✅ Display all time entries in a list view
- ✅ Show entries grouped by projects with expandable tiles
- ✅ Display time, project, task, date, and notes for each entry
- ✅ Empty state with helpful message when no entries exist

### 2. **Add Time Entries**
- ✅ Form to add new time entries with:
  - Project selection (dropdown)
  - Task selection (dropdown)
  - Date picker
  - Total time input (in hours)
  - Notes field (optional)
- ✅ Input validation
- ✅ Success feedback with SnackBar

### 3. **Local Storage**
- ✅ All data persists across app sessions using SharedPreferences
- ✅ Automatic data saving when entries, projects, or tasks are modified
- ✅ Automatic data loading on app startup
- ✅ Default sample data (3 projects, 3 tasks) initialized on first launch

### 4. **Grouped by Projects**
- ✅ Tab view to switch between "All Entries" and "Grouped by Projects"
- ✅ Expandable project cards showing:
  - Total hours per project
  - Individual task entries within each project
  - Entry details (task name, notes, hours)

### 5. **Delete Time Entries**
- ✅ Long-press on entry to delete
- ✅ Confirmation dialog before deletion
- ✅ Data immediately updated and persisted

### 6. **Project Management**
- ✅ Dedicated screen accessible from drawer menu
- ✅ Add new projects with dialog
- ✅ Delete projects (with associated time entries)
- ✅ Delete confirmation dialog
- ✅ Pre-populated with sample projects (Project Alpha, Beta, Gamma)

### 7. **Task Management**
- ✅ Dedicated screen accessible from drawer menu
- ✅ Add new tasks with dialog
- ✅ Delete tasks (with associated time entries)
- ✅ Delete confirmation dialog
- ✅ Pre-populated with sample tasks (Task A, B, C)

## Technical Implementation

### Architecture
- **State Management**: Provider pattern with `ChangeNotifier`
- **Local Storage**: SharedPreferences for JSON serialization
- **Navigation**: Named routes + MaterialPageRoute

### Project Structure
```
lib/
├── main.dart                          # App entry point
├── models/
│   ├── project.dart                   # Project model
│   ├── task.dart                      # Task model
│   └── time_entry.dart                # TimeEntry model
├── providers/
│   └── time_entry_provider.dart       # State management + local storage
└── screens/
    ├── home_screen.dart               # Main screen with tabs
    ├── add_entry_screen.dart          # Add time entry form
    ├── project_management_screen.dart # Manage projects
    └── task_management_screen.dart    # Manage tasks
```

### Dependencies Used
- `provider: ^6.1.1` - State management
- `shared_preferences: ^2.2.2` - Local storage
- `intl: ^0.19.0` - Date formatting
- `collection: ^1.18.0` - Collection utilities

### Models

#### Project
```dart
class Project {
  final String id;
  final String name;
  final bool isDefault;
}
```

#### Task
```dart
class Task {
  final String id;
  final String name;
}
```

#### TimeEntry
```dart
class TimeEntry {
  final String id;
  final String projectId;
  final String taskId;
  final String project;
  final String task;
  final DateTime date;
  final double totalTime;
  final String notes;
}
```

### Key Features of TimeEntryProvider

1. **Data Management**
   - `addProject(String name)` - Add new project
   - `deleteProject(Project project)` - Delete project and associated entries
   - `addTask(String name)` - Add new task
   - `deleteTask(Task task)` - Delete task and associated entries
   - `addTimeEntry(...)` - Add new time entry
   - `deleteTimeEntry(TimeEntry entry)` - Delete time entry

2. **Data Persistence**
   - `_saveData()` - Serializes and saves all data to SharedPreferences
   - `_loadData()` - Loads and deserializes data on app start
   - Automatic JSON conversion for all models

3. **Computed Properties**
   - `timeEntriesGroupedByProject` - Groups entries by project name

## User Stories Completed ✅

1. ✅ **View time entries** - "I want to view a list of time spent on different tasks"
2. ✅ **Add detailed entries** - "I want to add time tracking entries with project, task, time, date, and notes"
3. ✅ **Local persistence** - "I want my entries saved locally to preserve them across app sessions"
4. ✅ **Group by projects** - "I want to group my time by projects"
5. ✅ **Delete entries** - "I want to delete time entries"
6. ✅ **Manage projects and tasks** - "I want to manage projects and tasks in app settings"

## UI/UX Features

- **Material Design** with teal color scheme
- **Drawer navigation** for accessing Projects and Tasks management
- **Tab navigation** for switching between All Entries and Grouped views
- **FloatingActionButton** for quick access to add entries
- **Empty states** with helpful messages
- **Confirmation dialogs** for destructive actions
- **Success feedback** with SnackBars
- **Expandable tiles** for grouped project view
- **Date picker** for selecting entry dates
- **Card-based layouts** for better visual organization

## Sample Data

The app initializes with sample data on first launch:

**Projects:**
- Project Alpha
- Project Beta
- Project Gamma

**Tasks:**
- Task A
- Task B
- Task C

## How to Use

1. **Add a Time Entry:**
   - Tap the yellow "+" button
   - Select a project and task
   - Choose a date
   - Enter hours worked
   - Add optional notes
   - Tap "Save Time Entry"

2. **View Entries:**
   - "All Entries" tab shows chronological list
   - "Grouped by Projects" tab shows entries organized by project
   - Long-press any entry to delete it

3. **Manage Projects:**
   - Open drawer menu (hamburger icon)
   - Tap "Projects"
   - Tap "+" to add new project
   - Tap trash icon to delete project

4. **Manage Tasks:**
   - Open drawer menu
   - Tap "Tasks"
   - Tap "+" to add new task
   - Tap trash icon to delete task

## Data Storage

All data is stored locally in SharedPreferences with three keys:
- `projects` - JSON array of all projects
- `tasks` - JSON array of all tasks
- `timeEntries` - JSON array of all time entries

This ensures:
- ✅ Data persists when app is closed
- ✅ Data survives app restarts
- ✅ Works completely offline
- ✅ Fast read/write operations

## Testing the App

To verify local storage is working:
1. Add some time entries
2. Close the app completely
3. Reopen the app
4. Verify all entries are still present

## Future Enhancements (Optional)

- Export data to CSV/PDF
- Time tracking statistics and charts
- Calendar view for entries
- Timer functionality for real-time tracking
- Search and filter capabilities
- Dark mode support
- Categories for projects
- Backup/restore functionality

## Conclusion

This Time Tracking App successfully implements all required features from the project specification, including local data persistence, CRUD operations for projects/tasks/entries, and a user-friendly Material Design interface. The app is ready for use and can be extended with additional features as needed.
