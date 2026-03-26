
import 'package:flutter/material.dart';
import '../models/announcement.dart';
import 'add_edit_announcement_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Announcement> _announcements = [];

  void _addAnnouncement() async {
    final newAnnouncement = await Navigator.of(context).pushNamed('/add_edit_announcement');

    if (newAnnouncement != null && newAnnouncement is Announcement) {
      setState(() {
        _announcements.add(newAnnouncement);
      });
    }
  }

  void _editAnnouncement(int index) async {
    final updatedAnnouncement = await Navigator.of(context).pushNamed(
      '/add_edit_announcement',
      arguments: _announcements[index],
    );

    if (updatedAnnouncement != null && updatedAnnouncement is Announcement) {
      setState(() {
        _announcements[index] = updatedAnnouncement;
      });
    }
  }

  void _deleteAnnouncement(int index) {
    setState(() {
      _announcements.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Announcements',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              child: _announcements.isEmpty
                  ? const Center(
                      child: Text('No announcements yet'),
                    )
                  : ListView.builder(
                      itemCount: _announcements.length,
                      itemBuilder: (context, index) {
                        final announcement = _announcements[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 16.0, vertical: 8.0),
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          color: announcement.isUrgent
                              ? Theme.of(context).colorScheme.errorContainer
                              : null, // Use default card color from the theme
                          child: ListTile(
                            leading: const Icon(Icons.campaign),
                            title: Text(
                              announcement.title,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(announcement.description),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(Icons.calendar_today, size: 14),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${announcement.date.day}/${announcement.date.month}/${announcement.date.year}',
                                    ),
                                    const SizedBox(width: 16),
                                    const Icon(Icons.access_time, size: 14),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${announcement.date.hour}:${announcement.date.minute}',
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit),
                                  onPressed: () => _editAnnouncement(index),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete),
                                  onPressed: () => _deleteAnnouncement(index),
                                ),
                              ],
                            ),
                            isThreeLine: true,
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addAnnouncement,
        child: const Icon(Icons.add),
      ),
    );
  }
}