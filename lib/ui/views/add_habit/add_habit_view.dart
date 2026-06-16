import 'package:fitsum/ui/common/app_colors.dart';
import 'package:fitsum/ui/common/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'add_habit_viewmodel.dart';

class AddHabitView extends StatelessWidget {
  const AddHabitView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<AddHabitViewModel>.reactive(
      viewModelBuilder: () => AddHabitViewModel(),
      builder: (context, vm, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text(
              "Add Habit",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w800,
              ),
            ),
            backgroundColor: kcBackgroundColor,
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Welcome To Habit Tracker",
                    style: TextStyle(
                      fontSize: 25,
                      color: Colors.black45,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  verticalSpaceMedium,
                  TextField(
                    onChanged: vm.setTitle,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.edit),
                      labelText: "Enter habit",
                      labelStyle: const TextStyle(
                        color: Colors.black26,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  verticalSpaceMedium,
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: vm.saveHabit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xDD40043B),
                      ),
                      icon: const Icon(
                        Icons.add,
                        color: Colors.white,
                      ),
                      label: const Text("Add Habit",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          )),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
