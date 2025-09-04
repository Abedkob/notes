import 'package:flutter/material.dart';
import 'package:front_end_proj/Pages/home_page.dart';
import 'package:front_end_proj/Pages/select_category_page.dart';
import '../models/note.dart';
import '../models/category.dart';
class AddNotePage extends StatefulWidget {
  final Function(Note) onNoteAdded;

  const AddNotePage({Key? key, required this.onNoteAdded}) : super(key: key);

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  DateTime? _selectedDate;
  bool _hasReminder = false;
  Category? selectedCategory;
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Colors.teal,
              onPrimary: Colors.white,
              surface: Colors.black,
              onSurface: Colors.white,
            ),
            dialogBackgroundColor: Colors.black,
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _hasReminder = true;
      });
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1F1F1F), // Changed to match the image
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0), // Keep original padding
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Left section: Back button + Title
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          if (Navigator.canPop(context)) {
                            Navigator.pop(context);
                          } else {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => HomePage()), // ← Replace with your actual home widget
                            );
                          }
                          print("Back button pressed");
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF374151),
                          padding: const EdgeInsets.all(8),
                          shape: const CircleBorder(),
                          elevation: 0,
                        ),
                        child: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 18),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'New Note',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  // Right section: Next button - Updated styling to match image
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextButton(
                      onPressed: () {
                        // Validate title
                        if (_titleController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Title cannot be empty'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                          return;
                        }
                        // Create the note object
                        final newNote = Note(
                          title: _titleController.text,
                          description: _descriptionController.text,
                          date: _selectedDate,
                          reminder: _selectedDate != null, // Reminder exists only if date is set
                        );
                        // Navigate to new page
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NewNotePage(
                              note: newNote,
                            ),
                            fullscreenDialog: true,
                          ),
                        );
                      },
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        'Next',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Title field - Keep exactly as original
              TextField(
                controller: _titleController,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                decoration: const InputDecoration(
                  hintText: 'Title',
                  hintStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  border: InputBorder.none,
                ),
              ),
              const SizedBox(height: 10),
              // Description field that grows - Keep exactly as original
              TextField(
                controller: _descriptionController,
                style: const TextStyle(color: Colors.white, fontSize: 16),
                keyboardType: TextInputType.multiline,
                maxLines: null, // ← this makes it grow
                decoration: const InputDecoration(
                  hintText: 'Descrption ',
                  hintStyle: TextStyle(color: Colors.white70, fontSize: 16),
                  border: InputBorder.none,
                ),
              ),
              const SizedBox(height: 16),
              // Reminder row placed directly under the description - Keep exactly as original
              Container(
                width: 160,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        _hasReminder
                            ? Icons.notifications_active
                            : Icons.notifications_none,
                        color: _hasReminder ? Colors.teal : Colors.grey,
                      ),
                      onPressed: () => _selectDate(context),
                    ),
                    GestureDetector(
                      onTap: () => _selectDate(context),
                      child: Text(
                        _hasReminder && _selectedDate != null
                            ? '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'
                            : 'Set a reminder',
                        style: TextStyle(
                          color: _hasReminder ? Colors.teal : Colors.grey[400],
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40), // spacing at the bottom
            ],
          ),
        ),
      ),
    );
  }
}
