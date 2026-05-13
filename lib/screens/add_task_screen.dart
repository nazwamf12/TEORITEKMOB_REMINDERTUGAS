import 'package:flutter/material.dart';
import '../models/task_model.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {

  final titleController = TextEditingController();
  final descController = TextEditingController();
  final deadlineController = TextEditingController();

  String priority = "Sedang";

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Tambah Tugas"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Judul Tugas",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: descController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Deskripsi",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: deadlineController,
              decoration: const InputDecoration(
                labelText: "Deadline",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField(
              value: priority,
              items: ["Rendah", "Sedang", "Tinggi"]
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(e),
                    ),
                  )
                  .toList(),

              onChanged: (value) {
                setState(() {
                  priority = value!;
                });
              },

              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Prioritas",
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                child: const Text("Simpan Tugas"),

                onPressed: () {

                  Task newTask = Task(
                    title: titleController.text,
                    description: descController.text,
                    deadline: deadlineController.text,
                    priority: priority,
                  );

                  Navigator.pop(context, newTask);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}