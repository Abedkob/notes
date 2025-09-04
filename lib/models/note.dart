class Note {
  final String title;
  final String description;
  final DateTime? date;
  final bool reminder;

  Note({
    required this.title,
    required this.description,
    required this.date,
    this.reminder = false, // Default to false if not specified
  });
}