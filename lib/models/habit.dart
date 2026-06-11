class Habit {
  final int id;
  final String title;
  int completedDays;

  Habit({
    required this.id,
    required this.title,
    this.completedDays = 0,
  });
}
