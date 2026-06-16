import '../models/habit.dart';

class HabitService {
  final List<Habit> _habits = [];
  List<Habit> getHabits() => _habits;
  
  int _currentId = 0;

  void addHabit(String title) {
    final habit = Habit(
      id: _currentId++,
      title: title,
    );

    _habits.add(habit);
  }

  Habit? getHabitById(int id) {
    try {
      return _habits.firstWhere((h) => h.id == id);
    } catch (e) {
      return null;
    }
  }

  void incrementHabit(int id) {
    final habit = getHabitById(id);
    if (habit != null) {
      habit.completedDays++;
    }
  }

  // ✅ DELETE HABIT FEATURE
  void deleteHabit(int id) {
    _habits.removeWhere((h) => h.id == id);
  }
}