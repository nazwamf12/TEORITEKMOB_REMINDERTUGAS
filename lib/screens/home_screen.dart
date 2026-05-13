import 'package:flutter/material.dart';
import '../models/task_model.dart';
import 'add_task_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<Task> tasks = [];

  void addTask(Task task) {
    setState(() {
      tasks.add(task);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reminder Tugas"),
      ),

      body: tasks.isEmpty
          ? const Center(
              child: Text("Belum ada tugas"),
            )
          : ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {

                final task = tasks[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: Icon(
                      task.isDone
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                    ),

                    title: Text(task.title),

                    subtitle: Text(task.deadline),

                    trailing: const Icon(Icons.arrow_forward_ios),

                    onTap: () async {

                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailScreen(task: task),
                        ),
                      );

                      setState(() {});
                    },
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),

        onPressed: () async {

          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddTaskScreen(),
            ),
          );

          if (result != null) {
            addTask(result);
          }
        },
      ),
    );
  }
}