import 'package:flutter/material.dart';


class AddTaskScreen extends StatefulWidget {
  final Map<String, dynamic>? existingTask; // ✅ if editing, pass task

  const AddTaskScreen({super.key, this.existingTask});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController _controller = TextEditingController();
  String _priority = "Medium";

  @override
  void initState() {
    super.initState();
    if (widget.existingTask != null) {
      _controller.text = widget.existingTask!['name'];
      _priority = widget.existingTask!['priority'];
    }
  }

  void _saveTask() {
    if (_controller.text.isNotEmpty) {
      final now = DateTime.now();
      final formattedDate =DateTime(2025-08-19);

      final Map<String, dynamic> task = {
        'name': _controller.text,
        'priority': _priority,
        'datetime': formattedDate,
        'completed': false,
      };

      Navigator.pop(context, task); // ✅ return back to HomeScreen
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existingTask == null ? "Add Task" : "Edit Task"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Task Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: _priority,
              decoration: const InputDecoration(
                labelText: "Priority",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: "High", child: Text("High")),
                DropdownMenuItem(value: "Medium", child: Text("Medium")),
                DropdownMenuItem(value: "Low", child: Text("Low")),
              ],
              onChanged: (value) {
                setState(() {
                  _priority = value!;
                });
              },
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _saveTask,
              child: Text(widget.existingTask == null ? "Save Task" : "Update Task"),
            ),
          ],
        ),
      ),
    );
  }
}
