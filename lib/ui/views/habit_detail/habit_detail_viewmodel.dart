import 'package:stacked/stacked.dart';
import '../../../app/app.locator.dart';
import '../../../services/habit_service.dart';
import '../../../models/habit.dart';

class HabitDetailViewModel extends BaseViewModel {
  final _service = locator<HabitService>();

  Habit? habit;

  void init(int habitId) {
    habit = _service.getHabitById(habitId);
  }

  void increment() {
    if (habit == null) return;

    _service.incrementHabit(habit!.id);
    habit = _service.getHabitById(habit!.id);
    notifyListeners();
  }
}
