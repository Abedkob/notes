import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/category.dart';
import '../models/note.dart';
import 'add_note_page.dart';

class AgendaManagerPage extends StatefulWidget {
  final Category category;

  const AgendaManagerPage({
    Key? key,
    required this.category,
  }) : super(key: key);

  @override
  State<AgendaManagerPage> createState() => _AgendaManagerPageState();
}

class _AgendaManagerPageState extends State<AgendaManagerPage> {
  late List<Note> notes;
  final TextEditingController _searchController = TextEditingController();
  List<Note> _filteredNotes = [];

  @override
  void initState() {
    super.initState();
    // Initialize with mock data based on category
    notes = _getMockNotes();
    _filteredNotes = notes;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Note> _getMockNotes() {
    if (widget.category.name == 'Work') {
      return [
        Note(
          title: 'UI Audit Summary',
          description: 'Found 7 UX issues in the onboarding flow...',
          date: null
        ),
        Note(
          title: 'UI Audit Summary',
          description: 'Found 7 UX issues in the onboarding flow...',
          date: DateTime.now().add(const Duration(days: 1)).copyWith(hour: 8, minute: 0),
          reminder: false,
        ),
        Note(
          title: 'UI Audit Summary',
          description: 'Found 7 UX issues in the onboarding flow...',
          date: DateTime.now().add(const Duration(days: 1)).copyWith(hour: 8, minute: 0),
          reminder: true,
        ),
        Note(
          title: 'Client Feedback Report',
          description: 'Client liked the design direction but request...',
          date: DateTime.now().add(const Duration(days: 1)).copyWith(hour: 8, minute: 0),
          reminder: true,
        ),
      ];
    } else {
      return [
        Note(
          title: 'Trip Plan for August',
          description: 'Planning vacation itinerary for summer trip...',
          date: DateTime.now().add(const Duration(days: 2)).copyWith(hour: 10, minute: 0),
          reminder: false,
        ),
        Note(
          title: 'Workout Routine',
          description: 'New fitness plan starting next week...',
          date: DateTime.now().add(const Duration(days: 1)).copyWith(hour: 6, minute: 30),
          reminder: false,
        ),
      ];
    }
  }

  void _navigateToAddNote() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddNotePage(
          onNoteAdded: (Note note) {
            setState(() {
              notes.add(note);
              _filteredNotes = notes;
            });
          },
        ),
      ),
    );
  }

  void _onNotePressed(Note note) {
    // Handle note press - you can navigate to note details or mark as complete
    print('Note pressed: ${note.title}');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Pressed: ${note.title}'),
        backgroundColor: const Color(0xFF1F1F1F),
      ),
    );
  }

  void _openTwitter() {
    print('Opening Twitter...');
  }

  void _filterNotes(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredNotes = notes;
      } else {
        _filteredNotes = notes
            .where((note) =>
        note.title.toLowerCase().contains(query.toLowerCase()) ||
            note.description.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  String _formatDateTime(DateTime? dateTime) {
    if (dateTime == null) return '';

    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final noteDate = DateTime(dateTime.year, dateTime.month, dateTime.day);

    String dayText;
    if (noteDate.isAtSameMomentAs(DateTime(now.year, now.month, now.day))) {
      dayText = 'Today';
    } else if (noteDate.isAtSameMomentAs(tomorrow)) {
      dayText = 'Tomorrow';
    } else {
      dayText = '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }

    final hour = dateTime.hour;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$dayText, $hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1F1F1F),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 50,
                        decoration: BoxDecoration(
                          color: const Color(0xFF374151),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: IconButton(
                          alignment: Alignment.center,
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(
                            Icons.arrow_back_ios,
                            color: Colors.white,
                            size: 25,
                          ),
                          padding: const EdgeInsets.fromLTRB(3, 0, 0, 0),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        widget.category.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: _openTwitter,
                    icon: const Icon(
                      Icons.alternate_email,
                      color: Colors.white,
                      size: 36,
                    ),
                    padding: const EdgeInsets.all(12),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Search Bar
              Container(
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF2A2A2A),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: _filterNotes,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                  decoration: const InputDecoration(
                    hintText: 'Search',
                    hintStyle: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.grey,
                      size: 20,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Notes Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Notes',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: _navigateToAddNote,
                    icon: const Icon(Icons.add, color: Colors.white, size: 24),
                    label: const Text(
                      'New',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1F1F1F),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Notes Grid
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: _filteredNotes.length,
                  itemBuilder: (context, index) {
                    final note = _filteredNotes[index];
                    return GestureDetector(
                      onTap: () => _onNotePressed(note),
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: const Color(0xFF2A2A2A),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Title
                              Text(
                                note.title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 12),

                              // Description
                              Expanded(
                                child: Text(
                                  note.description,
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 14,
                                    height: 1.4,
                                  ),
                                  maxLines: 4,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),

                              // Date with Clock Icon
                              if (note.date != null) ...[
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Icon(
                                      note.reminder
                                          ? Icons.notifications_active
                                          : Icons.access_time,
                                      color: Colors.grey,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        _formatDateTime(note.date),
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 12,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}