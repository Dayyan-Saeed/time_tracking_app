import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/time_entry_provider.dart';
import '../models/time_entry.dart';
import 'add_entry_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TimeEntryProvider>(
      builder: (context, provider, child) {
        final entries = provider.timeEntries;
        final grouped = provider.timeEntriesGroupedByProject;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Time Tracking'),
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            bottom: TabBar(
              controller: _tabController,
              indicatorColor: Colors.white,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              tabs: const [
                Tab(text: 'All Entries'),
                Tab(text: 'Grouped by Projects'),
              ],
            ),
          ),
          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                const DrawerHeader(
                  decoration: BoxDecoration(
                    color: Colors.teal,
                  ),
                  child: Text(
                    'Menu',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.folder),
                  title: const Text('Projects'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/projects');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.task),
                  title: const Text('Tasks'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/tasks');
                  },
                ),
              ],
            ),
          ),
          body: TabBarView(
            controller: _tabController,
            children: [
              // All Entries Tab
              _buildAllEntriesTab(entries, provider),
              // Grouped by Projects Tab
              _buildGroupedEntriesTab(grouped),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            backgroundColor: Colors.amber,
            child: const Icon(Icons.add, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddEntryScreen()),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildAllEntriesTab(List<TimeEntry> entries, TimeEntryProvider provider) {
    if (entries.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.access_time,
              size: 64,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'No time entries yet!',
              style: TextStyle(
                fontSize: 20,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Tap the + button to add your first entry.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: entries.length,
      itemBuilder: (context, index) {
        final entry = entries[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 4.0),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.teal,
              child: Text(
                entry.totalTime.toString(),
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
            title: Text('${entry.project} - ${entry.task}'),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.notes.isNotEmpty ? entry.notes : 'No notes'),
                Text(
                  DateFormat('MMM dd, yyyy').format(entry.date),
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            trailing: Text(
              '${entry.totalTime}h',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            onLongPress: () {
              _showDeleteConfirmation(context, entry, provider);
            },
          ),
        );
      },
    );
  }

  Widget _buildGroupedEntriesTab(Map<String, List<TimeEntry>> grouped) {
    if (grouped.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.folder_open,
              size: 64,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'No projects yet!',
              style: TextStyle(
                fontSize: 20,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(8.0),
      children: grouped.entries.map((entry) {
        final projectName = entry.key;
        final projectEntries = entry.value;
        final totalHours = projectEntries.fold<double>(
          0.0,
          (sum, item) => sum + item.totalTime,
        );

        return Card(
          margin: const EdgeInsets.symmetric(vertical: 4.0),
          child: ExpansionTile(
            leading: CircleAvatar(
              backgroundColor: Colors.teal,
              child: Text(
                totalHours.toStringAsFixed(1),
                style: const TextStyle(color: Colors.white, fontSize: 10),
              ),
            ),
            title: Text(
              projectName,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Total: ${totalHours.toStringAsFixed(1)} hours'),
            children: projectEntries.map((timeEntry) {
              return ListTile(
                contentPadding: const EdgeInsets.only(left: 32.0, right: 16.0),
                title: Text(timeEntry.task),
                subtitle: Text(
                  timeEntry.notes.isNotEmpty ? timeEntry.notes : 'No notes',
                ),
                trailing: Text('${timeEntry.totalTime}h'),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }

  void _showDeleteConfirmation(BuildContext context, TimeEntry entry, TimeEntryProvider provider) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Entry'),
          content: const Text('Are you sure you want to delete this time entry?'),
          actions: [
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Delete'),
              onPressed: () {
                provider.deleteTimeEntry(entry);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
