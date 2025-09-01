import 'package:flutter/material.dart';

class EditScreen extends StatefulWidget {
  final String oldTask;
  const EditScreen({super.key, required this.oldTask});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.oldTask);
  }

  void _saveEdit() {
    if (_controller.text.isNotEmpty) {
      Navigator.pop(context, _controller.text); // ✅ returns to Home
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Task")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: "Edit Task Name"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveEdit,
              child: const Text("Save Changes"),
            ),
          ],
        ),
      ),
    );
  }
}
