import 'package:flutter/material.dart';

class HabitEmptySection extends StatelessWidget {
  const HabitEmptySection({super.key, required this.onNavigateToAdd});

  final Function() onNavigateToAdd;

  @override
  Widget build(BuildContext context) {
    return Center(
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
            onPressed: onNavigateToAdd,
            icon: const Icon(
              Icons.add,
              color: Colors.white,
            ),
            label: const Text("Add your habit",
                style: TextStyle(
                  color: Colors.white,
                )),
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
    );
  }
}
