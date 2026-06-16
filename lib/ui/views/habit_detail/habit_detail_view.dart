import 'package:fitsum/ui/common/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'habit_detail_viewmodel.dart';

class HabitDetailView extends StatelessWidget {
  final int habitId;

  const HabitDetailView({super.key, required this.habitId});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<HabitDetailViewModel>.reactive(
      viewModelBuilder: () => HabitDetailViewModel(),
      onViewModelReady: (vm) => vm.init(habitId),
      builder: (context, vm, child) {
        return Scaffold(
          appBar: AppBar(title: Text(vm.habit?.title ?? "")),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Completed Days: ${vm.habit?.completedDays ?? 0}"),
              verticalSpaceMedium,
              ElevatedButton(
                onPressed: vm.increment,
                child: const Text("+1 Day"),
              ),
            ],
          ),
        );
      },
    );
  }
}
