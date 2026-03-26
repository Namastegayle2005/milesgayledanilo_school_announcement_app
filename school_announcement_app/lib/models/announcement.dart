class Announcement {
  String title;
  String description;
  DateTime date;
  bool isUrgent;

  Announcement({
    required this.title,
    required this.description,
    required this.date,
    this.isUrgent = false,
  });
}