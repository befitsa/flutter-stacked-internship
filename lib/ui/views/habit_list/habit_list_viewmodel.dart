import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';
import '../../../services/habit_service.dart';
import '../../../models/habit.dart';

class HabitListViewModel extends BaseViewModel {
  final _service = locator<HabitService>();
  final _nav = locator<NavigationService>();

  List<Habit> get habits => _service.getHabits();

  void goToAdd() {
    _nav.navigateToAddHabitView();
  }

  void goToDetail(Habit habit) {
    _nav.navigateToHabitDetailView(
      habitId: habit.id,
    );
  }

  // ✅ DELETE HABIT
  void deleteHabit(int id) {
    _service.deleteHabit(id);
    notifyListeners(); // refresh UI
  }

  void refresh() {
    notifyListeners();
  }
}