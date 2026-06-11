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
          // ✅ BACKGROUND COLOR ADDED HERE
          backgroundColor: Colors.blue[50],

          appBar: AppBar(
            title: const Text(
              "My Habits Tacker",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
            backgroundColor: const Color(0xDD40043B),
            centerTitle: true,
          ),

          // ✅ EMPTY STATE
          body: vm.habits.isEmpty
              ?  Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.inbox,
                        size: 80,
                        color: Color.fromARGB(90, 158, 158, 158),
                      ),
                      const SizedBox(height: 10),
                     const Text(
                        "No added habits yet",
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                      const SizedBox(height: 20),
                      
                      //Buttons 
                        ElevatedButton.icon(
                        onPressed: vm.goToAdd,
                        icon: const Icon(
                          Icons.add,
                          color: Colors.white,
                          ),
                        label: const Text(
                          "Add your habit",
                          style:TextStyle(
                            color: Colors.white,
                          )
                          ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xDD40043B),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                )

              // ✅ HABIT LIST
              : ListView.builder(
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

         
        );
      },
    );
  }
}