import 'package:fitsum/services/habit_service.dart';

import 'package:fitsum/ui/bottom_sheets/notice/notice_sheet.dart';
import 'package:fitsum/ui/dialogs/info_alert/info_alert_dialog.dart';
import 'package:fitsum/ui/views/home/home_view.dart';
import 'package:fitsum/ui/views/startup/startup_view.dart';
import 'package:fitsum/ui/views/habit_list/habit_list_view.dart';
import 'package:fitsum/ui/views/add_habit/add_habit_view.dart';
import 'package:fitsum/ui/views/habit_detail/habit_detail_view.dart';

import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';

@StackedApp(
  routes: [
    MaterialRoute(page: HomeView),
    MaterialRoute(page: StartupView),
    MaterialRoute(page: HabitListView),
    MaterialRoute(page: AddHabitView),
    MaterialRoute(page: HabitDetailView),
  ],
  dependencies: [
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: HabitService),
  ],
  bottomsheets: [
    StackedBottomsheet(classType: NoticeSheet),
  ],
  dialogs: [
    StackedDialog(classType: InfoAlertDialog),
  ],
)
class App {}
