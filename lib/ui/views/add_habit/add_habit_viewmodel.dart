import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../app/app.locator.dart';
import '../../../services/habit_service.dart';

class AddHabitViewModel extends BaseViewModel {
  final _service = locator<HabitService>();
  final _nav = locator<NavigationService>();

  String title = "";

  void setTitle(String value) {
    title = value;
  }

  void saveHabit() {
    if (title.isEmpty) return;

    _service.addHabit(title);
    _nav.back();
  }
}
