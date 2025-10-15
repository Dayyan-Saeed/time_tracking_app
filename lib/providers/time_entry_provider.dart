import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/project.dart';
import '../models/task.dart';
import '../models/time_entry.dart';

class TimeEntryProvider extends ChangeNotifier {
  List<Project> _projects = [];
  List<Task> _tasks = [];
  List<TimeEntry> _timeEntries = [];

  List<Project> get projects => List.unmodifiable(_projects);
  List<Task> get tasks => List.unmodifiable(_tasks);
  List<TimeEntry> get timeEntries => List.unmodifiable(_timeEntries);

  TimeEntryProvider() {
    _loadData();
    _initializeDefaultData();
  }

  // Initialize with some default data
  void _initializeDefaultData() {
    if (_projects.isEmpty) {
      _projects.addAll([
        Project(id: '1', name: 'Project Alpha', isDefault: false),
        Project(id: '2', name: 'Project Beta', isDefault: false),
        Project(id: '3', name: 'Project Gamma', isDefault: false),
      ]);
    }

    if (_tasks.isEmpty) {
      _tasks.addAll([
        Task(id: '1', name: 'Task A'),
        Task(id: '2', name: 'Task B'),
        Task(id: '3', name: 'Task C'),
      ]);
    }

    _saveData();
  }

  // Add a new project
  void addProject(String name) {
    final project = Project(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
    );
    _projects.add(project);
    _saveData();
    notifyListeners();
  }

  // Delete a project
  void deleteProject(Project project) {
    _projects.remove(project);
    // Also remove associated time entries
    _timeEntries.removeWhere((entry) => entry.projectId == project.id);
    _saveData();
    notifyListeners();
  }

  // Add a new task
  void addTask(String name) {
    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
    );
    _tasks.add(task);
    _saveData();
    notifyListeners();
  }

  // Delete a task
  void deleteTask(Task task) {
    _tasks.remove(task);
    // Also remove associated time entries
    _timeEntries.removeWhere((entry) => entry.taskId == task.id);
    _saveData();
    notifyListeners();
  }

  // Add a new time entry
  void addTimeEntry({
    required String projectId,
    required String taskId,
    required DateTime date,
    required double totalTime,
    required String notes,
  }) {
    final project = _projects.firstWhere((p) => p.id == projectId);
    final task = _tasks.firstWhere((t) => t.id == taskId);

    final timeEntry = TimeEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      projectId: projectId,
      taskId: taskId,
      project: project.name,
      task: task.name,
      date: date,
      totalTime: totalTime,
      notes: notes,
    );

    _timeEntries.add(timeEntry);
    _saveData();
    notifyListeners();
  }

  // Delete a time entry
  void deleteTimeEntry(TimeEntry entry) {
    _timeEntries.remove(entry);
    _saveData();
    notifyListeners();
  }

  // Get time entries grouped by project
  Map<String, List<TimeEntry>> get timeEntriesGroupedByProject {
    final Map<String, List<TimeEntry>> grouped = {};
    for (var entry in _timeEntries) {
      grouped.putIfAbsent(entry.project, () => []).add(entry);
    }
    return grouped;
  }

  // Save data to local storage
  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    
    final projectsJson = _projects.map((p) => p.toJson()).toList();
    final tasksJson = _tasks.map((t) => t.toJson()).toList();
    final entriesJson = _timeEntries.map((e) => e.toJson()).toList();

    await prefs.setString('projects', jsonEncode(projectsJson));
    await prefs.setString('tasks', jsonEncode(tasksJson));
    await prefs.setString('timeEntries', jsonEncode(entriesJson));
  }

  // Load data from local storage
  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();

    // Load projects
    final projectsString = prefs.getString('projects');
    if (projectsString != null) {
      final projectsJson = jsonDecode(projectsString) as List;
      _projects = projectsJson.map((json) => Project.fromJson(json)).toList();
    }

    // Load tasks
    final tasksString = prefs.getString('tasks');
    if (tasksString != null) {
      final tasksJson = jsonDecode(tasksString) as List;
      _tasks = tasksJson.map((json) => Task.fromJson(json)).toList();
    }

    // Load time entries
    final entriesString = prefs.getString('timeEntries');
    if (entriesString != null) {
      final entriesJson = jsonDecode(entriesString) as List;
      _timeEntries = entriesJson.map((json) => TimeEntry.fromJson(json)).toList();
    }

    notifyListeners();
  }
}
