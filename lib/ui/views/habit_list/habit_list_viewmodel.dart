import 'package:fitsum/app/app.router.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../app/app.locator.dart';
import '../../../services/habit_service.dart';
import '../../../models/habit.dart';

class HabitListViewModel extends BaseViewModel {
  final _habitService = locator<HabitService>();
  final _navigationService = locator<NavigationService>();

  List<Habit> get habits => _habitService.getHabits();

  bool get isHabitEmpty => habits.isEmpty;
  bool get isHabitNotEmpty => habits.isNotEmpty;

  void goToAdd() {
    _navigationService.navigateToAddHabitView();
  }

  void goToDetail(Habit habit) {
    _navigationService.navigateToHabitDetailView(
      habitId: habit.id,
    );
  }

  void deleteHabit(int id) {
    _habitService.deleteHabit(id);
    notifyListeners();
  }

  void refresh() {
    notifyListeners();
  }
}
