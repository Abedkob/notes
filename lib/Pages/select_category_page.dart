import 'package:flutter/material.dart';
import 'package:front_end_proj/widgets/add_category_dialog.dart';
import '../models/note.dart';
import '../models/category.dart';
import 'agenda_manager_page.dart';
import '../widgets/add_category_dialog.dart';

class NewNotePage extends StatefulWidget {
  final Note note;
  final Function(Note)? onNoteAdded;

  const NewNotePage({
    Key? key,
    required this.note,
    this.onNoteAdded,
  }) : super(key: key);

  @override
  State<NewNotePage> createState() => _NewNotePageState();
}

class _NewNotePageState extends State<NewNotePage> {
  List<Category> categories = [
    Category(name: "Work", items: [], notes: []),
    Category(name: "Personal", items: [], notes: []),
    Category(name: "Ideas", items: [], notes: []),
  ];

  // Define colors for each category
  final Map<String, List<Color>> categoryColors = {
    "Work": [const Color(0xFF14B8A6), const Color(0xFF0F766E)], // Teal colors
    "Personal": [const Color(0xFFDC2626), const Color(0xFF991B1B)], // Red colors
    "Ideas": [const Color(0xFF7C3AED), const Color(0xFF5B21B6)], // Purple colors
  };

  void _assignToCategory(Category category) {
    setState(() {
      final updatedCategory = Category(
        name: category.name,
        items: category.items,
        notes: [...category.notes, widget.note],
        isExpanded: category.isExpanded,
      );
      categories = categories.map((c) =>
      c.name == category.name ? updatedCategory : c).toList();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Note assigned to ${category.name}'),
        backgroundColor: const Color(0xFF14B8A6),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );

    // Navigate to AgendaManagerPage after a delay (to let user see the SnackBar)
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => AgendaManagerPage(
            category: category, // Use the updated category if needed
          ),
        ),
      );
    });
  }

  void _showAddCategoryDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AddCategoryDialog(
          onCategoryAdded: (String categoryName) {
            setState(() {
              categories.add(Category(
                name: categoryName,
                items: [],
                notes: [],
              ));
            });
          },
        );
      },
    );
  }

  Color _getCategoryColor(String categoryName, bool isDark) {
    final colors = categoryColors[categoryName] ??
        [const Color(0xFF6B7280), const Color(0xFF4B5563)]; // Default gray
    return isDark ? colors[1] : colors[0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1F1F1F), // Dark background matching the image
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          child: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
              size: 20,
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: const Text(
          'New Note',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
        actions: [
          if (widget.onNoteAdded != null)
            Container(
              margin: const EdgeInsets.only(right: 16),
              child: TextButton(
                onPressed: () {
                  widget.onNoteAdded!(widget.note);
                  Navigator.pop(context);
                },
                child: const Text(
                  'SAVE',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Create New Category Button
            Container(
              width: double.infinity,
              height: 56,
              margin: const EdgeInsets.only(bottom: 25),
              child: OutlinedButton(
                onPressed: _showAddCategoryDialog,
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  side: const BorderSide(
                    color: Colors.white,
                    width: 2,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
                child: const Text(
                  'Create New Category',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            // Categories List
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final primaryColor = _getCategoryColor(category.name, false);
                final darkColor = _getCategoryColor(category.name, true);

                return Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          category.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            height: 48,
                            child: ElevatedButton(
                              onPressed: () => _assignToCategory(category),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: darkColor,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 12,
                                ),
                              ),
                              child: const Text(
                                'Assign To This Category',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            // Bottom spacing
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
