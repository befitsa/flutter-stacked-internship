import 'package:fitsum/ui/common/app_colors.dart';
import 'package:fitsum/ui/common/app_strings.dart';
import 'package:fitsum/ui/common/app_style.dart';
import 'package:fitsum/ui/components/habit_empty_section.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'habit_list_viewmodel.dart';

class HabitListView extends StatelessWidget {
  const HabitListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<HabitListViewModel>.reactive(
      viewModelBuilder: () => HabitListViewModel(),
      onViewModelReady: (vm) => vm.refresh(),
      builder: (context, vm, child) {
        return Scaffold(
          backgroundColor: Colors.blue[50],
          appBar: AppBar(
            title: const Text(ksHabitTracker, style: ktsHeader1),
            backgroundColor: kcBackgroundColor,
            centerTitle: true,
          ),
          body: Column(
            children: [
              if (vm.isHabitEmpty)
                HabitEmptySection(onNavigateToAdd: vm.goToAdd),
              if (vm.isHabitNotEmpty)
                Expanded(
                  child: ListView.builder(
                    itemCount: vm.habits.length,
                    itemBuilder: (context, index) {
                      final habit = vm.habits[index];
                  
                      return Card(
                        margin: const EdgeInsets.all(8),
                        child: ListTile(
                          leading: const Icon(Icons.check_circle_outline),
                          title: Text(habit.title),
                          subtitle: Text(
                            "Completed days: ${habit.completedDays}",
                          ),
                          onTap: () => vm.goToDetail(habit),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                            onPressed: () => vm.deleteHabit(habit.id),
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
