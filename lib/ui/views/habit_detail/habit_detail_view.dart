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
        final habit = vm.habit;

        return Scaffold(
          appBar: AppBar(title: Text(habit?.title ?? "")),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Completed Days: ${habit?.completedDays ?? 0}"),
              const SizedBox(height: 20),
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
