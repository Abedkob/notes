import 'note.dart';

class Category {
  final String name;
  final List<String> items; // Keep for backward compatibility
  final List<Note> notes; // New notes array
  bool isExpanded;

  Category({
    required this.name,
    required this.items,
    this.notes = const [],
    this.isExpanded = false,
  });
}